From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] hdf5: 1.14.6 -> 2.2.0
Date: Mon, 23 Nov 2026 16:56:21 +0000
Message-ID: <592191.patch.1078b06afa20@nixpkgs.nixlore.dev>
In-Reply-To: <592191@nixpkgs.nixlore.dev>
References: <592191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592191/commits/1078b06afa20076ae6f293143652fa2e6550ee15
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

replace version 1.14.6 with 2.2.0
---
 pkgs/by-name/hd/hdf5/package.nix              | 189 +++++++++-------
 pkgs/by-name/hd/hdf5/reproducible-build.patch |  26 +++
 pkgs/by-name/hd/hdf5_1_14/package.nix         | 176 +++++++++++++++
 pkgs/by-name/hd/hdf5_2/package.nix            | 213 ------------------
 .../hd/hdf5_2/reproducible-build.patch        |  26 ---
 5 files changed, 315 insertions(+), 315 deletions(-)
 create mode 100644 pkgs/by-name/hd/hdf5/reproducible-build.patch
 create mode 100644 pkgs/by-name/hd/hdf5_1_14/package.nix
 delete mode 100644 pkgs/by-name/hd/hdf5_2/package.nix
 delete mode 100644 pkgs/by-name/hd/hdf5_2/reproducible-build.patch

diff --git a/pkgs/by-name/hd/hdf5/package.nix b/pkgs/by-name/hd/hdf5/package.nix
index 7c42d7c98618..9d77cb06ec1a 100644
--- a/pkgs/by-name/hd/hdf5/package.nix
+++ b/pkgs/by-name/hd/hdf5/package.nix
@@ -2,24 +2,22 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
-  fixDarwinDylibNames,
-  removeReferencesTo,
-  cppSupport ? true,
-  fortranSupport ? false,
+  pkg-config,
+  ninja,
   gfortran,
-  zlibSupport ? true,
+  mpi,
+  mpiCheckPhaseHook,
+  jdk,
+  libaec,
   zlib,
+  testers,
+  ctestCheckHook,
   szipSupport ? true,
-  libaec,
+  cppSupport ? true,
+  fortranSupport ? false,
   mpiSupport ? false,
-  mpi,
-  enableShared ? !stdenv.hostPlatform.isStatic,
-  enableStatic ? stdenv.hostPlatform.isStatic,
   javaSupport ? false,
-  jdk,
-  apiVersion ? null,
   threadsafe ? false,
   ros3Support ? false,
   curl,
@@ -32,15 +30,30 @@
   aws-c-compression,
   aws-checksums,
   s2n-tls,
-  python3,
+  apiVersion ? null,
 }:
 
+# cpp and mpi options are mutually exclusive
+# "-DALLOW_UNSUPPORTED=ON" could be used to force the build.
+assert !cppSupport || !mpiSupport;
+
+# See https://github.com/HDFGroup/hdf5/blob/develop/CMakeLists.txt
+# for valid versions
+assert lib.elem apiVersion [
+  "v16"
+  "v18"
+  "v110"
+  "v112"
+  "v114"
+  "v200"
+  null
+];
 let
-  inherit (lib) optional optionals;
+  enableShared = !stdenv.hostPlatform.isStatic;
+  enableStatic = stdenv.hostPlatform.isStatic;
 in
