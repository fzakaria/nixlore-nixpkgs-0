From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pgbackrest: Default configuration issues
Date: Sat, 09 Aug 2025 08:51:48 +0000
Message-ID: <431640.c3170504610@nixpkgs.nixlore.dev>
In-Reply-To: <431640@nixpkgs.nixlore.dev>
References: <431640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431640#issuecomment-3170504610
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That still isn't solved with your proposal. A malicious `postgres` could write a fake WAL file, then run the `sudo -u pgbackrest pgbackrest archive-push` command on it to overwrite the WAL file. So there's the same issue.

Did you actually test that? If it behaves like that, I'd consider that a bug in pgBackRest.

The code looks to me like it shouldn't allow that:

https://github.com/pgbackrest/pgbackrest/blob/fcd00a45f50d03b3e61ce28cd0ee622c05c65fbd/src/command/archive/push/file.c#L176-L188
