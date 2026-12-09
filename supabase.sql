-- Supabase → SQL Editor → New query → ჩასვით და დააჭირეთ Run

create table if not exists kv (
  col text not null,
  id text not null,
  data jsonb not null,
  updated timestamptz default now(),
  primary key (col, id)
);
alter table kv enable row level security;
drop policy if exists "kv all" on kv;
create policy "kv all" on kv for all using (true) with check (true);

-- ფოტოების საცავი
insert into storage.buckets (id, name, public) values ('photos', 'photos', true) on conflict (id) do nothing;
drop policy if exists "photos read" on storage.objects;
drop policy if exists "photos upload" on storage.objects;
create policy "photos read" on storage.objects for select using (bucket_id = 'photos');
create policy "photos upload" on storage.objects for insert with check (bucket_id = 'photos');
