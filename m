From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] agda: parameterize agda infrastructure by Agda executable name
Date: Sat, 18 Oct 2025 10:15:19 +0000
Message-ID: <452961.rc2442014215@nixpkgs.nixlore.dev>
In-Reply-To: <452961.rc2440587661@nixpkgs.nixlore.dev>
References: <452961@nixpkgs.nixlore.dev> <452961.rc2440587661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452961#discussion_r2442014215
X-GitHub-Login: ncfavier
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

This sounds like the kind of out-of-tree compatibility that would be hard to maintain in nixpkgs since we don't have any non-default backends here.

Adding a test derivation in nixpkgs as suggested by @turion could address this.
