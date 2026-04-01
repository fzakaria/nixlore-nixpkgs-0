From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: disable vectorized CRC32 when cross-compiling for s390x
Date: Wed, 01 Apr 2026 11:28:41 +0000
Message-ID: <505640.rc3021478810@nixpkgs.nixlore.dev>
In-Reply-To: <505640.rc3021426914@nixpkgs.nixlore.dev>
References: <505640@nixpkgs.nixlore.dev> <505640.rc3021426914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505640#discussion_r3021478810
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

> Yes, that upstream commit fixes the root cause. It's not in any release yet though (latest is v1.3.2), so we still need the workaround. Added a TODO to remove it once a release includes that fix.

Maybe you could simply `fetchpatch` it? It would be easier to notice it doesn't apply in the next release, and hence remove it (in comparison to notice a TODO down near the `configureFlags`).
