From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Immich: Problems with machine-learning
Date: Thu, 13 Nov 2025 13:34:00 +0000
Message-ID: <459159.c3527846392@nixpkgs.nixlore.dev>
In-Reply-To: <459159@nixpkgs.nixlore.dev>
References: <459159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459159#issuecomment-3527846392
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I take the time and compared the databases. The one on my external server and the one created from nix immich.
I leave out some tables clearly related to assets and/or the processed data for that. Sure that this are different.
I fired this command:
```sql
pg_dump -U immich -d immich \
  $(psql -U immich -d immich -Atc \
    "SELECT '-t ' || tablename FROM pg_tables WHERE schemaname = 'public' AND tablename NOT IN ('album_asset', 'album_asset_audit', 'album_audit', 'asset', 'asset_audit', 'asset_exif', 'asset_face_audit', 'asset_face', 'asset_file', 'asset_job_status', 'asset_metadata', 'asset_metadata_audit', 'asset_ocr', 'audit', 'face_search', 'geodata_places', 'smart_search');") \
  -f export.sql
```
As far as I see, only the path is different. `/photos/` on the docker file and `/var/lib/immich/` on the nix side.
That is to be expected. When I boot up my nix immich with external db, the file path changed in the gui (at file details). But I'm unsure if this also reflects on db level.
On the weekend I will update my nix immich to the latest version and take a look.
When this isn't changed, I will clone/backup the db and run a sql to change the path.
