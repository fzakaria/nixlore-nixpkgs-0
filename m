From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc-cli: test lua and server features are enabled by default
Date: Fri, 17 Jul 2026 13:00:03 +0000
Message-ID: <540913.r4722721546@nixpkgs.nixlore.dev>
In-Reply-To: <540913@nixpkgs.nixlore.dev>
References: <540913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540913#pullrequestreview-4722721546
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks @khaneliman for testing, that makes me feel a lot more confident!

One question: should this apply to the `pandoc-cli` or the `pandoc` package? Or both? Is there a good reason not to apply it to the non-cli package?

---

I just had a quick look at the top of the file and noticed:

https://github.com/NixOS/nixpkgs/blob/bc779f236c4f4dc06f8a09659fba487dedf484e5/pkgs/development/haskell-modules/configuration-nix.nix#L3-L5

https://github.com/NixOS/nixpkgs/blob/bc779f236c4f4dc06f8a09659fba487dedf484e5/pkgs/development/haskell-modules/configuration-nix.nix#L17-L27

I think the existing override is questionable, but not this PR's responsibility to deal with.

The new override being added _definitely_ comes under _"enabling/disabling certain features in packages"_ though, so should live in `pkgs/development/haskell-modules/configuration-common.nix`.

It seems `pandoc` already has an override there: https://github.com/NixOS/nixpkgs/blob/bc779f236c4f4dc06f8a09659fba487dedf484e5/pkgs/development/haskell-modules/configuration-common.nix#L911-L935

But not `pandoc-cli`, yet. If this PR starts fresh by adding a new `pandoc-cli` override to `configuration-common.nix`, then it won't need to worry about re-formatting the existing `configuration-nix.nix` override and can instead go straight to using `lib.pipe` in its new override.

Some gotchas to watch out for:
- There's no `canExecute` variable in the "common" file, so you'd need to either introduce one or use the full .`pkgs.stdenv.buildPlatform.canExecute pkgs.stdenv.hostPlatform` expression.
- The override should be composable, preserving `drv.postInstall or ""`.
- The override should ideally be order agnostic; it shouldn't matter if the "-common" or "-nix" override is applied first.

---

Other than that, I have two minor points on the PR as-is:

1. It'd be nice to explicitly call out `overrideCabal`'s missing `installCheckPhase` support (see inline comment).
2. The commit history would benefit from being squashed (see below).

[CONTRIBUTING](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions) states:

> - Create one commit for each logical unit.
> - If you have commits `pkg-name: oh, forgot to insert whitespace`: squash commits in this case. Use `git rebase -i`. See [Squashing Commits](https://git-scm.com/book/en/v2/Git-Tools-Rewriting-History#_squashing) for additional information.

Here, there's a bit of grey area as to where to draw the line of "logical unit", but I'd suggest we keep it simple and consider the whole PR ("enable and test `lua` and `server` flags") to be one logical unit, and squash into one atomic commit.
