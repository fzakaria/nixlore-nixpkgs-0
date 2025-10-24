From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: reindex VectorChord indices
Date: Fri, 24 Oct 2025 17:28:14 +0000
Message-ID: <454606.c3444190520@nixpkgs.nixlore.dev>
In-Reply-To: <454606@nixpkgs.nixlore.dev>
References: <454606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454606#issuecomment-3444190520
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a way to do this natively with psql:

```sql
-- run before updating
SELECT COALESCE(installed_version, '') AS vectorchord_version_before FROM pg_available_extensions WHERE name = 'vchord' \gset

-- already part of the module
CREATE EXTENSION IF NOT EXISTS "vchord";
ALTER EXTENSION "vchord" UPDATE;

-- run after updating
SELECT COALESCE(installed_version, '') AS vectorchord_version_after FROM pg_available_extensions WHERE name = 'vchord' \gset

SELECT :'vectorchord_version_before' != :'vectorchord_version_after' AS has_vectorchord_updated \gset
\if :has_vectorchord_updated
  REINDEX INDEX face_index;
  REINDEX INDEX clip_index;
\endif
```
