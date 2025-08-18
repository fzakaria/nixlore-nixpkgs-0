From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vips: 8.16.1 -> 8.17.1
Date: Mon, 18 Aug 2025 21:46:12 +0000
Message-ID: <429195.rc2283566234@nixpkgs.nixlore.dev>
In-Reply-To: <429195.rc2271384468@nixpkgs.nixlore.dev>
References: <429195@nixpkgs.nixlore.dev> <429195.rc2271384468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429195#discussion_r2283566234
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vips/package.nix b/pkgs/by-name/vi/vips/package.nix
> @@ -66,14 +66,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      postFetch = ''
>        rm -r $out/test/test-suite/images/
>      '';
>    };
>  
> +  postPatch = ''
> +    substituteInPlace doc/fixup-gir-for-doc.py  \
> +      --replace-fail '#!/usr/bin/env python3' '#!${python3}/bin/python3'

Fixed, thanks for the review
