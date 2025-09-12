From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: stackage LTS 24.7 -> LTS 24.9
Date: Fri, 12 Sep 2025 10:44:38 +0000
Message-ID: <442136.rc2343818903@nixpkgs.nixlore.dev>
In-Reply-To: <442136.rc2342313218@nixpkgs.nixlore.dev>
References: <442136@nixpkgs.nixlore.dev> <442136.rc2342313218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442136#discussion_r2343818903
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
> @@ -76,8 +76,8 @@ in
>    # Upgrade to accommodate new core library versions, where the authors have
>    # already made the relevant changes.
>  
> -  # 2025-08-10: Tests fail, but fix is not released yet https://github.com/clash-lang/ghc-typelits-natnormalise/issues/89
> -  ghc-typelits-natnormalise = doDistribute (doJailbreak self.ghc-typelits-natnormalise_0_7_12);
> +  # 2025-09-11: Tests fail, were fixed in 0.7.12, but Stackage is still at 0.7.10.
> +  ghc-typelits-natnormalise = doDistribute self.ghc-typelits-natnormalise_0_8_0;

Looks like it. Don't think upgrading all of those to their 0.8.0 versions beyond stackage is worth it yet.
