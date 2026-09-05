From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages.haskell-language-server: build with cabal-install 3.14
Date: Sat, 05 Sep 2026 11:37:29 +0000
Message-ID: <546105.rc3940472758@nixpkgs.nixlore.dev>
In-Reply-To: <546105.rc3940399834@nixpkgs.nixlore.dev>
References: <546105@nixpkgs.nixlore.dev> <546105.rc3940399834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546105#discussion_r3940472758
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -89,6 +89,15 @@ with haskellLib;
>      Cabal = self.Cabal_3_14_2_0;
>    };
>  
> +  cabal-install_3_14_2_0 = unmarkBroken (

Ah, this is because the test suite depends on packages that aren't uploaded to Hackage and hackage2nix marks anything as broken which has deps it can't resolve.
