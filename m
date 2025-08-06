From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zlib: use default configure script on windows
Date: Wed, 06 Aug 2025 23:58:40 +0000
Message-ID: <428871.rc2258563613@nixpkgs.nixlore.dev>
In-Reply-To: <428871.rc2234576028@nixpkgs.nixlore.dev>
References: <428871@nixpkgs.nixlore.dev> <428871.rc2234576028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428871#discussion_r2258563613
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
> @@ -105,7 +107,8 @@ stdenv.mkDerivation (finalAttrs: {
>      # Non-typical naming confuses libtool which then refuses to use zlib's DLL
>      # in some cases, e.g. when compiling libpng.
>      + lib.optionalString (stdenv.hostPlatform.isMinGW && shared) ''
> -      ln -s zlib1.dll $out/bin/libz.dll
> +      mkdir -p $out/bin
> +      mv $out/lib/*.dll* $out/bin

I thought there was a setup hook that did this for you, but I guess not.
