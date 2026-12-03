-- Per-project link to its shared Google Drive or OneDrive folder.
alter table public.projects add column if not exists cloud_storage_url text;

alter table public.projects drop constraint if exists projects_cloud_storage_url_check;
alter table public.projects add constraint projects_cloud_storage_url_check check (
  cloud_storage_url is null
  or cloud_storage_url ~* '^https://(drive\.google\.com|docs\.google\.com|1drv\.ms|onedrive\.live\.com|([a-z0-9-]+\.)?sharepoint\.com|([a-z0-9-]+\.)?onedrive\.com)(/|$)'
);
