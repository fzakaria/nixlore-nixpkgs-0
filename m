From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql: pkgsStatic.postgresql fails to build since #428430
Date: Fri, 08 Aug 2025 06:46:49 +0000
Message-ID: <429535.c3166759673@nixpkgs.nixlore.dev>
In-Reply-To: <429535@nixpkgs.nixlore.dev>
References: <429535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429535#issuecomment-3166759673
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Possibly there is an even deeper problem, as with the commit in question reverted the executables are not actually linked statically:

Yes, that's known. That's a limitation of the make-based build system for PostgreSQL. This works better, but not 100%, with the meson build system (which still isn't complete, so can't be used here). Also see https://github.com/NixOS/nixpkgs/issues/61575#issuecomment-2646471300 and following for a discussion about how the `postgres` binary is likely never going to be fully statically linked anyway.

Building `pkgsStatic.postgresql` right now was not so much about having a static `psql` and other binaries, but about having `libpq.a` available. Ofc, `pkgsStatic.libpq` is much more important for that.
