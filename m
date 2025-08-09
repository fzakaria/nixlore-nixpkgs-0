From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pgbackrest: Default configuration issues
Date: Sat, 09 Aug 2025 03:44:36 +0000
Message-ID: <431640.c3170015102@nixpkgs.nixlore.dev>
In-Reply-To: <431640@nixpkgs.nixlore.dev>
References: <431640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431640#issuecomment-3170015102
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> postgres should be allowed to run exactly one command: `sudo -u pgbackrest pgbackrest archive-push ...`

Unfortunately this is not possible with the current security settings: `postgresql.service` has `NoNewPrivileges=true` set.

> It doesn't matter whether "all" is lost or not - a part of the backup is lost - and that's enough to be problematic.

That still isn't solved with your proposal. A malicious `postgres` could write a fake WAL file, then run the `sudo -u pgbackrest pgbackrest archive-push` command on it to overwrite the WAL file. So there's the same issue.
