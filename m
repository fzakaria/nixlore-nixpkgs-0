From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] llvmPackages_{12,13,14,15,16,17}: drop
Date: Fri, 05 Sep 2025 20:50:41 +0000
Message-ID: <440273.rc2326026122@nixpkgs.nixlore.dev>
In-Reply-To: <440273.patch.2dac87bbdecf@nixpkgs.nixlore.dev>
References: <440273@nixpkgs.nixlore.dev> <440273.patch.2dac87bbdecf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440273#discussion_r2326026122
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libcxx/default.nix b/pkgs/development/compilers/llvm/common/libcxx/default.nix
> @@ -132,171 +106,121 @@ let
> [...]
> -      "out"
> -      "dev"
> -    ];
> -
> -    preConfigure = lib.optionalString stdenv.hostPlatform.isMusl ''
> -      patchShebangs utils/cat_files.py
> -    '';
> +stdenv.mkDerivation (finalAttrs: {

The amount of things cleaned up in this derivation are almost enough _just on their own_ ❤️
