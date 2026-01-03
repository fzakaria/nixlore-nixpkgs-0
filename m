From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] ffmpeg: enable MinGW cross-compilation
Date: Sat, 03 Jan 2026 21:23:51 +0000
Message-ID: <476638.rc2659158018@nixpkgs.nixlore.dev>
In-Reply-To: <476638.patch.7102d2d0f0c7@nixpkgs.nixlore.dev>
References: <476638@nixpkgs.nixlore.dev> <476638.patch.7102d2d0f0c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476638#discussion_r2659158018
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libevent/package.nix b/pkgs/by-name/li/libevent/package.nix
> @@ -16,27 +19,66 @@ stdenv.mkDerivation rec {
> [...]
> +      "-DEVENT__LIBRARY_TYPE=${if static then "STATIC" else "BOTH"}"
> +      "-DEVENT_LIBRARY_TYPE=${if static then "STATIC" else "BOTH"}"
> +
> +      "-DEVENT__DISABLE_BENCHMARK=ON"
> +      "-DEVENT__DISABLE_TESTS=ON"
> +      "-DEVENT__DISABLE_REGRESS=ON"
> +      "-DEVENT__DISABLE_SAMPLES=ON"
> +      "-DEVENT__DISABLE_MBEDTLS=ON"

nit: use `lib.cmakeBool` and `lib.cmakeFeature` here?
