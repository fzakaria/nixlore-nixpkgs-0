From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: remove optional builtins prefixes from prelude functions
Date: Sat, 20 Sep 2025 17:21:39 +0000
Message-ID: <444432.c3315117848@nixpkgs.nixlore.dev>
In-Reply-To: <444432@nixpkgs.nixlore.dev>
References: <444432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444432#issuecomment-3315117848
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> These did just get documented. [NixOS/nix#14015](https://github.com/NixOS/nix/pull/14015)

Thanks for pointing that out. Although I have always wondered what the prelude functions are, I never bothered looking it up (presumably in the Nix code base). I have extended the script to remove the `builtins` prefix for all of them.

> I would like to merge these changes as follows:
>
> 1. PR for `doc`
> 2. PR for `lib`
> 3. PR for `pkgs`
> 4. PR for `nixos` (and I don't want to merge that one 🫣)
> 5. PR for everything else
>
> As this patch was tool-generated (thank you for that!) I think this will be easy.
>
> My rationale is that each of these has a different risk profile and audience that might care. I feel on solid ground with understanding the impact in the first three, but much less so in the last.

Yes. However, since inspecting subsystems can be done with something like `git show ./pkgs` and reverting subsystems can be done with something like `git revert $PROBLEMATIC_COMMIT~ ./pkgs`, splitting the generated commit by subsystems is technically unnecessary. IMHO, it is more elegant to keep the generated commit as one atomic commit. If you still insist, it would be better to split the commit into smaller ones inside the same PR, without squash merging the PR.

> > These "whoops, this changed a comment, but it probably shouldn't" comments indicate to me that replaces like this should really be done AST-aware, for example with ast-grep.
>
> While I agree in general, having read through the changes, they're small enough and occur in few enough comments that in this case a split PR is quite mergeable.

Since the diff is relatively small and easy (only `builtins.` disappears) to review, double checking the diff should not take too long :eyes:. Excluding code comments and the documentation is possible, but I deliberately included them to cover all `builtins.` cases.

> > I don't get it, does this change have any benefits?
>
> It makes the number of attrset lookups go down by about 20k (https://github.com/NixOS/nixpkgs/actions/runs/17869102318?pr=444432). Super small change in total, but not nothing.
>
> [...] Having a unified standard makes all the code look similar, which I count as a benefit.

Aside from the small [0.49% CPU time reduction](https://github.com/NixOS/nixpkgs/actions/runs/17882775243?pr=444432), this is primarily motivated by the fact that this ensures a consistent code style and that `builtins.false` and `builtins.map` are IMHO ugly considering they are in the prelude.
