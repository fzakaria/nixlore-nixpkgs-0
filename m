From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] hdf5_2: make default version
Date: Sat, 07 Nov 2026 00:43:48 +0000
Message-ID: <584219.patch.61f1712ae5df@nixpkgs.nixlore.dev>
In-Reply-To: <584219@nixpkgs.nixlore.dev>
References: <584219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584219/commits/61f1712ae5dfbffff15cbfe16aaaa7e279878702
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

keep hdf5-1.14 as hdf5_1_14
---
 pkgs/by-name/hd/hdf5/package.nix              | 186 ++++++++++++++++++
 pkgs/by-name/hd/hdf5/reproducible-build.patch |  26 +++
 pkgs/by-name/hd/hdf5_1_14/package.nix         | 147 ++++++++++++++
 pkgs/by-name/hd/hdf5_2/package.nix            | 186 ------------------
 .../hd/hdf5_2/reproducible-build.patch        |  26 ---
 pkgs/tools/misc/hdf5/default.nix              | 147 --------------
 pkgs/top-level/all-packages.nix               |   5 -
 7 files changed, 359 insertions(+), 364 deletions(-)
 create mode 100644 pkgs/by-name/hd/hdf5/package.nix
 create mode 100644 pkgs/by-name/hd/hdf5/reproducible-build.patch
 create mode 100644 pkgs/by-name/hd/hdf5_1_14/package.nix
 delete mode 100644 pkgs/by-name/hd/hdf5_2/package.nix
 delete mode 100644 pkgs/by-name/hd/hdf5_2/reproducible-build.patch
 delete mode 100644 pkgs/tools/misc/hdf5/default.nix

