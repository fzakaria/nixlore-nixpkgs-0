From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc966: bootstrap natively on riscv64-linux
Date: Sat, 18 Jul 2026 05:46:55 +0000
Message-ID: <541587.c5010119757@nixpkgs.nixlore.dev>
In-Reply-To: <541587@nixpkgs.nixlore.dev>
References: <541587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541587#issuecomment-5010119757
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For several reasons, but the first one is consistency with the current GHC: using the same version as the nixpkgs default avoids as many problems as possible with the applications already validated against 9.10.3.

The debian version is only used to bootstrap GHC. So packages would not be using 9.6, but still 9.10. See the other use-case of the Debian 9.6 build:

```
      ghc9103 = callPackage ../development/compilers/ghc/9.10.3.nix {
        bootPkgs =
          if
            stdenv.buildPlatform.isPower64
            && stdenv.buildPlatform.isBigEndian
            && pkgs.stdenv.hostPlatform.isAbiElfv1
          then
            # No bindist, "borrowing" the GHC from Debian
            bb.packages.ghc966DebianBinary
```

It is used to build GHC 9.10 for power64.

> 9.12 will be the version that no longer needs a Debian deb at all, since it brings a native riscv64 code generator.

In that case, I suppose you are targeting the current `haskell-updates` branch, which is already on GHC 9.12 as the default and work out your riscv64 issues there. Makes no sense to add this here, when we switch to GHC 9.12 as the default very soon.
