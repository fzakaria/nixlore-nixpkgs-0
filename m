From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pgbackrest: Default configuration issues
Date: Wed, 14 Jan 2026 10:09:32 +0000
Message-ID: <431640.c3748774703@nixpkgs.nixlore.dev>
In-Reply-To: <431640@nixpkgs.nixlore.dev>
References: <431640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431640#issuecomment-3748774703
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why would a local (as in local-to-PG) pgBackRest repo be useful? What's the point of having backups, if they run on the same machine as your PG service?

Running the pgBackRest program on the same device doesn’t have any affect on the security or integrity of the backups of the target is append-only, for example S3 with file retention policies.

But there are also reasons to use pgBackRest in a fully local setup:

- Using an SSD for the Postgres instance and Hard Drives in RAID for backups to hedge against disk failures.
- Ability to revert accidental data deletions down to the minute, where nothing is malicious.
- Using S3 with retention policies for daily backups along with local backup for hourly backups, so malicious issues can be restored using the daily checkpoint + replaying hours of WAL (may take a long time), while mistakes can be restored faster.
- Testing.
