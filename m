From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdrpp: fix darwin build & server mode, add options, simplify
Date: Tue, 25 Nov 2025 15:40:24 +0000
Message-ID: <452963.rc2560482878@nixpkgs.nixlore.dev>
In-Reply-To: <452963.rc2560471640@nixpkgs.nixlore.dev>
References: <452963@nixpkgs.nixlore.dev> <452963.rc2560471640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452963#discussion_r2560482878
X-GitHub-Login: SuperSandro2000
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

Na, this is just a warning clang per default treats as error.
