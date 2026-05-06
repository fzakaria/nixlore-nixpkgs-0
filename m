From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] minizip-ng{-compat}: split compat, fixup cmake options, 4.1.0 -> 4.2.1, strictDeps, add kuflierl as maintainer
Date: Wed, 06 May 2026 22:58:28 +0000
Message-ID: <506086.rc3198015491@nixpkgs.nixlore.dev>
In-Reply-To: <506086.patch.edcd4f4efbd6@nixpkgs.nixlore.dev>
References: <506086@nixpkgs.nixlore.dev> <506086.patch.edcd4f4efbd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506086#discussion_r3198015491
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minizip-ng/package.nix b/pkgs/by-name/mi/minizip-ng/package.nix
> @@ -40,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
>      "-DMZ_OPENSSL=ON"
>      "-DMZ_BUILD_TESTS=${if finalAttrs.finalPackage.doCheck then "ON" else "OFF"}"
>      "-DMZ_BUILD_UNIT_TESTS=${if finalAttrs.finalPackage.doCheck then "ON" else "OFF"}"
> -    "-DMZ_LIB_SUFFIX='-ng'"
> +    "-DMZ_COMPAT=${if enableCompat then "ON" else "OFF"}"
>    ]

Please use the cmake helper that exist under lib.
