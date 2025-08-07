From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pgbackrest: Default configuration issues
Date: Thu, 07 Aug 2025 18:03:51 +0000
Message-ID: <431640.c3165217263@nixpkgs.nixlore.dev>
In-Reply-To: <431640@nixpkgs.nixlore.dev>
References: <431640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431640#issuecomment-3165217263
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When the backup is owned by the postgres user, then the postgres user can also delete the backups.

In my example, backups are owned by `pgbackrest`.

The desired ownership/permissions is as follows:

| Path | User + Group | Mode |
| --- | --- | --- |
| /var/lib/pgbackrest | pgbackrest | 750 |
| /var/lib/pgbackrest/backup | pgbackrest | 750* |
| /var/lib/pgbackrest/archive | pgbackrest | 770 |
| /var/lib/pgbackrest/archive/15-1 | postgres | 770 |

1. `postgres` can read `/var/lib/pgbackrest/backup`
2. `postgres` cannot write to `/var/lib/pgbackrest/backup`
3. `postgres` can write to `/var/lib/pgbackrest/archive` for WAL archiving
4. `pgbackrest` can write to `/var/lib/pgbackrest/archive/*` for expiring
5. `pgbackrest` can write to `/var/lib/pgbackrest/backup` for backing up

The permissions of `/var/lib/pgbackrest/backup` can probably be tightened to `700` but read-only access to backups by `postgres` is useful for restoring backups. I realize my original solution used `770` for `/var/lib/pgbackrest` but I think `750` is more correct.
