From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: disable vectorized CRC32 when cross-compiling for s390x
Date: Wed, 01 Apr 2026 11:22:22 +0000
Message-ID: <505640.rc3021449101@nixpkgs.nixlore.dev>
In-Reply-To: <505640.rc3021423823@nixpkgs.nixlore.dev>
References: <505640@nixpkgs.nixlore.dev> <505640.rc3021423823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505640#discussion_r3021449101
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
> @@ -76,7 +76,10 @@ stdenv.mkDerivation (finalAttrs: {
>      "--libdir=${placeholder (if splitStaticOutput then "static" else "out")}/lib"
>      # See comment near splitStaticOutput argument
>      (lib.enableFeature shared "shared")
> -  ];
> +  ]
> +  # Disable vectorized CRC32 when cross-compiling for s390x.
> +  # The crc32_vx.c code requires -mvx but the build does not pass it.

Done, updated the comment to explain that zlib's configure only recognizes `--disable-crcvx` (no `--enable-crcvx`), so `lib.enableFeature` cannot be used.
