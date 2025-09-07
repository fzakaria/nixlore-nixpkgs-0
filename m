From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell.compiler.ghc{8107{,Binary},928}: drop
Date: Sun, 07 Sep 2025 16:31:33 +0000
Message-ID: <440794.rc2328756312@nixpkgs.nixlore.dev>
In-Reply-To: <440794.rc2328749034@nixpkgs.nixlore.dev>
References: <440794@nixpkgs.nixlore.dev> <440794.rc2328749034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440794#discussion_r2328756312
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

If we want to weed out the `configuration-ghc-9.0.nix` file (which this ends up being, just removing from main.yml won't do it), we should do that on `haskell-updates`. In the PR targeting master, I'll only want to remove the minimum of stuff here, otherwise we run into merge conflicts the other way again.

I'm currently removing the changes from the 8.10.7 commit which technically still are in the 9.0 package set as well, so that I don't have to touch that file now.
