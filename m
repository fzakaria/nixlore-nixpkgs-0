From: "zevisert" <zevisert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] replace: adopt and update license
Date: Thu, 10 Dec 2026 01:03:13 +0000
Message-ID: <600007.rc4866031082@nixpkgs.nixlore.dev>
In-Reply-To: <600007.rc4863616756@nixpkgs.nixlore.dev>
References: <600007@nixpkgs.nixlore.dev> <600007.rc4863616756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600007#discussion_r4866031082
X-GitHub-Login: zevisert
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

I agree with @me-and here. There is **no named license** for this code, the only terms are a single sentence in it's `HPUX.Install` file (whatever that is). We already have `lib.licenses.free` as our canonical marker for "this is free software, but we can't pin it to a known/named SPDX license".

`mkLicense` requires a shortName that we'd have to invent, and besides, its structured fields can't express the README-rentention term this software requires.

Source refs to stuff in `lib.licenses` here from what @jopejoe1 was talking about
https://github.com/NixOS/nixpkgs/blob/8b5226a8f1e2f0175c9f1794720f984822964038/lib/licenses/helpers.nix#L120-L129

https://github.com/NixOS/nixpkgs/blob/a4a7544bf3ca24635234304f9c9b1459baed203a/lib/licenses/licenses.nix#L1685-L1688
