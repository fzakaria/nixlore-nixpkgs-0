From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pgbackrest: Default configuration issues
Date: Fri, 08 Aug 2025 06:40:32 +0000
Message-ID: <431640.c3166745703@nixpkgs.nixlore.dev>
In-Reply-To: <431640@nixpkgs.nixlore.dev>
References: <431640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431640#issuecomment-3166745703
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `archive_command` runs in the `postgres` process, so allowing `postgres` to become `pgbackrest` during that time even worse security: now any issue with `postgres` can result in deletion of `/var/lib/pgbackrest/backup` too!

Note that I am *not* saying that `postgres` should be able to run *arbitrary* commands as the pgbackrest user. I am saying that `postgres` should be allowed to run *exactly one command*: `sudo -u pgbackrest pgbackrest archive-push ...`. Once you limit to this command, the `postgres` user can't delete any existing WAL files, it can only append.

> The WAL archive is only maintained for recovering the database state between two backups -- a rogue `postgres` instance deleting the files does not mean all is lost. But if you allow `postgres` to use `sudo` to become `pgbackrest`, then that is no longer true.

If you set up backups with PITR via WAL, then WAL is just part of the backup. It doesn't matter whether "all" is lost or not - a part of the backup is lost - and that's enough to be problematic.
