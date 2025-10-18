From: "carlostome" <carlostome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] agda: parameterize agda infrastructure by Agda executable name
Date: Sat, 18 Oct 2025 07:28:19 +0000
Message-ID: <452961.rc2441737706@nixpkgs.nixlore.dev>
In-Reply-To: <452961.rc2440587661@nixpkgs.nixlore.dev>
References: <452961@nixpkgs.nixlore.dev> <452961.rc2440587661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452961#discussion_r2441737706
X-GitHub-Login: carlostome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/agda/default.nix b/pkgs/build-support/agda/default.nix
> @@ -68,10 +68,9 @@ let
>        }
>        ''
>          mkdir -p $out/bin
> -        makeWrapper ${lib.getExe Agda} $out/bin/agda \
> +        makeWrapper ${lib.getExe Agda} $out/bin/${Agda.meta.mainProgram} \
>            ${lib.optionalString (ghc != null) ''--add-flags "--with-compiler=${ghc}/bin/ghc"''} \
>            --add-flags "--library-file=${libraryFile}"
> -        ln -s ${lib.getExe' Agda "agda-mode"} $out/bin/agda-mode

The reason is to be compatible with backends that do not have an `agda-mode` executable.
