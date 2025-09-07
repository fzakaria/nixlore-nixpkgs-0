From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell.compiler.ghc{8107{,Binary},928}: drop
Date: Sun, 07 Sep 2025 15:51:37 +0000
Message-ID: <440794.rc2328739438@nixpkgs.nixlore.dev>
In-Reply-To: <440794.rc2328601543@nixpkgs.nixlore.dev>
References: <440794@nixpkgs.nixlore.dev> <440794.rc2328601543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440794#discussion_r2328739438
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
> @@ -591,12 +581,6 @@ let
>        language-nix = released;
>        nix-paths = released;
>        titlecase = released;
> -      ghc-api-compat = [
> -        compilerNames.ghc8107
> -      ];

> Should I also be doing something about the `integer-simple` Hackage package that is, uh, marked broken? (Was any of that stuff _actually working_?)

No need to do anything here. This is just marked broken like many other hackage packages that are oold. I am working on removing these entirely from the package set.

I'm not sure whether / how the integer-simple hackage package is connected to the "compile GHC 8.10 with the integer-simple feature". I think they are unrelated, so the fact that this is broken.. just means that integer-simple doesn't work on newer GHCs - unsurprisingly.

> Worked around with nixpkgs=flake:nixpkgs/nixpkgs-unstable; I guess you don’t want to use the CI pin because haskell-updates can bump the relevant tooling?

Correct, we need to use unstable `cabal2nix`.

> Is this a Darwin thing?

I'm not sure, could be.
