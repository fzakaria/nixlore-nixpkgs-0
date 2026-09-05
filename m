From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.packages.ghc914.haskell-language-server: fix build
Date: Sat, 05 Sep 2026 19:55:24 +0000
Message-ID: <560211.rc3941875976@nixpkgs.nixlore.dev>
In-Reply-To: <560211.patch.35bbabcc81d8@nixpkgs.nixlore.dev>
References: <560211@nixpkgs.nixlore.dev> <560211.patch.35bbabcc81d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560211#discussion_r3941875976
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
> @@ -101,8 +101,40 @@ with haskellLib;
> [...]
> +        fourmolu = doDistribute self.fourmolu_0_20_1_0;
> +        ghcide = super.ghcide;
> +        haskell-language-server = lib.pipe super.haskell-language-server [
> +          (disableCabalFlag "hlint")
> +          (disableCabalFlag "stylishHaskell")
> +        ];
> +        hls-plugin-api = super.hls-plugin-api;
> +        ormolu = doDistribute self.ormolu_0_9_0_0;

I think this can just be part of the normal `configuration-ghc-9.14.x.nix`.
