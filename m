From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libLAS: fix build with cmake4
Date: Mon, 22 Sep 2025 13:43:09 +0000
Message-ID: <445202.rc2368477429@nixpkgs.nixlore.dev>
In-Reply-To: <445202.rc2368117616@nixpkgs.nixlore.dev>
References: <445202@nixpkgs.nixlore.dev> <445202.rc2368117616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445202#discussion_r2368477429
X-GitHub-Login: nh2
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

Just put this explanation

> upstream libLAS still use cmake_minimum_required(VERSION 2.8.11),
> This is not compatible with cmake4 as compatibility with CMake < 3.5 has been removed from CMake4.

into a code comment above
```
    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")
```
That will be enough.

Then anybody reading the code knows why the line is there, without having to do Github issue/PR archeology.
