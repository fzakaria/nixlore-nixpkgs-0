From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fakedir: move CFLAGS into env for structuredAttrs
Date: Wed, 18 Mar 2026 23:49:41 +0000
Message-ID: <501124.rc2956903942@nixpkgs.nixlore.dev>
In-Reply-To: <501124.patch.841f8e50cb7e@nixpkgs.nixlore.dev>
References: <501124@nixpkgs.nixlore.dev> <501124.patch.841f8e50cb7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501124#discussion_r2956903942
X-GitHub-Login: eveeifyeve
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

Would just this work?

```suggestion
  env.CFLAGS = [
    "-Ofast"
    "-DSTRIP_DEBUG"
  ];
```
