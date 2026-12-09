From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] replace: adopt and update license
Date: Wed, 09 Dec 2026 23:36:07 +0000
Message-ID: <600007.rc4865311495@nixpkgs.nixlore.dev>
In-Reply-To: <600007.rc4863616756@nixpkgs.nixlore.dev>
References: <600007@nixpkgs.nixlore.dev> <600007.rc4863616756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600007#discussion_r4865311495
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/replace/package.nix b/pkgs/by-name/re/replace/package.nix
> @@ -13,31 +14,38 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      platforms = lib.platforms.unix;
> -    license = lib.licenses.unfree;
> +    # From HPUX.Install in the source package:
> +    #
> +    #     This software is freely modifiable and re-distributable, providing
> +    #     the original unmodified text of the README is supplied with any
> +    #     re-distribution.
> +    license = lib.licenses.free;

What u're using here, don't seem to exist. I would recommend:
```nix
lib.licenses.isFree
```
or
```
lib.licenses.unlicense
```
