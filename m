From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs/development/compilers/llvm: use makeScopeWithSplicing
Date: Wed, 24 Sep 2025 01:45:40 +0000
Message-ID: <445668.c3326150125@nixpkgs.nixlore.dev>
In-Reply-To: <445668@nixpkgs.nixlore.dev>
References: <445668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445668#issuecomment-3326150125
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into a problem. darwin's `llvmPackages` ends up not having a `.override`, causing an eval failure if that's ever used. darwin applies an `overrideScope` in `pkgs/stdenv/darwin/default.nix` which ends up removing that attr.

This happens on this rebased version, it also was happening on the original. No eval error must be because in that version nothing was calling .override on the default version of `llvmPackages`.

```shell
# PR 436350's override missing for darwin
$ nix eval github:nixos/nixpkgs/acd183d2efb23f3877c448feec7d76bf6125b5dd#legacyPackages.aarch64-darwin.llvmPackages.override
# but it's present for the other versions
$ nix eval github:nixos/nixpkgs/acd183d2efb23f3877c448feec7d76bf6125b5dd#legacyPackages.aarch64-darwin.llvmPackages_20.override
{ __functionArgs = { bootBintools = true; bootBintoolsNoLibc = true; buildPackages = false; callPackage = false; generateSplicesForMkScope = false; lib = false; llvmVersions = true; patchesFn = true; pkgs = false; recurseIntoAttrs = false; stdenv = false; stdenvAdapters = false; targetPackages = false; }; __functor = «lambda __functor @ /nix/store/ny1zr85wfp3yishpwfpqhh3dpnslrl6g-source/lib/trivial.nix:989:17»; }
```

For 0 rebuilds we probably need to make darwin stdenv's `llvmPackages` immediately `// { inherit (super.llvmPackages) override; }` since that's what it ends up as in `master`, but that wouldn't be a good permanent fix.

There must be some mechanism that allows this to work for `(something.overrideAttrs{}).override{}`, which I'll try to find. cc @ShamrockLee since I vaguely recall you touching related override machinery for a similar problem when you were teaching python packages to compose overrides well.
