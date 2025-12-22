From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aalib: fix build with structuredAttrs
Date: Mon, 22 Dec 2025 17:11:45 +0000
Message-ID: <470423.rc2640575361@nixpkgs.nixlore.dev>
In-Reply-To: <470423.rc2639321112@nixpkgs.nixlore.dev>
References: <470423@nixpkgs.nixlore.dev> <470423.rc2639321112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470423#discussion_r2640575361
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aa/aalib/package.nix b/pkgs/by-name/aa/aalib/package.nix
> @@ -48,15 +47,20 @@ stdenv.mkDerivation rec {
>    ];
>  
>    env = lib.optionalAttrs stdenv.cc.isGNU {
> -    NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
> +    NIX_CFLAGS_COMPILE = toString [
> +      "-Wno-error=implicit-function-declaration"
> +      "-Wno-error=return-mismatch"

I looked into this again and something different is going on: the configure script tries to run `uname` to get system/machine information, but it also allows a `$system`/`$machine` environment variable to override this. In the default `__structuredAttrs = false;` case, the variable `system` is actually exported by default so it gets used instead.

Apparently this triggers some different behaviour down the line but after trying to diff the logs and environment I'm not sure where the divergence happens.

The "simplest" fix for `__structuredAttrs = true;` seems to be adding `export system` to `preConfigure` but that feels dirty. It's the best I've got at the moment for making the package compatible, but suggestions are appreciated. Adding `"-Wno-error=return-mismatch"` doesn't seem to be the way though.
