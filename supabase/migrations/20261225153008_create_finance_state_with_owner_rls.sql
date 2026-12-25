create table public.finance_state (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null check (jsonb_typeof(data) = 'object' and data ?& array['accounts','tx','loans','shifts']),
  revision bigint not null default 1 check (revision >= 1),
  updated_at timestamptz not null default now()
);
alter table public.finance_state enable row level security;
revoke all on public.finance_state from anon, authenticated;
grant select, insert, update on public.finance_state to authenticated;
create policy finance_state_read on public.finance_state for select to authenticated using ((select auth.uid()) = user_id);
create policy finance_state_insert on public.finance_state for insert to authenticated with check ((select auth.uid()) = user_id);
create policy finance_state_update on public.finance_state for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
