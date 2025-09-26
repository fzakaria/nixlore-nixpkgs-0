From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fltk 1.3.8 -> 1.3.11, clean up
Date: Fri, 26 Sep 2025 12:36:37 +0000
Message-ID: <446331.rc2382283835@nixpkgs.nixlore.dev>
In-Reply-To: <446331.patch.47a5a7e05da4@nixpkgs.nixlore.dev>
References: <446331@nixpkgs.nixlore.dev> <446331.patch.47a5a7e05da4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446331#discussion_r2382283835
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fltk/1.4.nix b/pkgs/development/libraries/fltk/1.4.nix
> @@ -103,40 +120,42 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    cmakeFlags = [
>      # Common
> -    "-DFLTK_BUILD_SHARED_LIBS=${onOff (!stdenv.hostPlatform.isStatic)}"
> +    (lib.cmakeBool "FLTK_BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
>      "-DFLTK_USE_SYSTEM_LIBDECOR=ON"
>      "-DFLTK_USE_SYSTEM_LIBJPEG=ON"
>      "-DFLTK_USE_SYSTEM_LIBPNG=ON"
>      "-DFLTK_USE_SYSTEM_ZLIB=ON"

Same suggestion as https://github.com/NixOS/nixpkgs/pull/446331/files#r2382272251.
