From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell.compiler.ghc{8107{,Binary},928}: drop
Date: Sun, 07 Sep 2025 16:22:11 +0000
Message-ID: <440794.rc2328753109@nixpkgs.nixlore.dev>
In-Reply-To: <440794.rc2328749034@nixpkgs.nixlore.dev>
References: <440794@nixpkgs.nixlore.dev> <440794.rc2328749034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440794#discussion_r2328753109
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
> @@ -114,7 +114,6 @@ extra-packages:
>    - text-metrics < 0.3.3                # 2025-02-08: >= 0.3.3 uses GHC2021
>    - versions < 6                        # 2024-04-22: required by spago-0.21
>    - weeder == 2.2.*                     # 2022-02-21: preserve for GHC 8.10.7
> -  - weeder == 2.3.*                     # 2022-05-31: preserve for GHC 9.0.2

Er, not the follow‐up, since that’s 9.2‐related.

I still feel like we shouldn’t maintain an entire 9.0 package set just because it’s load‐bearing for bootstrap, but that’s a separate matter. Like, I feel confident about `subopt`, but I’d still rather it only be used for a defined path to a source build rather than being treated as a first‐class thing for end users. The lack of `throw` aliases made me assume that that was the intention of the binary packages in general.
