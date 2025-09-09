From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] top-level/aliases: split into files by release
Date: Tue, 09 Sep 2025 19:06:10 +0000
Message-ID: <441492.c3271947027@nixpkgs.nixlore.dev>
In-Reply-To: <441492@nixpkgs.nixlore.dev>
References: <441492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441492#issuecomment-3271947027
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That was my first idea, too, but this will make it very annoying to backport things - the file in which you'd need to add an alias would always change. However, with this approach here, backports would use exactly the same files on both branches.

Usually you shouldn’t be backporting an alias like that, though? Like, for instance, we should *not* backport an alias that adds a warning to a stable branch. For things like renames, it actually makes sense to have an “aliases added in 25.11” file on the 25.05 branch, that explicitly *omits* the warning on 25.05, because the release is lower than when the deprecation period started.

> Another approach entirely: If we provide the various `mkAlias` functions discussed in #441108, then maybe aliases should just be in `by-name` as:
> 
> ```nix
> { mkRenameAlias, renamed-package }:
> mkRenameAlias "25.11" renamed-package
> ```

With my idea, they’d be under `__aliases`, not the top level, so I guess we’d need an `aliases-by-name` type thing? It would be nice for avoiding merge conflicts, at least (see also: release notes).

You actually want to use a string for the rename, because the warning/`throw` should tell people the attribute path, and you can’t infer that from the package value in the general case.
