From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aalib: fix build with structuredAttrs
Date: Mon, 22 Dec 2025 16:09:15 +0000
Message-ID: <470423.rc2640412541@nixpkgs.nixlore.dev>
In-Reply-To: <470423.rc2639321112@nixpkgs.nixlore.dev>
References: <470423@nixpkgs.nixlore.dev> <470423.rc2639321112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470423#discussion_r2640412541
X-GitHub-Login: fabianhjr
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

Probably gcc15 fallout but would be better to send this change to staging-next if it fixes a failing build.
