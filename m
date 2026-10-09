From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agda: make infrastructure aware of Mikan
Date: Fri, 09 Oct 2026 10:59:41 +0000
Message-ID: <572074.rc4229382392@nixpkgs.nixlore.dev>
In-Reply-To: <572074.rc4228970370@nixpkgs.nixlore.dev>
References: <572074@nixpkgs.nixlore.dev> <572074.rc4228970370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572074#discussion_r4229382392
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/agda/default.nix b/pkgs/build-support/agda/default.nix
> @@ -69,8 +75,15 @@ let
>        ''
>          mkdir -p $out/bin
>          makeWrapper ${lib.getExe Agda} $out/bin/${Agda.meta.mainProgram} \
> -          ${lib.optionalString (ghc != null) ''--add-flags "--with-compiler=${ghc}/bin/ghc"''} \
> -          --add-flags "--library-file=${libraryFile}"
> +          ${
> +            lib.optionalString (
> +              ghc != null && Agda.meta.mainProgram != "mikan"

Done
