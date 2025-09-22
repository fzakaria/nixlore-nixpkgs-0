From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libLAS: fix build with cmake4
Date: Mon, 22 Sep 2025 15:20:21 +0000
Message-ID: <445202.rc2368968787@nixpkgs.nixlore.dev>
In-Reply-To: <445202.rc2368117616@nixpkgs.nixlore.dev>
References: <445202@nixpkgs.nixlore.dev> <445202.rc2368117616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445202#discussion_r2368968787
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libLAS/package.nix b/pkgs/by-name/li/libLAS/package.nix
> @@ -53,32 +63,33 @@ stdenv.mkDerivation rec {
> [...]
> -    "-DWITH_LASZIP=ON"
> -    # libLAS is currently not compatible with LASzip 3,
> -    # see https://github.com/libLAS/libLAS/issues/144.
> -    "-DLASZIP_INCLUDE_DIR=${laszip_2}/include"
> -    "-DCMAKE_EXE_LINKER_FLAGS=-pthread"
> +    (lib.cmakeBool "WITH_LASZIP" true)
> +    (lib.cmakeFeature "CMAKE_EXE_LINKER_FLAGS" "-pthread")
> +    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")

> Please do a `substituteInPlace CMakeLists.txt --replace-fail` if possible, so that we can know once this is no longer necessary due to upstream fixing it and drop it then. I’d also recommend 3.10 over 3.5, which is already deprecated.

from 3.10 to what ? or just use cmake_minimum_required(VERSION 3.10)
