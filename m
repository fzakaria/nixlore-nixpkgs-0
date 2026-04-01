From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: disable vectorized CRC32 when cross-compiling for s390x
Date: Wed, 01 Apr 2026 11:17:23 +0000
Message-ID: <505640.rc3021426914@nixpkgs.nixlore.dev>
In-Reply-To: <505640.patch.dcb1e1215068@nixpkgs.nixlore.dev>
References: <505640@nixpkgs.nixlore.dev> <505640.patch.dcb1e1215068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505640#discussion_r3021426914
X-GitHub-Login: doronbehar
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
> +  ++ lib.optional (stdenv.hostPlatform.isS390 && stdenv.hostPlatform != stdenv.buildPlatform) "--disable-crcvx";

Another question: Is this upstream commit from last week relevant?

https://github.com/madler/zlib/commit/60ab906ea29f4f67204c4398be4ec5af8d7e87c7

The commit title of it seems related.
