From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] top-level/aliases: split into files by release
Date: Tue, 09 Sep 2025 19:25:24 +0000
Message-ID: <441492.c3272002197@nixpkgs.nixlore.dev>
In-Reply-To: <441492@nixpkgs.nixlore.dev>
References: <441492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441492#issuecomment-3272002197
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With my idea, they’d be under `__aliases`, not the top level, so I guess we’d need an `aliases-by-name` type thing? It would be nice for avoiding merge conflicts, at least (see also: release notes).

Merge conflicts are one thing, yes. But we should really try to put them into the general `by-name` folder, which would make some things easier. For example, we wouldn't need to check for conflicts between aliases and package definitions anymore etc. - we should really treat `by-name` as the authoritative source of naming down the road.

> Usually you shouldn’t be backporting an alias like that, though? 

I thought so, too, but then I looked at https://github.com/NixOS/nixpkgs/commits/release-25.05/pkgs/top-level/aliases.nix.

> Like, for instance, we should _not_ backport an alias that adds a warning to a stable branch. For things like renames, it actually makes sense to have an “aliases added in 25.11” file on the 25.05 branch, that explicitly _omits_ the warning on 25.05, because the release is lower than when the deprecation period started.

That.. sounds sensible.
