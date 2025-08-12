From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghc-typelits-natnormalise: jailbreak and patch tests
Date: Tue, 12 Aug 2025 20:21:26 +0000
Message-ID: <432513.rc2271119728@nixpkgs.nixlore.dev>
In-Reply-To: <432513.patch.2bfc888eaaee@nixpkgs.nixlore.dev>
References: <432513@nixpkgs.nixlore.dev> <432513.patch.2bfc888eaaee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432513#discussion_r2271119728
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
> @@ -83,6 +83,15 @@ in
>    ormolu = doDistribute self.ormolu_0_7_7_0;
>    stylish-haskell = doDistribute self.stylish-haskell_0_15_0_1;
>  
> +  # 2025-08-10: Tests fail, but fix is not released yet https://github.com/clash-lang/ghc-typelits-natnormalise/issues/89
> +  ghc-typelits-natnormalise = warnAfterVersion "0.7.11" (
> +    dontCheck (
> +      super.ghc-typelits-natnormalise.overrideScope (
> +        self: super: { ghc-tcplugins-extra = self.ghc-tcplugins-extra_0_5; }

Is there a way to get everything to build without locally upgrading that beyond what Stackage contains? This overrideScope seems like it could cause problems elsewhere.
