From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freeipmi: enable for darwin; nut: enable for darwin
Date: Sun, 25 Jan 2026 18:41:47 +0000
Message-ID: <483240.rc2725813951@nixpkgs.nixlore.dev>
In-Reply-To: <483240.rc2725733438@nixpkgs.nixlore.dev>
References: <483240@nixpkgs.nixlore.dev> <483240.rc2725733438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483240#discussion_r2725813951
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freeipmi/package.nix b/pkgs/by-name/fr/freeipmi/package.nix
> @@ -17,12 +18,22 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-W872u562gOSbSjYjV5kwrOeJn1OSWyBF/p+RrWkEER0=";
>    };
>  
> +  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    substituteInPlace man/Makefile.in \
> +      --replace-fail \
> +        '$(CPP_FOR_BUILD) -nostdinc -w -C -P -I. -I$(top_srcdir)/man $@.pre $@' \
> +        '$(CPP_FOR_BUILD) -nostdinc -w -C -P -I. -I$(top_srcdir)/man -o $@ $@.pre'

Questions asked immediately after «wait, upstream uses _what_ functionality of GCC CPP» are better marked as incompetent, even if they are in fact relevant!
