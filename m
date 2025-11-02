From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {libbladeRF,uhd}: fix darwin-aarch64 builds
Date: Sun, 02 Nov 2025 09:33:40 +0000
Message-ID: <457704.rc2484409469@nixpkgs.nixlore.dev>
In-Reply-To: <457704.patch.dbfa4e29b6eb@nixpkgs.nixlore.dev>
References: <457704@nixpkgs.nixlore.dev> <457704.patch.dbfa4e29b6eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457704#discussion_r2484409469
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libbladeRF/package.nix b/pkgs/by-name/li/libbladeRF/package.nix
> @@ -62,7 +62,7 @@ stdenv.mkDerivation rec {
>    ];
>  
>    env = lib.optionalAttrs stdenv.cc.isClang {
> -    NIX_CFLAGS_COMPILE = "-Wno-error=unused-but-set-variable";
> +    NIX_CFLAGS_COMPILE = "-Wno-error=unused-but-set-variable -Wno-error=tautological-overlap-compare";

Same here. I never had direct access to Darwin machines along with the motivation to do so to test this thoroughly, but it'd be great to debug these build failures with upstream. They seem to be pretty active. Also, cc @cyclic-pentane per https://github.com/Nuand/bladeRF/pull/984#issuecomment-3382860239 - I assume they have some relevant knowledge :).
