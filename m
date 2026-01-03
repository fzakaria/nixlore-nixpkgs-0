From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib-ng: fix cygwin build
Date: Sat, 03 Jan 2026 18:50:27 +0000
Message-ID: <476286.rc2659082484@nixpkgs.nixlore.dev>
In-Reply-To: <476286.rc2659018694@nixpkgs.nixlore.dev>
References: <476286@nixpkgs.nixlore.dev> <476286.rc2659018694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476286#discussion_r2659082484
X-GitHub-Login: Ericson2314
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

(I am looking into this)