-
 stdenv.mkDerivation (finalAttrs: {
-  version = "1.14.6";
+  version = "2.2.0-unstable-2026-11-04";
   pname =
     "hdf5"
     + lib.optionalString cppSupport "-cpp"
@@ -51,33 +64,63 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "HDFGroup";
     repo = "hdf5";
-    tag = "hdf5_${finalAttrs.version}";
-    hash = "sha256-mJTax+VWAL3Amkq3Ij8fxazY2nfpMOTxYMUQlTvY/rg=";
+    rev = "3447b0b751c346c14098a2d72d2f2aec38c8b8a0";
+    hash = "sha256-JwEfwMn4CmLPI/4T41U4h4FaFMegYOcZwb2MU4klCQ8=";
   };
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   patches = [
-    (fetchpatch {
-      name = "reproducible-build.patch";
-      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/hdf5/-/raw/721d33408db902ff738db18f1e977611d49b4ba8/hdf5-make-reproducible.patch";
-      hash = "sha256-Z31dCsLjYpqjoGXooOXI81EPjPwyTK8890xCENTh8aM=";
-    })
+    ./reproducible-build.patch
   ];
 
-  strictDeps = true;
-  __structuredAttrs = true;
+  # https://github.com/HDFGroup/hdf5/issues/6791
+  postPatch = ''
+    substituteInPlace src/CMakeLists.txt fortran/src/CMakeLists.txt c++/src/CMakeLists.txt hl/c++/src/CMakeLists.txt hl/fortran/src/CMakeLists.txt hl/src/CMakeLists.txt \
+      --replace-fail '\''${exec_prefix}/''${HDF5_INSTALL_LIB_DIR}' '"''${HDF5_INSTALL_LIB_DIR}"' \
+      --replace-fail '\''${prefix}/''${HDF5_INSTALL_INCLUDE_DIR}' '"''${HDF5_INSTALL_INCLUDE_DIR}"'
+
+    # HDF5_INSTALL_INCLUDE_DIR is absolute (CMAKE_INSTALL_INCLUDEDIR), so prefixing
+    # it with $<INSTALL_PREFIX> yields ''${_IMPORT_PREFIX}//nix/store/... in the
+    # exported targets. INSTALL_INTERFACE handles relative paths on its own.
+    for f in $(grep -rlF --include=CMakeLists.txt '$<INSTALL_PREFIX>/''${HDF5_INSTALL_INCLUDE_DIR}' .); do
+      substituteInPlace "$f" \
+        --replace-fail '$<INSTALL_PREFIX>/''${HDF5_INSTALL_INCLUDE_DIR}' "\''${HDF5_INSTALL_INCLUDE_DIR}"
+    done
+
+    # The hardcoded relative "include" is resolved against $out, which has no headers.
+    for f in $(grep -rlF --include=CMakeLists.txt 'INCLUDES DESTINATION include' .); do
+      substituteInPlace "$f" \
+        --replace-fail 'INCLUDES DESTINATION include' "INCLUDES DESTINATION \''${HDF5_INSTALL_INCLUDE_DIR}"
+    done
+
+    # The install prefix variables are a mess and break with abolsute paths,
+    # as well as don't seem to know what is what.
+    #
+    # I'm not confident this is comepletly correct yet, but needs something to
+    # use it.
+    substituteInPlace config/install/hdf5-config.cmake.in \
+      --replace-fail '"@PACKAGE_CURRENT_BUILD_DIR@/bin"' '"${placeholder "bin"}"' \
+      --replace-fail "@PACKAGE_SHARE_INSTALL_DIR@" "${placeholder "dev"}/lib/cmake/hdf5"
+  '';
 
   passthru = {
+    tests = {
+      cmake = testers.hasCmakeConfigModules {
+        package = finalAttrs.finalPackage.dev;
+        moduleNames = [
+          "hdf5"
+        ];
+      };
+    };
     inherit
+      szipSupport
       cppSupport
       fortranSupport
-      zlibSupport
-      zlib
-      szipSupport
-      libaec
       mpiSupport
       mpi
       ;
-    fortran = gfortran;
   };
 
   outputs = [
@@ -87,17 +130,21 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = [
-    removeReferencesTo
     cmake
+    pkg-config
+    ninja
+    ctestCheckHook
   ]
-  ++ optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames
-  ++ optional fortranSupport gfortran;
+  ++ lib.optional fortranSupport gfortran
+  # FindMPI locates MPI through the mpicc compiler wrapper
+  ++ lib.optionals mpiSupport [
+    mpi
+    mpiCheckPhaseHook
+  ];
 
   buildInputs =
-    optional fortranSupport gfortran
-    ++ optional szipSupport libaec
-    ++ optional javaSupport jdk
-    ++ optionals ros3Support [
+    lib.optional javaSupport jdk
+    ++ lib.optionals ros3Support [
       curl
       aws-c-s3
       aws-c-auth
@@ -110,55 +157,42 @@ stdenv.mkDerivation (finalAttrs: {
       s2n-tls
     ];
 
-  propagatedBuildInputs = optional zlibSupport zlib ++ optional mpiSupport mpi;
+  # Need to propagate cmake deps
+  propagatedBuildInputs = [
+    zlib
+  ]
+  ++ lib.optional szipSupport libaec
+  ++ lib.optional mpiSupport mpi;
 
   cmakeFlags = [
-    "-DHDF5_INSTALL_CMAKE_DIR=${placeholder "dev"}/lib/cmake"
+    # https://github.com/HDFGroup/hdf5/blob/fe7f2724301634e7d66cd2f938d4660332c4a803/config/cmake/MemcheckCacheinit.cmake#L16
+    # https://github.com/HDFGroup/hdf5/blob/fe7f2724301634e7d66cd2f938d4660332c4a803/CMakeBuildOptions.cmake#L3
+    (lib.cmakeBool "HDF5_USE_GNU_DIRS" true)
     (lib.cmakeBool "BUILD_STATIC_LIBS" enableStatic)
+    (lib.cmakeBool "BUILD_STATIC_EXECS" enableStatic)
+    (lib.cmakeBool "HDF5_ONLY_SHARED_LIBS" enableShared)
     (lib.cmakeBool "BUILD_SHARED_LIBS" enableShared)
+    (lib.cmakeBool "HDF5_ENABLE_SZIP_SUPPORT" szipSupport)
+    (lib.cmakeBool "HDF5_ENABLE_ZLIB_SUPPORT" true)
+    (lib.cmakeBool "HDF5_BUILD_WITH_INSTALL_NAME" stdenv.hostPlatform.isDarwin)
     (lib.cmakeBool "HDF5_BUILD_CPP_LIB" cppSupport)
     (lib.cmakeBool "HDF5_BUILD_FORTRAN" fortranSupport)
-    (lib.cmakeBool "HDF5_ENABLE_SZIP_SUPPORT" szipSupport)
     (lib.cmakeBool "HDF5_ENABLE_PARALLEL" mpiSupport)
     (lib.cmakeBool "HDF5_BUILD_JAVA" javaSupport)
     (lib.cmakeBool "HDF5_ENABLE_THREADSAFE" threadsafe)
-    (lib.cmakeBool "HDF5_BUILD_HL_LIB" (!threadsafe))
-    (lib.cmakeBool "HDF5_ENABLE_NONSTANDARD_FEATURE_FLOAT16" true)
+    (lib.cmakeBool "HDF5_BUILD_HL_LIB" (!threadsafe)) # high-level API and threadsafe is unsupported
     (lib.cmakeBool "HDF5_ENABLE_ROS3_VFD" ros3Support)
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
 
-    find "$out" -type f -exec remove-references-to -t ${gfortran} '{}' +
-  '';
-
-  enableParallelBuilding = true;
+    # broken in nixpkgs since around 1.14.3 -> 1.14.4.3
+    # https://github.com/HDFGroup/hdf5/issues/4208#issuecomment-2098698567
+    (lib.cmakeBool "HDF5_ENABLE_NONSTANDARD_FEATURE_FLOAT16" (
+      with stdenv.hostPlatform; !(isDarwin && isx86_64)
+    ))
+  ]
+  ++ lib.optional (apiVersion != null) (lib.cmakeFeature "HDF5_DEFAULT_API_VERSION" apiVersion)
+  ++ lib.optional mpiSupport (lib.cmakeFeature "MPIEXEC_MAX_NUMPROCS" "2");
 
-  passthru.tests = {
-    inherit (python3.pkgs) h5py;
-  };
+  doCheck = true;
 
   meta = {
     description = "Data model, library, and file format for storing and managing data";
@@ -168,8 +202,11 @@ stdenv.mkDerivation (finalAttrs: {
       applications to evolve in their use of HDF5. The HDF5 Technology suite includes tools and
       applications for managing, manipulating, viewing, and analyzing data in the HDF5 format.
     '';
-    license = lib.licenses.bsd3; # Lawrence Berkeley National Labs BSD 3-Clause variant
-    maintainers = [ lib.maintainers.markuskowa ];
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      markuskowa
+      doronbehar
+    ];
     homepage = "https://www.hdfgroup.org/HDF5/";
     platforms = lib.platforms.unix;
   };
diff --git a/pkgs/by-name/hd/hdf5/reproducible-build.patch b/pkgs/by-name/hd/hdf5/reproducible-build.patch
new file mode 100644
index 000000000000..a36dad7d602e
--- /dev/null
+++ b/pkgs/by-name/hd/hdf5/reproducible-build.patch
@@ -0,0 +1,26 @@
+diff --git a/src/H5build_settings.cmake.c.in b/src/H5build_settings.cmake.c.in
+index abd9737cb6..c46bc65a10 100644
+--- a/src/H5build_settings.cmake.c.in
++++ b/src/H5build_settings.cmake.c.in
+@@ -23,7 +23,7 @@ const char H5build_settings[]=
+     "                   HDF5 Version: @HDF5_PACKAGE_VERSION_STRING@\n"
+     "                  Configured on: @CONFIG_DATE@\n"
+     "                  Configured by: @CMAKE_GENERATOR@\n"
+-    "                    Host system: @CMAKE_HOST_SYSTEM@\n"
++    "                    Host system: \n"
+     "              Uname information: @CMAKE_SYSTEM_NAME@\n"
+     "                       Byte sex: @BYTESEX@\n"
+     "             Installation point: @CMAKE_INSTALL_PREFIX@\n"
+diff --git a/src/libhdf5.settings.in b/src/libhdf5.settings.in
+index e112119328..1bcc3a9c8e 100644
+--- a/src/libhdf5.settings.in
++++ b/src/libhdf5.settings.in
+@@ -6,7 +6,7 @@ General Information:
+                    HDF5 Version: @HDF5_PACKAGE_VERSION_STRING@
+                   Configured on: @CONFIG_DATE@
+                   Configured by: @CMAKE_GENERATOR@
+-                    Host system: @CMAKE_HOST_SYSTEM@
++                    Host system:
+               Uname information: @CMAKE_SYSTEM_NAME@
+                        Byte sex: @BYTESEX@
+              Installation point: @CMAKE_INSTALL_PREFIX@
diff --git a/pkgs/by-name/hd/hdf5_1_14/package.nix b/pkgs/by-name/hd/hdf5_1_14/package.nix
new file mode 100644
index 000000000000..7c42d7c98618
--- /dev/null
+++ b/pkgs/by-name/hd/hdf5_1_14/package.nix
@@ -0,0 +1,176 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  cmake,
+  fixDarwinDylibNames,
+  removeReferencesTo,
+  cppSupport ? true,
+  fortranSupport ? false,
+  gfortran,
+  zlibSupport ? true,
+  zlib,
+  szipSupport ? true,
+  libaec,
+  mpiSupport ? false,
+  mpi,
+  enableShared ? !stdenv.hostPlatform.isStatic,
+  enableStatic ? stdenv.hostPlatform.isStatic,
+  javaSupport ? false,
+  jdk,
+  apiVersion ? null,
+  threadsafe ? false,
+  ros3Support ? false,
+  curl,
+  aws-c-s3,
+  aws-c-auth,
+  aws-c-common,
+  aws-c-cal,
+  aws-c-io,
+  aws-c-http,
+  aws-c-compression,
+  aws-checksums,
+  s2n-tls,
+  python3,
+}:
+
+let
+  inherit (lib) optional optionals;
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  version = "1.14.6";
+  pname =
+    "hdf5"
+    + lib.optionalString cppSupport "-cpp"
+    + lib.optionalString fortranSupport "-fortran"
+    + lib.optionalString mpiSupport "-mpi"
+    + lib.optionalString threadsafe "-threadsafe";
+
+  src = fetchFromGitHub {
+    owner = "HDFGroup";
+    repo = "hdf5";
+    tag = "hdf5_${finalAttrs.version}";
+    hash = "sha256-mJTax+VWAL3Amkq3Ij8fxazY2nfpMOTxYMUQlTvY/rg=";
+  };
+
+  patches = [
+    (fetchpatch {
+      name = "reproducible-build.patch";
+      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/hdf5/-/raw/721d33408db902ff738db18f1e977611d49b4ba8/hdf5-make-reproducible.patch";
+      hash = "sha256-Z31dCsLjYpqjoGXooOXI81EPjPwyTK8890xCENTh8aM=";
+    })
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  passthru = {
+    inherit
+      cppSupport
+      fortranSupport
+      zlibSupport
+      zlib
+      szipSupport
+      libaec
+      mpiSupport
+      mpi
+      ;
+    fortran = gfortran;
+  };
+
+  outputs = [
+    "out"
+    "dev"
+    "bin"
+  ];
+
+  nativeBuildInputs = [
+    removeReferencesTo
+    cmake
+  ]
+  ++ optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames
+  ++ optional fortranSupport gfortran;
+
+  buildInputs =
+    optional fortranSupport gfortran
+    ++ optional szipSupport libaec
+    ++ optional javaSupport jdk
+    ++ optionals ros3Support [
+      curl
+      aws-c-s3
+      aws-c-auth
+      aws-c-common
+      aws-c-cal
+      aws-c-io
+      aws-c-http
+      aws-c-compression
+      aws-checksums
+      s2n-tls
+    ];
+
+  propagatedBuildInputs = optional zlibSupport zlib ++ optional mpiSupport mpi;
+
+  cmakeFlags = [
+    "-DHDF5_INSTALL_CMAKE_DIR=${placeholder "dev"}/lib/cmake"
+    (lib.cmakeBool "BUILD_STATIC_LIBS" enableStatic)
+    (lib.cmakeBool "BUILD_SHARED_LIBS" enableShared)
+    (lib.cmakeBool "HDF5_BUILD_CPP_LIB" cppSupport)
+    (lib.cmakeBool "HDF5_BUILD_FORTRAN" fortranSupport)
+    (lib.cmakeBool "HDF5_ENABLE_SZIP_SUPPORT" szipSupport)
+    (lib.cmakeBool "HDF5_ENABLE_PARALLEL" mpiSupport)
+    (lib.cmakeBool "HDF5_BUILD_JAVA" javaSupport)
+    (lib.cmakeBool "HDF5_ENABLE_THREADSAFE" threadsafe)
+    (lib.cmakeBool "HDF5_BUILD_HL_LIB" (!threadsafe))
+    (lib.cmakeBool "HDF5_ENABLE_NONSTANDARD_FEATURE_FLOAT16" true)
+    (lib.cmakeBool "HDF5_ENABLE_ROS3_VFD" ros3Support)
+  ]
+  ++ lib.optional (apiVersion != null) (lib.cmakeFeature "HDF5_DEFAULT_API_VERSION" apiVersion);
+
+  postInstall = ''
+    find "$out" -type f -exec remove-references-to -t ${stdenv.cc} '{}' +
+    moveToOutput 'bin/' "''${!outputBin}"
+    moveToOutput 'bin/h5cc' "''${!outputDev}"
+    moveToOutput 'bin/h5c++' "''${!outputDev}"
+    moveToOutput 'bin/h5fc' "''${!outputDev}"
+    moveToOutput 'bin/h5pcc' "''${!outputDev}"
+    moveToOutput 'bin/h5hlcc' "''${!outputDev}"
+    moveToOutput 'bin/h5hlc++' "''${!outputDev}"
+  ''
+  # The shared build creates binaries with -shared suffixes,
+  # so we remove these suffixes.
+  + lib.optionalString enableShared ''
+    pushd ''${!outputBin}/bin
+    for file in *-shared; do
+      mv "$file" "''${file%%-shared}"
+    done
+    popd
+  ''
+  + lib.optionalString fortranSupport ''
+    mv $out/mod/shared $dev/include
+    rm -r $out/mod
+
+    find "$out" -type f -exec remove-references-to -t ${gfortran} '{}' +
+  '';
+
+  enableParallelBuilding = true;
+
+  passthru.tests = {
+    inherit (python3.pkgs) h5py;
+  };
+
+  meta = {
+    description = "Data model, library, and file format for storing and managing data";
+    longDescription = ''
+      HDF5 supports an unlimited variety of datatypes, and is designed for flexible and efficient
+      I/O and for high volume and complex data. HDF5 is portable and is extensible, allowing
+      applications to evolve in their use of HDF5. The HDF5 Technology suite includes tools and
+      applications for managing, manipulating, viewing, and analyzing data in the HDF5 format.
+    '';
+    license = lib.licenses.bsd3; # Lawrence Berkeley National Labs BSD 3-Clause variant
+    maintainers = [ lib.maintainers.markuskowa ];
+    homepage = "https://www.hdfgroup.org/HDF5/";
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/hd/hdf5_2/package.nix b/pkgs/by-name/hd/hdf5_2/package.nix
deleted file mode 100644
index 9d77cb06ec1a..000000000000
--- a/pkgs/by-name/hd/hdf5_2/package.nix
+++ /dev/null
@@ -1,213 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  ninja,
-  gfortran,
-  mpi,
-  mpiCheckPhaseHook,
-  jdk,
-  libaec,
-  zlib,
-  testers,
-  ctestCheckHook,
-  szipSupport ? true,
-  cppSupport ? true,
-  fortranSupport ? false,
-  mpiSupport ? false,
-  javaSupport ? false,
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
-  apiVersion ? null,
-}:
-
-# cpp and mpi options are mutually exclusive
-# "-DALLOW_UNSUPPORTED=ON" could be used to force the build.
-assert !cppSupport || !mpiSupport;
-
-# See https://github.com/HDFGroup/hdf5/blob/develop/CMakeLists.txt
-# for valid versions
-assert lib.elem apiVersion [
-  "v16"
-  "v18"
-  "v110"
-  "v112"
-  "v114"
-  "v200"
-  null
-];
-let
-  enableShared = !stdenv.hostPlatform.isStatic;
-  enableStatic = stdenv.hostPlatform.isStatic;
-in
-stdenv.mkDerivation (finalAttrs: {
-  version = "2.2.0-unstable-2026-11-04";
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
-    rev = "3447b0b751c346c14098a2d72d2f2aec38c8b8a0";
-    hash = "sha256-JwEfwMn4CmLPI/4T41U4h4FaFMegYOcZwb2MU4klCQ8=";
-  };
-
-  __structuredAttrs = true;
-  strictDeps = true;
-
-  patches = [
-    ./reproducible-build.patch
-  ];
-
-  # https://github.com/HDFGroup/hdf5/issues/6791
-  postPatch = ''
-    substituteInPlace src/CMakeLists.txt fortran/src/CMakeLists.txt c++/src/CMakeLists.txt hl/c++/src/CMakeLists.txt hl/fortran/src/CMakeLists.txt hl/src/CMakeLists.txt \
-      --replace-fail '\''${exec_prefix}/''${HDF5_INSTALL_LIB_DIR}' '"''${HDF5_INSTALL_LIB_DIR}"' \
-      --replace-fail '\''${prefix}/''${HDF5_INSTALL_INCLUDE_DIR}' '"''${HDF5_INSTALL_INCLUDE_DIR}"'
-
-    # HDF5_INSTALL_INCLUDE_DIR is absolute (CMAKE_INSTALL_INCLUDEDIR), so prefixing
-    # it with $<INSTALL_PREFIX> yields ''${_IMPORT_PREFIX}//nix/store/... in the
-    # exported targets. INSTALL_INTERFACE handles relative paths on its own.
-    for f in $(grep -rlF --include=CMakeLists.txt '$<INSTALL_PREFIX>/''${HDF5_INSTALL_INCLUDE_DIR}' .); do
-      substituteInPlace "$f" \
-        --replace-fail '$<INSTALL_PREFIX>/''${HDF5_INSTALL_INCLUDE_DIR}' "\''${HDF5_INSTALL_INCLUDE_DIR}"
-    done
-
-    # The hardcoded relative "include" is resolved against $out, which has no headers.
-    for f in $(grep -rlF --include=CMakeLists.txt 'INCLUDES DESTINATION include' .); do
-      substituteInPlace "$f" \
-        --replace-fail 'INCLUDES DESTINATION include' "INCLUDES DESTINATION \''${HDF5_INSTALL_INCLUDE_DIR}"
-    done
-
-    # The install prefix variables are a mess and break with abolsute paths,
-    # as well as don't seem to know what is what.
-    #
-    # I'm not confident this is comepletly correct yet, but needs something to
-    # use it.
-    substituteInPlace config/install/hdf5-config.cmake.in \
-      --replace-fail '"@PACKAGE_CURRENT_BUILD_DIR@/bin"' '"${placeholder "bin"}"' \
-      --replace-fail "@PACKAGE_SHARE_INSTALL_DIR@" "${placeholder "dev"}/lib/cmake/hdf5"
-  '';
-
-  passthru = {
-    tests = {
-      cmake = testers.hasCmakeConfigModules {
-        package = finalAttrs.finalPackage.dev;
-        moduleNames = [
-          "hdf5"
-        ];
-      };
-    };
-    inherit
-      szipSupport
-      cppSupport
-      fortranSupport
-      mpiSupport
-      mpi
-      ;
-  };
-
-  outputs = [
-    "out"
-    "dev"
-    "bin"
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    ninja
-    ctestCheckHook
-  ]
-  ++ lib.optional fortranSupport gfortran
-  # FindMPI locates MPI through the mpicc compiler wrapper
-  ++ lib.optionals mpiSupport [
-    mpi
-    mpiCheckPhaseHook
-  ];
-
-  buildInputs =
-    lib.optional javaSupport jdk
-    ++ lib.optionals ros3Support [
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
-  # Need to propagate cmake deps
-  propagatedBuildInputs = [
-    zlib
-  ]
-  ++ lib.optional szipSupport libaec
-  ++ lib.optional mpiSupport mpi;
-
-  cmakeFlags = [
-    # https://github.com/HDFGroup/hdf5/blob/fe7f2724301634e7d66cd2f938d4660332c4a803/config/cmake/MemcheckCacheinit.cmake#L16
-    # https://github.com/HDFGroup/hdf5/blob/fe7f2724301634e7d66cd2f938d4660332c4a803/CMakeBuildOptions.cmake#L3
-    (lib.cmakeBool "HDF5_USE_GNU_DIRS" true)
-    (lib.cmakeBool "BUILD_STATIC_LIBS" enableStatic)
-    (lib.cmakeBool "BUILD_STATIC_EXECS" enableStatic)
-    (lib.cmakeBool "HDF5_ONLY_SHARED_LIBS" enableShared)
-    (lib.cmakeBool "BUILD_SHARED_LIBS" enableShared)
-    (lib.cmakeBool "HDF5_ENABLE_SZIP_SUPPORT" szipSupport)
-    (lib.cmakeBool "HDF5_ENABLE_ZLIB_SUPPORT" true)
-    (lib.cmakeBool "HDF5_BUILD_WITH_INSTALL_NAME" stdenv.hostPlatform.isDarwin)
-    (lib.cmakeBool "HDF5_BUILD_CPP_LIB" cppSupport)
-    (lib.cmakeBool "HDF5_BUILD_FORTRAN" fortranSupport)
-    (lib.cmakeBool "HDF5_ENABLE_PARALLEL" mpiSupport)
-    (lib.cmakeBool "HDF5_BUILD_JAVA" javaSupport)
-    (lib.cmakeBool "HDF5_ENABLE_THREADSAFE" threadsafe)
-    (lib.cmakeBool "HDF5_BUILD_HL_LIB" (!threadsafe)) # high-level API and threadsafe is unsupported
-    (lib.cmakeBool "HDF5_ENABLE_ROS3_VFD" ros3Support)
-
-    # broken in nixpkgs since around 1.14.3 -> 1.14.4.3
-    # https://github.com/HDFGroup/hdf5/issues/4208#issuecomment-2098698567
-    (lib.cmakeBool "HDF5_ENABLE_NONSTANDARD_FEATURE_FLOAT16" (
-      with stdenv.hostPlatform; !(isDarwin && isx86_64)
-    ))
-  ]
-  ++ lib.optional (apiVersion != null) (lib.cmakeFeature "HDF5_DEFAULT_API_VERSION" apiVersion)
-  ++ lib.optional mpiSupport (lib.cmakeFeature "MPIEXEC_MAX_NUMPROCS" "2");
-
-  doCheck = true;
-
-  meta = {
-    description = "Data model, library, and file format for storing and managing data";
-    longDescription = ''
-      HDF5 supports an unlimited variety of datatypes, and is designed for flexible and efficient
-      I/O and for high volume and complex data. HDF5 is portable and is extensible, allowing
-      applications to evolve in their use of HDF5. The HDF5 Technology suite includes tools and
-      applications for managing, manipulating, viewing, and analyzing data in the HDF5 format.
-    '';
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [
-      markuskowa
-      doronbehar
-    ];
-    homepage = "https://www.hdfgroup.org/HDF5/";
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/by-name/hd/hdf5_2/reproducible-build.patch b/pkgs/by-name/hd/hdf5_2/reproducible-build.patch
deleted file mode 100644
index a36dad7d602e..000000000000
--- a/pkgs/by-name/hd/hdf5_2/reproducible-build.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-diff --git a/src/H5build_settings.cmake.c.in b/src/H5build_settings.cmake.c.in
-index abd9737cb6..c46bc65a10 100644
---- a/src/H5build_settings.cmake.c.in
-+++ b/src/H5build_settings.cmake.c.in
-@@ -23,7 +23,7 @@ const char H5build_settings[]=
-     "                   HDF5 Version: @HDF5_PACKAGE_VERSION_STRING@\n"
-     "                  Configured on: @CONFIG_DATE@\n"
-     "                  Configured by: @CMAKE_GENERATOR@\n"
--    "                    Host system: @CMAKE_HOST_SYSTEM@\n"
-+    "                    Host system: \n"
-     "              Uname information: @CMAKE_SYSTEM_NAME@\n"
-     "                       Byte sex: @BYTESEX@\n"
-     "             Installation point: @CMAKE_INSTALL_PREFIX@\n"
-diff --git a/src/libhdf5.settings.in b/src/libhdf5.settings.in
-index e112119328..1bcc3a9c8e 100644
---- a/src/libhdf5.settings.in
-+++ b/src/libhdf5.settings.in
-@@ -6,7 +6,7 @@ General Information:
-                    HDF5 Version: @HDF5_PACKAGE_VERSION_STRING@
-                   Configured on: @CONFIG_DATE@
-                   Configured by: @CMAKE_GENERATOR@
--                    Host system: @CMAKE_HOST_SYSTEM@
-+                    Host system:
-               Uname information: @CMAKE_SYSTEM_NAME@
-                        Byte sex: @BYTESEX@
-              Installation point: @CMAKE_INSTALL_PREFIX@
