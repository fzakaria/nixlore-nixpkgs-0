From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] hdf5_1_14: remove
Date: Mon, 23 Nov 2026 16:56:23 +0000
Message-ID: <592191.patch.ed00e78940e8@nixpkgs.nixlore.dev>
In-Reply-To: <592191@nixpkgs.nixlore.dev>
References: <592191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592191/commits/ed00e78940e8dd61d3766f3217551f42c93d8b8e
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EOL since March 2025
---
 pkgs/by-name/hd/hdf5_1_14/package.nix | 176 --------------------------
 1 file changed, 176 deletions(-)
 delete mode 100644 pkgs/by-name/hd/hdf5_1_14/package.nix

diff --git a/pkgs/by-name/hd/hdf5_1_14/package.nix b/pkgs/by-name/hd/hdf5_1_14/package.nix
deleted file mode 100644
index 7c42d7c98618..000000000000
--- a/pkgs/by-name/hd/hdf5_1_14/package.nix
+++ /dev/null
@@ -1,176 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  cmake,
-  fixDarwinDylibNames,
-  removeReferencesTo,
-  cppSupport ? true,
-  fortranSupport ? false,
-  gfortran,
-  zlibSupport ? true,
-  zlib,
-  szipSupport ? true,
-  libaec,
-  mpiSupport ? false,
-  mpi,
-  enableShared ? !stdenv.hostPlatform.isStatic,
-  enableStatic ? stdenv.hostPlatform.isStatic,
-  javaSupport ? false,
-  jdk,
-  apiVersion ? null,
-  threadsafe ? false,
-  ros3Support ? false,
-  curl,
-  aws-c-s3,
-  aws-c-auth,
-  aws-c-common,
-  aws-c-cal,
-  aws-c-io,
-  aws-c-http,
-  aws-c-compression,
-  aws-checksums,
-  s2n-tls,
-  python3,
-}:
-
-let
-  inherit (lib) optional optionals;
-in
-
-stdenv.mkDerivation (finalAttrs: {
-  version = "1.14.6";
-  pname =
-    "hdf5"
-    + lib.optionalString cppSupport "-cpp"
-    + lib.optionalString fortranSupport "-fortran"
-    + lib.optionalString mpiSupport "-mpi"
-    + lib.optionalString threadsafe "-threadsafe";
-
-  src = fetchFromGitHub {
-    owner = "HDFGroup";
-    repo = "hdf5";
-    tag = "hdf5_${finalAttrs.version}";
-    hash = "sha256-mJTax+VWAL3Amkq3Ij8fxazY2nfpMOTxYMUQlTvY/rg=";
-  };
-
-  patches = [
-    (fetchpatch {
-      name = "reproducible-build.patch";
-      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/hdf5/-/raw/721d33408db902ff738db18f1e977611d49b4ba8/hdf5-make-reproducible.patch";
-      hash = "sha256-Z31dCsLjYpqjoGXooOXI81EPjPwyTK8890xCENTh8aM=";
-    })
-  ];
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  passthru = {
-    inherit
-      cppSupport
-      fortranSupport
-      zlibSupport
-      zlib
-      szipSupport
-      libaec
-      mpiSupport
-      mpi
-      ;
-    fortran = gfortran;
-  };
-
-  outputs = [
-    "out"
-    "dev"
-    "bin"
-  ];
-
-  nativeBuildInputs = [
-    removeReferencesTo
-    cmake
-  ]
-  ++ optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames
-  ++ optional fortranSupport gfortran;
-
-  buildInputs =
-    optional fortranSupport gfortran
-    ++ optional szipSupport libaec
-    ++ optional javaSupport jdk
-    ++ optionals ros3Support [
-      curl
-      aws-c-s3
-      aws-c-auth
-      aws-c-common
-      aws-c-cal
-      aws-c-io
-      aws-c-http
-      aws-c-compression
-      aws-checksums
-      s2n-tls
-    ];
-
-  propagatedBuildInputs = optional zlibSupport zlib ++ optional mpiSupport mpi;
-
-  cmakeFlags = [
-    "-DHDF5_INSTALL_CMAKE_DIR=${placeholder "dev"}/lib/cmake"
-    (lib.cmakeBool "BUILD_STATIC_LIBS" enableStatic)
-    (lib.cmakeBool "BUILD_SHARED_LIBS" enableShared)
-    (lib.cmakeBool "HDF5_BUILD_CPP_LIB" cppSupport)
-    (lib.cmakeBool "HDF5_BUILD_FORTRAN" fortranSupport)
-    (lib.cmakeBool "HDF5_ENABLE_SZIP_SUPPORT" szipSupport)
-    (lib.cmakeBool "HDF5_ENABLE_PARALLEL" mpiSupport)
-    (lib.cmakeBool "HDF5_BUILD_JAVA" javaSupport)
-    (lib.cmakeBool "HDF5_ENABLE_THREADSAFE" threadsafe)
-    (lib.cmakeBool "HDF5_BUILD_HL_LIB" (!threadsafe))
-    (lib.cmakeBool "HDF5_ENABLE_NONSTANDARD_FEATURE_FLOAT16" true)
-    (lib.cmakeBool "HDF5_ENABLE_ROS3_VFD" ros3Support)
-  ]
-  ++ lib.optional (apiVersion != null) (lib.cmakeFeature "HDF5_DEFAULT_API_VERSION" apiVersion);
-
-  postInstall = ''
-    find "$out" -type f -exec remove-references-to -t ${stdenv.cc} '{}' +
-    moveToOutput 'bin/' "''${!outputBin}"
-    moveToOutput 'bin/h5cc' "''${!outputDev}"
-    moveToOutput 'bin/h5c++' "''${!outputDev}"
-    moveToOutput 'bin/h5fc' "''${!outputDev}"
-    moveToOutput 'bin/h5pcc' "''${!outputDev}"
-    moveToOutput 'bin/h5hlcc' "''${!outputDev}"
-    moveToOutput 'bin/h5hlc++' "''${!outputDev}"
-  ''
-  # The shared build creates binaries with -shared suffixes,
-  # so we remove these suffixes.
-  + lib.optionalString enableShared ''
-    pushd ''${!outputBin}/bin
-    for file in *-shared; do
-      mv "$file" "''${file%%-shared}"
-    done
-    popd
-  ''
-  + lib.optionalString fortranSupport ''
-    mv $out/mod/shared $dev/include
-    rm -r $out/mod
-
-    find "$out" -type f -exec remove-references-to -t ${gfortran} '{}' +
-  '';
-
-  enableParallelBuilding = true;
-
-  passthru.tests = {
-    inherit (python3.pkgs) h5py;
-  };
-
-  meta = {
-    description = "Data model, library, and file format for storing and managing data";
-    longDescription = ''
-      HDF5 supports an unlimited variety of datatypes, and is designed for flexible and efficient
-      I/O and for high volume and complex data. HDF5 is portable and is extensible, allowing
-      applications to evolve in their use of HDF5. The HDF5 Technology suite includes tools and
-      applications for managing, manipulating, viewing, and analyzing data in the HDF5 format.
-    '';
-    license = lib.licenses.bsd3; # Lawrence Berkeley National Labs BSD 3-Clause variant
-    maintainers = [ lib.maintainers.markuskowa ];
-    homepage = "https://www.hdfgroup.org/HDF5/";
-    platforms = lib.platforms.unix;
-  };
-})
