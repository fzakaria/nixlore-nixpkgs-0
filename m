From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib-ng: fix cygwin build
Date: Sat, 03 Jan 2026 19:17:15 +0000
Message-ID: <476286.rc2659096486@nixpkgs.nixlore.dev>
In-Reply-To: <476286.rc2659018694@nixpkgs.nixlore.dev>
References: <476286@nixpkgs.nixlore.dev> <476286.rc2659018694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476286#discussion_r2659096486
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zl/zlib-ng/package.nix b/pkgs/by-name/zl/zlib-ng/package.nix
> @@ -45,7 +45,10 @@ stdenv.mkDerivation rec {
>      "-DBUILD_SHARED_LIBS=ON"
>      "-DINSTALL_UTILS=ON"
>    ]
> -  ++ lib.optionals withZlibCompat [ "-DZLIB_COMPAT=ON" ];
> +  ++ lib.optionals withZlibCompat [ "-DZLIB_COMPAT=ON" ]
> +  ++ lib.optional (
> +    stdenv.buildPlatform != stdenv.hostPlatform && stdenv.hostPlatform.isCygwin

Changed to your suggestion.  I wonder if $RC is used outside of cmake?  I don't see anything obvious.  Maybe it would be best to do it in `build-support/lib/cmake.nix`?
