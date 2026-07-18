From: "caass" <caass@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc-cli: test lua and server features are enabled by default
Date: Sat, 18 Jul 2026 01:33:21 +0000
Message-ID: <540913.c5009204440@nixpkgs.nixlore.dev>
In-Reply-To: <540913@nixpkgs.nixlore.dev>
References: <540913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540913#issuecomment-5009204440
X-GitHub-Login: caass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I did a small amount of investigation. I used the `753cc8a3` nixpkgs hash since that was `nixos-unstable` at the time. It turns out that the build of `pandoc` is non-deterministic on `aarch64-darwin`? Running the build locally on my laptop yields `lua=True`, different from what's cached in `nixpkgs`.

```console
$ nix build github:NixOS/nixpkgs/753cc8a3#pandoc --rebuild -L
pandoc-cli> Flags chosen: lua=True, nightly=False, server=True
error: derivation '…y34154bz…-pandoc-cli-3.7.0.2.drv' may not be deterministic: outputs differ
```

I ran this like 10 more times to see if it would ever come up `lua=False`, but I couldn't reproduce that result -- it was always `True`. The only `lua=False` I could find was on `cache.nixos.org`:

```console
$ nix run github:NixOS/nixpkgs/753cc8a3#pandoc -- --version
pandoc 3.7.0.2
Features: +server -lua
Scripting engine: none
User data directory: /Users/cass/.local/share/pandoc
Copyright (C) 2006-2024 John MacFarlane. Web: https://pandoc.org
This is free software; see the source for copying conditions. There is no
warranty, not even for merchantability or fitness for a particular purpose.
```

I do wish the "automatic" feature selection wasn't flaky/non-deterministic like this, but I also wonder if there's value in setting the flags explicitly anyway, since we need them.

> I would prefer if someone investigated why Cabal no longer enables the lua flag by default (since this is a regression which may also affect other packages.)

I did a quick spot check of some other Haskell packages on the NixOS cache (git-annex, hakyll, darcs, stack, hlint, pandoc-crossref, ...) to see if they had weird flag behavior like this, and I couldn't find any platform divergence between `aarch64-darwin` and `x86_64-linux` like `pandoc`. At this point, I think my working theory is that there's some kind of non-determinism in the `pandoc` build environment that I wasn't able to isolate, and I'm not sure what else to investigate. @sternenseemann do you have any recommendations for what else to look at?

P.S. Thank you @MattSturgeon for https://github.com/nix-community/nixvim/commit/ebd0f063f85f88403876ea1e4005d3f6dc193e9f! I was able to bump my flake inputs again :)
