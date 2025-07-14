From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.monad-bayes: disable tests on not x86_64-linux
Date: Mon, 14 Jul 2025 13:17:35 +0000
Message-ID: <425056.rc2204926109@nixpkgs.nixlore.dev>
In-Reply-To: <425056.rc2204685683@nixpkgs.nixlore.dev>
References: <425056@nixpkgs.nixlore.dev> <425056.rc2204685683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425056#discussion_r2204926109
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -3214,6 +3214,19 @@ with haskellLib;
> [...]
> +      let
> +        inherit (pkgs.stdenv) hostPlatform;
> +      in
> +      hostPlatform.isx86_64
> +      # Presumably because we emulate x86_64-darwin via Rosetta, x86_64-darwin
> +      # also fails on Hydra
> +      && !(hostPlatform.isDarwin);
> +  } super.monad-bayes;

Booleans are terrible.
