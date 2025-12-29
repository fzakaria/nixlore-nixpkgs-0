From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.*: Bootstrap & fix on powerpc64
Date: Mon, 29 Dec 2025 11:30:19 +0000
Message-ID: <439258.c3696266797@nixpkgs.nixlore.dev>
In-Reply-To: <439258@nixpkgs.nixlore.dev>
References: <439258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439258#issuecomment-3696266797
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (Please let me know if there's a better place to discuss this.)

I'm not sure if there's a dedicated issue for this yet. Maybe https://matrix.to/#/#haskell:nixos.org for discussing ideas?

> Cross-compile an unregisterised GHC 9.2.1

Cross-compiled registerised GHC also segfaults on ppc64le? Might make sense to just cross-compile it unregisterised by default for 64-bit POWER then.

https://github.com/NixOS/nixpkgs/blob/9dd728009757adcb137014eac85002c504ca94cd/pkgs/development/compilers/ghc/common-make-native-bignum.nix#L93-L99

Smth like:

```nix
  enableUnregisterised ?
    # Registerised RV64 compiler produces programs that segfault
    # See https://gitlab.haskell.org/ghc/ghc/-/issues/23957
    (stdenv.hostPlatform.isRiscV64 || stdenv.targetPlatform.isRiscV64)
    # GHC cross-compiled for 64-bit POWER segfaults
    || ((!lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform) && stdenv.hostPlatform.isPower64),

```
