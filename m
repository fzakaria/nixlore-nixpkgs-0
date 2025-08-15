From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql: CVE-2025-8714 + CVE-2025-8715
Date: Fri, 15 Aug 2025 07:31:51 +0000
Message-ID: <433756.c3190844588@nixpkgs.nixlore.dev>
In-Reply-To: <433756@nixpkgs.nixlore.dev>
References: <433756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433756#issuecomment-3190844588
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `postgresql-backup-all-postgresql` nixos test is failing, not sure yet whether that's caused by this update or is already present on master.

nixos tests are passing on master, but failing after this update. They fail with:
```
!!! Test "Backup service removes prev files" failed with error: "command `cmp /var/backup/postgresql/postgres.sql.gz /var/backup/postgresql/postgres.prev.sql.gz` failed (exit code 1)"
!!! Traceback (most recent call last):
!!!   File "<string>", line 41, in <module>
!!!     machine.succeed(
!!!
!!! RequestedAssertionFailed: command `cmp /var/backup/postgresql/postgres.sql.gz /var/backup/postgresql/postgres.prev.sql.gz` failed (exit code 1)
```
