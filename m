From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hdf5_2: init at 2.2.0
Date: Thu, 29 Jan 2026 13:38:59 +0000
Message-ID: <482818.rc2741705070@nixpkgs.nixlore.dev>
In-Reply-To: <482818.r3722792409@nixpkgs.nixlore.dev>
References: <482818@nixpkgs.nixlore.dev> <482818.r3722792409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482818#discussion_r2741705070
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hd/hdf5_2_0/package.nix b/pkgs/by-name/hd/hdf5_2_0/package.nix
> @@ -0,0 +1,150 @@
> [...]
> +    "-DHDF5_INSTALL_CMAKE_DIR=${placeholder "dev"}/lib/cmake"
> +    "-DBUILD_STATIC_LIBS=${lib.boolToString enableStatic}"
> +  ]
> +  ++ lib.optional stdenv.hostPlatform.isDarwin "-DHDF5_BUILD_WITH_INSTALL_NAME=ON"
> +  ++ lib.optional cppSupport "-DHDF5_BUILD_CPP_LIB=ON"
> +  ++ lib.optional fortranSupport "-DHDF5_PROVIDES_FORTRAN=ON"
> +  ++ lib.optional szipSupport "-DHDF5_PROVIDES_SZIP_SUPPORT=ON"
> +  ++ lib.optional zlibSupport "-DHDF5_PROVIDES_ZLIB_SUPPORT=ON"

```suggestion
  ++ lib.optional fortranSupport "-DHDF5_BUILD_FORTRAN=ON"
  ++ lib.optional szipSupport "-DHDF5_ENABLE_SZIP_SUPPORT=ON"
  ++ lib.optional zlibSupport "-DHDF5_ENABLE_ZLIB_SUPPORT=ON"
```
HDF5_PROVIDES* are set by HDF5_ENABLE* options, we cannot override them in cmake configure options
