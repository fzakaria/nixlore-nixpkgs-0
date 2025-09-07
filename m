From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell.compiler.ghc{8107{,Binary},928}: drop
Date: Sun, 07 Sep 2025 16:12:39 +0000
Message-ID: <440794.rc2328749034@nixpkgs.nixlore.dev>
In-Reply-To: <440794.patch.c0243276051b@nixpkgs.nixlore.dev>
References: <440794@nixpkgs.nixlore.dev> <440794.patch.c0243276051b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440794#discussion_r2328749034
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
> @@ -114,7 +114,6 @@ extra-packages:
>    - text-metrics < 0.3.3                # 2025-02-08: >= 0.3.3 uses GHC2021
>    - versions < 6                        # 2024-04-22: required by spago-0.21
>    - weeder == 2.2.*                     # 2022-02-21: preserve for GHC 8.10.7
> -  - weeder == 2.3.*                     # 2022-05-31: preserve for GHC 9.0.2

I'm going to revert this removal. This is part of the GHC 9.0 *package set*, which technically is still a thing at `haskell.packages.ghc902Binary`. We only removed the source-built compiler, not more.
