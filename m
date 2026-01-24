From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stack: adjust overrides to stack 3.9.1
Date: Sat, 24 Jan 2026 17:19:34 +0000
Message-ID: <483395.rc2724392416@nixpkgs.nixlore.dev>
In-Reply-To: <483395.patch.a7ed61ebf761@nixpkgs.nixlore.dev>
References: <483395@nixpkgs.nixlore.dev> <483395.patch.a7ed61ebf761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483395#discussion_r2724392416
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
> @@ -68,6 +68,46 @@ in
> [...]
> +      (drv: {
> +        setupHaskellDepends = drv.setupHaskellDepends or [ ] ++ [
> +          self.Cabal-syntax_3_14_2_0
> +          self.Cabal_3_14_2_0
> +        ];
> +        # We need to tell GHC to ignore the Cabal core libraries while compiling Setup.hs
> +        # ATTN: This effectively assumes we are using GHC 9.10.3 since we need to give a
> +        # specific Cfabal version

```suggestion
        # specific Cabal version
```
