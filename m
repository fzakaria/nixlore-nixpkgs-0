From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hdf5{,_1_10,-{mpi,cpp,fortran{,-mpi},threadsafe}}: migrate to by-name, cleanup optional, optionals in hdf5
Date: Sun, 19 Apr 2026 12:56:15 +0000
Message-ID: <510302.rc3106856117@nixpkgs.nixlore.dev>
In-Reply-To: <510302.patch.b90a2eb83d2d@nixpkgs.nixlore.dev>
References: <510302@nixpkgs.nixlore.dev> <510302.patch.b90a2eb83d2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510302#discussion_r3106856117
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hd/hdf5/package.nix b/pkgs/by-name/hd/hdf5/package.nix
> @@ -91,21 +91,21 @@ stdenv.mkDerivation rec {
> [...]
> -  ++ lib.optional javaSupport "-DHDF5_BUILD_JAVA=ON"
> -  ++ lib.optional usev110Api "-DDEFAULT_API_VERSION=v110"
> -  ++ lib.optionals threadsafe [
> +  ++ optional stdenv.hostPlatform.isDarwin "-DHDF5_BUILD_WITH_INSTALL_NAME=ON"
> +  ++ optional cppSupport "-DHDF5_BUILD_CPP_LIB=ON"
> +  ++ optional fortranSupport "-DHDF5_BUILD_FORTRAN=ON"
> +  ++ optional szipSupport "-DHDF5_ENABLE_SZIP_SUPPORT=ON"
> +  ++ optionals mpiSupport [ "-DHDF5_ENABLE_PARALLEL=ON" ]

Let's use `optional` here too.
