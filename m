From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {libbladeRF,uhd}: fix darwin-aarch64 builds
Date: Sun, 02 Nov 2025 16:07:01 +0000
Message-ID: <457704.rc2484884289@nixpkgs.nixlore.dev>
In-Reply-To: <457704.rc2484409469@nixpkgs.nixlore.dev>
References: <457704@nixpkgs.nixlore.dev> <457704.rc2484409469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457704#discussion_r2484884289
X-GitHub-Login: cyclic-pentane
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

Unfortunately not - but I also have an aarch64-darwin machine I'm using Nix on, so I might try to debug this one of these days too.
