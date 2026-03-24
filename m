From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.mkDerivation: prepare for structuredAttrs
Date: Tue, 24 Mar 2026 12:53:36 +0000
Message-ID: <502579.rc2981354066@nixpkgs.nixlore.dev>
In-Reply-To: <502579.patch.91cc0e65e28e@nixpkgs.nixlore.dev>
References: <502579@nixpkgs.nixlore.dev> <502579.patch.91cc0e65e28e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502579#discussion_r2981354066
X-GitHub-Login: wolfgangwalther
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

This way, I can't pass flags for any of these that contain spaces and avoid splitting that as multiple arguments, right?

This is kind of the whole point of structuredAttrs, though. So that should really be possible.
