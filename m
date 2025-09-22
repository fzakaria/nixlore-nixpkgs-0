From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libLAS: fix build with cmake4
Date: Mon, 22 Sep 2025 13:22:40 +0000
Message-ID: <445202.rc2368378237@nixpkgs.nixlore.dev>
In-Reply-To: <445202.rc2368117616@nixpkgs.nixlore.dev>
References: <445202@nixpkgs.nixlore.dev> <445202.rc2368117616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445202#discussion_r2368378237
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

upstream libLAS still use cmake_minimum_required(VERSION 2.8.11),
This is not compatible with cmake4 as compatibility with CMake < 3.5 has been removed from CMake4.
```
 > CMake Error at CMakeLists.txt:67 (cmake_minimum_required):
 >   Compatibility with CMake < 3.5 has been removed from CMake.
 >
 >   Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
 >   to tell CMake that the project requires at least <min> but has been updated
 >   to work with policies introduced by <max> or earlier.
 >
 >   Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.
```
We should either specify cmake_minimum_required(VERSION 2.8.11...4.1)
or use -DCMAKE_POLICY_VERSION_MINIMUM=3.5.

A simple comment "# fix build with cmake4" does not help when we can remove it.
The best solution would be open a MR to upstream to support cmake4. But i am not sure about the supported cmake version range yet.
