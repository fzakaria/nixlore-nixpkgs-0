From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: callCabal2nix does not support new-enough `cabal-version` of the cabal file
Date: Mon, 31 Aug 2026 11:39:15 +0000
Message-ID: <555255.c5477764410@nixpkgs.nixlore.dev>
In-Reply-To: <555255@nixpkgs.nixlore.dev>
References: <555255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555255#issuecomment-5477764410
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should not use `self.cabal2nix` since it is easily affected by overrides, leading to recompilation during ifd (best case) or infinite recursion. We also shouldn't change `haskellPackages.cabal2nix` to use a more recent `Cabal` since that breaks the consistency of the package set.

I think we should either use `buildPackages.haskellPackages.cabal2nix-unstable` or alias `pkgs.cabal2nix` to a new attr `haskellPackages.cabal2nix-for-toplevel` which has the same Cabal-related overrides as `cabal2nix-unstable`.
