From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hdf5_2: init at 2.2.0
Date: Sun, 05 Apr 2026 21:15:30 +0000
Message-ID: <482818.rc3037364894@nixpkgs.nixlore.dev>
In-Reply-To: <482818.patch.7a9f57176d2c@nixpkgs.nixlore.dev>
References: <482818@nixpkgs.nixlore.dev> <482818.patch.7a9f57176d2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482818#discussion_r3037364894
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hd/hdf5_2/package.nix b/pkgs/by-name/hd/hdf5_2/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +    # (lib.cmakeBool "HDF5_USE_GNU_DIRS" true)
> +    (lib.cmakeFeature "HDF5_INSTALL_CMAKE_DIR" "${placeholder "dev"}/lib/cmake")
> +    (lib.cmakeFeature "HDF5_INSTALL_INCLUDE_DIR" "${placeholder "dev"}/include")
> +    (lib.cmakeBool "BUILD_STATIC_LIBS" enableStatic)
> +    (lib.cmakeBool "BUILD_SHARED_LIBS" enableShared)
> +    (lib.cmakeBool "HDF5_ENABLE_SZIP_SUPPORT" true)
> +    (lib.cmakeBool "HDF5_ENABLE_ZLIB_SUPPORT" true)
> +    (lib.cmakeBool "HDF5_ENABLE_SZIP_ENCODING" true)

duplicated of -DHDF5_ENABLE_SZIP_SUPPORT=ON as
```
cmake_dependent_option (HDF5_ENABLE_SZIP_ENCODING "Use SZip Encoding" ON HDF5_ENABLE_SZIP_SUPPORT OFF)
```
set the default to true when we enable szip support
