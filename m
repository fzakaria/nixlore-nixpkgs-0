From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fakedir: move CFLAGS into env for structuredAttrs
Date: Wed, 18 Mar 2026 23:54:13 +0000
Message-ID: <501124.rc2956919063@nixpkgs.nixlore.dev>
In-Reply-To: <501124.rc2956903942@nixpkgs.nixlore.dev>
References: <501124@nixpkgs.nixlore.dev> <501124.rc2956903942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501124#discussion_r2956919063
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fakedir/package.nix b/pkgs/by-name/fa/fakedir/package.nix
> @@ -16,7 +16,10 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-wPseLfbRffX0Pr4TxJh59cmuY1OEfSDTvM2KrORafKs=";
>    };
>  
> -  CFLAGS = "-Ofast -DSTRIP_DEBUG";
> +  env.CFLAGS = toString [
> +    "-Ofast"
> +    "-DSTRIP_DEBUG"
> +  ];

This would not work, because it triggers the following check:

> *error: The `env` attribute set can only contain derivation, string, boolean or integer attributes. The `CFLAGS` attribute is of type list.*