diff --git a/pkgs/by-name/hd/hdf5/package.nix b/pkgs/by-name/hd/hdf5/package.nix
new file mode 100644
index 000000000000..206bb4e6887e
--- /dev/null
+++ b/pkgs/by-name/hd/hdf5/package.nix
@@ -0,0 +1,186 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  ninja,
+  gfortran,
+  mpi,
+  mpiCheckPhaseHook,
+  jdk,
+  libaec,
+  zlib,
+  testers,
+  ctestCheckHook,
+  cppSupport ? true,
+  fortranSupport ? false,
+  mpiSupport ? false,
+  javaSupport ? false,
+  threadsafe ? false,
+  apiVersion ? null,
+}:
+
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
+let
+  enableShared = !stdenv.hostPlatform.isStatic;
+  enableStatic = stdenv.hostPlatform.isStatic;
+in
+stdenv.mkDerivation (finalAttrs: {
+  version = "2.2.0-unstable-2026-11-04";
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
+    rev = "3447b0b751c346c14098a2d72d2f2aec38c8b8a0";
+    hash = "sha256-JwEfwMn4CmLPI/4T41U4h4FaFMegYOcZwb2MU4klCQ8=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  patches = [
+    ./reproducible-build.patch
+  ];
+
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
+
+  passthru = {
+    tests = {
+      cmake = testers.hasCmakeConfigModules {
+        package = finalAttrs.finalPackage.dev;
+        moduleNames = [
+          "hdf5"
+        ];
+      };
+    };
+    inherit
+      cppSupport
+      fortranSupport
+      mpiSupport
+      mpi
+      ;
+  };
+
+  outputs = [
+    "out"
+    "dev"
+    "bin"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    ninja
+    ctestCheckHook
+  ]
+  ++ lib.optional fortranSupport gfortran
+  # FindMPI locates MPI through the mpicc compiler wrapper
+  ++ lib.optionals mpiSupport [
+    mpi
+    mpiCheckPhaseHook
+  ];
+
+  buildInputs = lib.optional javaSupport jdk;
+
+  # Need to propagate cmake deps
+  propagatedBuildInputs = [
+    zlib
+    libaec
+  ]
+  ++ lib.optional mpiSupport mpi;
+
+  cmakeFlags = [
+    # https://github.com/HDFGroup/hdf5/blob/fe7f2724301634e7d66cd2f938d4660332c4a803/config/cmake/MemcheckCacheinit.cmake#L16
+    # https://github.com/HDFGroup/hdf5/blob/fe7f2724301634e7d66cd2f938d4660332c4a803/CMakeBuildOptions.cmake#L3
+    (lib.cmakeBool "HDF5_USE_GNU_DIRS" true)
+    (lib.cmakeBool "BUILD_STATIC_LIBS" enableStatic)
+    (lib.cmakeBool "BUILD_STATIC_EXECS" enableStatic)
+    (lib.cmakeBool "HDF5_ONLY_SHARED_LIBS" enableShared)
+    (lib.cmakeBool "BUILD_SHARED_LIBS" enableShared)
+    (lib.cmakeBool "HDF5_ENABLE_SZIP_SUPPORT" true)
+    (lib.cmakeBool "HDF5_ENABLE_ZLIB_SUPPORT" true)
+    (lib.cmakeBool "HDF5_BUILD_WITH_INSTALL_NAME" stdenv.hostPlatform.isDarwin)
+    (lib.cmakeBool "HDF5_BUILD_CPP_LIB" cppSupport)
+    (lib.cmakeBool "HDF5_BUILD_FORTRAN" fortranSupport)
+    (lib.cmakeBool "HDF5_ENABLE_PARALLEL" mpiSupport)
+    (lib.cmakeBool "HDF5_BUILD_JAVA" javaSupport)
+    (lib.cmakeBool "HDF5_ENABLE_THREADSAFE" threadsafe)
+    (lib.cmakeBool "HDF5_BUILD_HL_LIB" (!threadsafe)) # high-level API and threadsafe is unsupported
+
+    # broken in nixpkgs since around 1.14.3 -> 1.14.4.3
+    # https://github.com/HDFGroup/hdf5/issues/4208#issuecomment-2098698567
+    (lib.cmakeBool "HDF5_ENABLE_NONSTANDARD_FEATURE_FLOAT16" (
+      with stdenv.hostPlatform; !(isDarwin && isx86_64)
+    ))
+  ]
+  ++ lib.optional (apiVersion != null) (lib.cmakeFeature "HDF5_DEFAULT_API_VERSION" apiVersion)
+  ++ lib.optional mpiSupport (lib.cmakeFeature "MPIEXEC_MAX_NUMPROCS" "2");
+
+  doCheck = true;
+
+  meta = {
+    description = "Data model, library, and file format for storing and managing data";
+    longDescription = ''
+      HDF5 supports an unlimited variety of datatypes, and is designed for flexible and efficient
+      I/O and for high volume and complex data. HDF5 is portable and is extensible, allowing
+      applications to evolve in their use of HDF5. The HDF5 Technology suite includes tools and
+      applications for managing, manipulating, viewing, and analyzing data in the HDF5 format.
+    '';
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      markuskowa
+      doronbehar
+    ];
+    homepage = "https://www.hdfgroup.org/HDF5/";
+    platforms = lib.platforms.unix;
+  };
+})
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
index 000000000000..d06bb9a33126
--- /dev/null
+++ b/pkgs/by-name/hd/hdf5_1_14/package.nix
@@ -0,0 +1,147 @@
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
+  fortran,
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
+  python3,
+}:
+
+let
+  inherit (lib) optional optionals;
+in
+
+stdenv.mkDerivation rec {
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
+    rev = "hdf5_${version}";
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
+  passthru = {
+    inherit
+      cppSupport
+      fortranSupport
+      fortran
+      zlibSupport
+      zlib
+      szipSupport
+      libaec
+      mpiSupport
+      mpi
+      ;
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
+  ++ optional fortranSupport fortran;
+
+  buildInputs =
+    optional fortranSupport fortran ++ optional szipSupport libaec ++ optional javaSupport jdk;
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
+    find "$out" -type f -exec remove-references-to -t ${fortran} '{}' +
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
+}
diff --git a/pkgs/by-name/hd/hdf5_2/package.nix b/pkgs/by-name/hd/hdf5_2/package.nix
deleted file mode 100644
index 206bb4e6887e..000000000000
--- a/pkgs/by-name/hd/hdf5_2/package.nix
+++ /dev/null
@@ -1,186 +0,0 @@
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
-  cppSupport ? true,
-  fortranSupport ? false,
-  mpiSupport ? false,
-  javaSupport ? false,
-  threadsafe ? false,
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
-  buildInputs = lib.optional javaSupport jdk;
-
-  # Need to propagate cmake deps
-  propagatedBuildInputs = [
-    zlib
-    libaec
-  ]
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
-    (lib.cmakeBool "HDF5_ENABLE_SZIP_SUPPORT" true)
-    (lib.cmakeBool "HDF5_ENABLE_ZLIB_SUPPORT" true)
-    (lib.cmakeBool "HDF5_BUILD_WITH_INSTALL_NAME" stdenv.hostPlatform.isDarwin)
-    (lib.cmakeBool "HDF5_BUILD_CPP_LIB" cppSupport)
-    (lib.cmakeBool "HDF5_BUILD_FORTRAN" fortranSupport)
-    (lib.cmakeBool "HDF5_ENABLE_PARALLEL" mpiSupport)
-    (lib.cmakeBool "HDF5_BUILD_JAVA" javaSupport)
-    (lib.cmakeBool "HDF5_ENABLE_THREADSAFE" threadsafe)
-    (lib.cmakeBool "HDF5_BUILD_HL_LIB" (!threadsafe)) # high-level API and threadsafe is unsupported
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
diff --git a/pkgs/tools/misc/hdf5/default.nix b/pkgs/tools/misc/hdf5/default.nix
deleted file mode 100644
index d06bb9a33126..000000000000
--- a/pkgs/tools/misc/hdf5/default.nix
+++ /dev/null
@@ -1,147 +0,0 @@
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
-  fortran,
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
-  python3,
-}:
-
-let
-  inherit (lib) optional optionals;
-in
-
-stdenv.mkDerivation rec {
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
-    rev = "hdf5_${version}";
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
-  passthru = {
-    inherit
-      cppSupport
-      fortranSupport
-      fortran
-      zlibSupport
-      zlib
-      szipSupport
-      libaec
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
-    removeReferencesTo
-    cmake
-  ]
-  ++ optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames
-  ++ optional fortranSupport fortran;
-
-  buildInputs =
-    optional fortranSupport fortran ++ optional szipSupport libaec ++ optional javaSupport jdk;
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
-    find "$out" -type f -exec remove-references-to -t ${fortran} '{}' +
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
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c2990c87a198..9d41dc3cb01b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2056,11 +2056,6 @@ with pkgs;
 
   hareThirdParty = recurseIntoAttrs (callPackage ./hare-third-party.nix { });
 
-  hdf5 = callPackage ../tools/misc/hdf5 {
-    fortranSupport = false;
-    fortran = gfortran;
-  };
-
   hdf5-mpi = hdf5.override {
     mpiSupport = true;
     cppSupport = false;
