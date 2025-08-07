From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pgbackrest: Default configuration issues
Date: Thu, 07 Aug 2025 17:42:43 +0000
Message-ID: <431640.c3165166481@nixpkgs.nixlore.dev>
In-Reply-To: <431640@nixpkgs.nixlore.dev>
References: <431640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431640#issuecomment-3165166481
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When `services.pgbackrest` is enabled, it sets up the archive-push command which causes `postgres` to write to `/var/lib/pgbackrest/archive/default`.

This path **is** part of the "pgbackrest repo", because you set:

```
services.pgbackrest.repos.localhost.path = "/var/lib/pgbackrest";
```

When the repo is on the same machine as `postgres` user, pgbackrest will not login via any other tool/protocol (SSH, SFTP, S3, whatever..) - thus creating the files with the `postgres` user/group. This is the problem, because this should never happen. All files in the pgbackrest repo should be owned by the pgbackrest user - but as I said earlier, that's hard to achieve. I already tried.

When the backup is owned by the `postgres` user, then the `postgres` user can also *delete* the backups. That should never happen, otherwise you run risk of somebody deleting your backups when your database becomes compromised. The idea is to have a setup where the `pgbackrest` user can manage the backups, and the `postgres` user can only append WAL files via the archive command - but not anything else.

> I'll try to create a failing NixOS test to better demonstrate the problem and make a PR with my proposed fix.

Yes, that would be great.
