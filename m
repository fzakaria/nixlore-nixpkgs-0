From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Tue, 07 Oct 2025 19:28:25 +0000
Message-ID: <445672.c3378418454@nixpkgs.nixlore.dev>
In-Reply-To: <445672@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#issuecomment-3378418454
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Am I holding it wrong?

Hmm no, I am actually.  Here's where we stand

Besides the basic machinery added here, there's a bunch of per-config tweaks that will be needed (e.g. env flags for wine).
I'm mostly been testing with a few `x86_64-linux -> aarch64-linux` because those require minimal tweaking.

https://github.com/NixOS/nixpkgs/blob/5a49a581d1e4be1bb422c3f332ecbfe8d7043dc6/pkgs/development/haskell-modules/generic-builder.nix#L26-L47

The reason I special cased `aarch64-linux` hosts for now is that only relying on `emulatorAvailable` can be a regression, as was recently the case for `pkgsCross.ucrt64` since executables couldn't be built, meaning `iserv-proxy` couldn't be built, meaning *no* packages could be built at all since eval doesn't know ahead of time which need template haskell.


On my `x86_64-linux`, when relaxing the restriction to `isLinux`

- `pkgsStatic.haskell.packages.ghc96.th-orphans` fails as this `libiserv` approach is [> 9.6](https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2373814742)
- `pkgsStatic.haskell.packages.ghc910.th-orphans` fails with some error about gmp/ghc-bignum I haven't looked into yet
- `pkgsStatic.haskell.packages.native-bignum.ghc910.th-orphans`  builds
- `pkgsStatic.haskell.packages.native-bignum.ghc912.th-orphans`  builds

After looking at https://github.com/NixOS/nixpkgs/pull/383165, I'd say that it works for `pkgsStatic` *accidentally* because `emulatorAvailable` also looks at `canExecute`. I don't think we need nor want the whole iserv-proxy dance for the static "native-cross".

Seems to me the concerns on my PR and yours interact in subtle ways so I'd say we ought to get at least one of them merged so they can then be addressed together. Plently of layers on this onion to peel anyway.
