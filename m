From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fltk 1.3.8 -> 1.3.11, clean up
Date: Fri, 26 Sep 2025 13:39:59 +0000
Message-ID: <446331.rc2382465255@nixpkgs.nixlore.dev>
In-Reply-To: <446331.rc2382272251@nixpkgs.nixlore.dev>
References: <446331@nixpkgs.nixlore.dev> <446331.rc2382272251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446331#discussion_r2382465255
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fltk/default.nix b/pkgs/development/libraries/fltk/default.nix
> @@ -101,47 +101,41 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
>    cmakeFlags = [
>      # Common
> -    "-DOPTION_BUILD_SHARED_LIBS=${onOff withShared}"
> +    (lib.cmakeBool "OPTION_BUILD_SHARED_LIBS" withShared)
>      "-DOPTION_USE_SYSTEM_ZLIB=ON"
>      "-DOPTION_USE_SYSTEM_LIBJPEG=ON"
>      "-DOPTION_USE_SYSTEM_LIBPNG=ON"

done
