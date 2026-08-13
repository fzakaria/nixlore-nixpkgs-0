From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zlib: use default configure script on windows
Date: Thu, 13 Aug 2026 14:07:19 +0000
Message-ID: <428871.rc3776066630@nixpkgs.nixlore.dev>
In-Reply-To: <428871.patch.785ec6b49ad9@nixpkgs.nixlore.dev>
References: <428871@nixpkgs.nixlore.dev> <428871.patch.785ec6b49ad9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428871#discussion_r3776066630
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
> @@ -101,11 +100,6 @@ stdenv.mkDerivation (finalAttrs: {
>        for file in $out/lib/*.so* $out/lib/*.dylib* ; do
>          ${stdenv.cc.bintools.targetPrefix}install_name_tool -id "$file" $file
>        done
> -    ''
> -    # Non-typical naming confuses libtool which then refuses to use zlib's DLL
> -    # in some cases, e.g. when compiling libpng.

Tested against `libpng` in cross compiles and this issue seems to be resolve. libpng now builds cleanly without the linkage.
