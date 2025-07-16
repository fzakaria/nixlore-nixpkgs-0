From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.Agda: set `mainProgram`
Date: Wed, 16 Jul 2025 16:56:12 +0000
Message-ID: <425829.rc2210974366@nixpkgs.nixlore.dev>
In-Reply-To: <425829.patch.30cee69bb9cc@nixpkgs.nixlore.dev>
References: <425829@nixpkgs.nixlore.dev> <425829.patch.30cee69bb9cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425829#discussion_r2210974366
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/agda/default.nix b/pkgs/build-support/agda/default.nix
> @@ -65,7 +65,7 @@ let
>        }
>        ''
>          mkdir -p $out/bin
> -        makeWrapper ${lib.getBin Agda}/bin/agda $out/bin/agda \
> +        makeWrapper ${lib.getExe Agda} $out/bin/agda \
>            ${lib.optionalString (ghc != null) ''--add-flags "--with-compiler=${ghc}/bin/ghc"''} \
>            --add-flags "--library-file=${library-file}"
>          ln -s ${lib.getBin Agda}/bin/agda-mode $out/bin/agda-mode

this one down here is `lib.getExe' Agda "agda-mode"` I think
