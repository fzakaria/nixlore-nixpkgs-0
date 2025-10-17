From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] agda: parameterize agda infrastructure by Agda executable name
Date: Fri, 17 Oct 2025 16:43:32 +0000
Message-ID: <452961.rc2440587661@nixpkgs.nixlore.dev>
In-Reply-To: <452961.patch.55ac814fa917@nixpkgs.nixlore.dev>
References: <452961@nixpkgs.nixlore.dev> <452961.patch.55ac814fa917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452961#discussion_r2440587661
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

Is there a reason to remove this now? If not I would prefer to follow upstream's deprecation cycle. The executable currently prints a deprecation message when run.
