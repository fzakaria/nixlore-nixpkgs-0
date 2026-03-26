From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.mkDerivation: prepare for structuredAttrs
Date: Thu, 26 Mar 2026 10:25:22 +0000
Message-ID: <502579.rc2993828857@nixpkgs.nixlore.dev>
In-Reply-To: <502579.rc2981354066@nixpkgs.nixlore.dev>
References: <502579@nixpkgs.nixlore.dev> <502579.rc2981354066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502579#discussion_r2993828857
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -713,8 +714,10 @@ lib.fix (
> [...]
>          mkdir -p $packageConfDir
>  
> -        setupCompileFlags="${concatStringsSep " " setupCompileFlags}"
> -        configureFlags="${concatStringsSep " " defaultConfigureFlags} $configureFlags"
> +        setupCompileFlags=(${concatStringsSep " " setupCompileFlags})
> +        configureFlags=(${concatStringsSep " " defaultConfigureFlags} ${concatStringsSep " " configureFlags})
> +        buildFlags=(${concatStringsSep " " buildFlags})
> +        checkFlags=(${concatStringsSep " " checkFlags})

Actually it doesn't work for `configureFlags` either, it can also contain bash `$var`s.

With escaping/quoting enabled empty strings in the flag lists need to be avoided, so I've re-instated a refactoring commit that I'd dropped previously.
