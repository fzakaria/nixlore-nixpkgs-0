From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Move all stdenv lookups out of mkDerivation
Date: Tue, 12 Aug 2025 16:57:23 +0000
Message-ID: <431756.rc2270564498@nixpkgs.nixlore.dev>
In-Reply-To: <431756.patch.7151ae1bcdc0@nixpkgs.nixlore.dev>
References: <431756@nixpkgs.nixlore.dev> <431756.patch.7151ae1bcdc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431756#discussion_r2270564498
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -506,7 +562,7 @@ let
>                    "${attrs.pname}${staticMarker}${hostSuffix}-${attrs.version}"
>                );
>  
> -            builder = attrs.realBuilder or stdenv.shell;
> +            builder = attrs.realBuilder or stdenvShell;

`realBuilder` appears to only be set in `pkgs/development/python-modules/invisible-watermark/tests/python/default.nix` in Nixpkgs.

https://github.com/NixOS/nixpkgs/blame/ff58b6fb230c96c98d8c5bbe2b23c94dc16f921b/pkgs/development/python-modules/invisible-watermark/tests/python/default.nix#L22-L36

See https://github.com/NixOS/nixpkgs/pull/260784, merged by @symphorien.
