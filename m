From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.hnix-store-{core,remote}: restrict to < 0.7
Date: Sat, 13 Sep 2025 14:43:40 +0000
Message-ID: <442633.rc2346766614@nixpkgs.nixlore.dev>
In-Reply-To: <442633.rc2346748295@nixpkgs.nixlore.dev>
References: <442633@nixpkgs.nixlore.dev> <442633.rc2346748295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442633#discussion_r2346766614
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -905,6 +902,24 @@ with haskellLib;
>    # 2020-06-05: HACK: does not pass own build suite - `dontCheck`
>    # 2024-01-15: too strict bound on free < 5.2
>    hnix = doJailbreak (dontCheck super.hnix);
> +  # 2025-09-13: too strict bound on algebraic-graphs
> +  hnix-store-core = warnAfterVersion "0.8" (doJailbreak super.hnix-store-core);

Too used to `versionAtLeast`… In any case, the bound is already fixed in 0.7.0.0 anyway.
