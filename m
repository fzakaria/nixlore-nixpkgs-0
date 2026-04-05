From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hdf5,hdf5-{cpp,fortran-mpi,fortran,mpi,threadsafe}: migrate to by-name
Date: Sun, 05 Apr 2026 19:25:07 +0000
Message-ID: <507039.patch.d827326ba5ca@nixpkgs.nixlore.dev>
In-Reply-To: <507039@nixpkgs.nixlore.dev>
References: <507039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507039/commits/d827326ba5caecf557109ad873001c2598d068d5
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdf5-cpp/package.nix         |   7 +
 pkgs/by-name/hd/hdf5-fortran-mpi/package.nix |   9 ++
 pkgs/by-name/hd/hdf5-fortran/package.nix     |   7 +
 pkgs/by-name/hd/hdf5-mpi/package.nix         |  12 ++
 pkgs/by-name/hd/hdf5-threadsafe/package.nix  |   8 +
 pkgs/by-name/hd/hdf5/package.nix             | 159 +++++++++++++++++++
 pkgs/by-name/hd/hdf5_1_10/package.nix        |  65 ++++++++
 pkgs/tools/misc/hdf5/1.10.nix                |  65 --------
 pkgs/tools/misc/hdf5/default.nix             | 158 ------------------
 pkgs/top-level/all-packages.nix              |  27 ----
 10 files changed, 267 insertions(+), 250 deletions(-)
 create mode 100755 pkgs/by-name/hd/hdf5-cpp/package.nix
 create mode 100755 pkgs/by-name/hd/hdf5-fortran-mpi/package.nix
 create mode 100755 pkgs/by-name/hd/hdf5-fortran/package.nix
 create mode 100755 pkgs/by-name/hd/hdf5-mpi/package.nix
 create mode 100755 pkgs/by-name/hd/hdf5-threadsafe/package.nix
 create mode 100644 pkgs/by-name/hd/hdf5/package.nix
 create mode 100644 pkgs/by-name/hd/hdf5_1_10/package.nix
 delete mode 100644 pkgs/tools/misc/hdf5/1.10.nix
 delete mode 100644 pkgs/tools/misc/hdf5/default.nix

diff --git a/pkgs/by-name/hd/hdf5-cpp/package.nix b/pkgs/by-name/hd/hdf5-cpp/package.nix
new file mode 100755
index 000000000000..e88d9889837f
--- /dev/null
+++ b/pkgs/by-name/hd/hdf5-cpp/package.nix
@@ -0,0 +1,7 @@
+{
+  hdf5,
+}:
+
+hdf5.override {
+  cppSupport = true;
+}
diff --git a/pkgs/by-name/hd/hdf5-fortran-mpi/package.nix b/pkgs/by-name/hd/hdf5-fortran-mpi/package.nix
new file mode 100755
index 000000000000..848dd8ec9a41
--- /dev/null
+++ b/pkgs/by-name/hd/hdf5-fortran-mpi/package.nix
@@ -0,0 +1,9 @@
+{
+  hdf5,
+}:
+
+hdf5.override {
+  fortranSupport = true;
+  mpiSupport = true;
+  cppSupport = false;
+}
diff --git a/pkgs/by-name/hd/hdf5-fortran/package.nix b/pkgs/by-name/hd/hdf5-fortran/package.nix
new file mode 100755
index 000000000000..0ded88427f64
--- /dev/null
+++ b/pkgs/by-name/hd/hdf5-fortran/package.nix
@@ -0,0 +1,7 @@
+{
+  hdf5,
+}:
+
+hdf5.override {
+  fortranSupport = true;
+}
diff --git a/pkgs/by-name/hd/hdf5-mpi/package.nix b/pkgs/by-name/hd/hdf5-mpi/package.nix
new file mode 100755
index 000000000000..2bfba87d495a
--- /dev/null
+++ b/pkgs/by-name/hd/hdf5-mpi/package.nix
@@ -0,0 +1,12 @@
+# pkgs/by-name/hd/hdf5-mpi/package.nix
+{
+  hdf5,
+  mpi,
+  usev110Api ? false,
+}:
+
+hdf5.override {
+  mpiSupport = true;
+  cppSupport = false;
+  inherit mpi usev110Api;
+}
diff --git a/pkgs/by-name/hd/hdf5-threadsafe/package.nix b/pkgs/by-name/hd/hdf5-threadsafe/package.nix
new file mode 100755
index 000000000000..9096949536d1
--- /dev/null
+++ b/pkgs/by-name/hd/hdf5-threadsafe/package.nix
@@ -0,0 +1,8 @@
+{
+  hdf5,
+}:
+
+hdf5.override {
+  cppSupport = false;
+  threadsafe = true;
+}
diff --git a/pkgs/by-name/hd/hdf5/package.nix b/pkgs/by-name/hd/hdf5/package.nix
new file mode 100644
index 000000000000..2ca27529b057
--- /dev/null
+++ b/pkgs/by-name/hd/hdf5/package.nix
@@ -0,0 +1,159 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  cmake,
+  removeReferencesTo,
+  cppSupport ? false,
+  fortranSupport ? false,
+  gfortran,
+  zlibSupport ? true,
+  zlib,
+  szipSupport ? false,
+  szip,
+  mpiSupport ? false,
+  mpi,
+  enableShared ? !stdenv.hostPlatform.isStatic,
+  enableStatic ? stdenv.hostPlatform.isStatic,
+  javaSupport ? false,
+  jdk,
+  usev110Api ? false,
+  threadsafe ? false,
+  python3,
+}:
+
+# cpp and mpi options are mutually exclusive
+# "-DALLOW_UNSUPPORTED=ON" could be used to force the build.
+assert !cppSupport || !mpiSupport;
+
+let
+  inherit (lib) optional optionals;
+  fortran = gfortran;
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
+      szip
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
+  ++ optional fortranSupport fortran;
+
+  buildInputs =
+    optional fortranSupport fortran ++ optional szipSupport szip ++ optional javaSupport jdk;
+
+  propagatedBuildInputs = optional zlibSupport zlib ++ optional mpiSupport mpi;
+
+  cmakeFlags = [
+    "-DHDF5_INSTALL_CMAKE_DIR=${placeholder "dev"}/lib/cmake"
+    "-DBUILD_STATIC_LIBS=${lib.boolToString enableStatic}"
+  ]
+  ++ lib.optional stdenv.hostPlatform.isDarwin "-DHDF5_BUILD_WITH_INSTALL_NAME=ON"
+  ++ lib.optional cppSupport "-DHDF5_BUILD_CPP_LIB=ON"
+  ++ lib.optional fortranSupport "-DHDF5_BUILD_FORTRAN=ON"
+  ++ lib.optional szipSupport "-DHDF5_ENABLE_SZIP_SUPPORT=ON"
+  ++ lib.optionals mpiSupport [ "-DHDF5_ENABLE_PARALLEL=ON" ]
+  ++ lib.optional enableShared "-DBUILD_SHARED_LIBS=ON"
+  ++ lib.optional javaSupport "-DHDF5_BUILD_JAVA=ON"
+  ++ lib.optional usev110Api "-DDEFAULT_API_VERSION=v110"
+  ++ lib.optionals threadsafe [
+    "-DHDF5_ENABLE_THREADSAFE:BOOL=ON"
+    "-DHDF5_BUILD_HL_LIB=OFF"
+  ]
+  # broken in nixpkgs since around 1.14.3 -> 1.14.4.3
+  # https://github.com/HDFGroup/hdf5/issues/4208#issuecomment-2098698567
+  ++ lib.optional (
+    stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64
+  ) "-DHDF5_ENABLE_NONSTANDARD_FEATURE_FLOAT16=OFF";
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
+  +
+    lib.optionalString enableShared
+      # The shared build creates binaries with -shared suffixes,
+      # so we remove these suffixes.
+      ''
+        pushd ''${!outputBin}/bin
+        for file in *-shared; do
+          mv "$file" "''${file%%-shared}"
+        done
+        popd
+      ''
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
diff --git a/pkgs/by-name/hd/hdf5_1_10/package.nix b/pkgs/by-name/hd/hdf5_1_10/package.nix
new file mode 100644
index 000000000000..7c0392deddc9
--- /dev/null
+++ b/pkgs/by-name/hd/hdf5_1_10/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  removeReferencesTo,
+  cppSupport ? true,
+  zlibSupport ? true,
+  zlib,
+  enableShared ? !stdenv.hostPlatform.isStatic,
+  javaSupport ? false,
+  jdk,
+}:
+
+let
+  inherit (lib) optional;
+in
+
+stdenv.mkDerivation rec {
+  version = "1.10.11";
+  pname = "hdf5";
+  src = fetchurl {
+    url = "https://support.hdfgroup.org/ftp/HDF5/releases/hdf5-${lib.versions.majorMinor version}/${pname}-${version}/src/${pname}-${version}.tar.bz2";
+    sha256 = "sha256-Cvx32lxGIXcJR1u++8qRwMtvHqYozNjDYZbPbFpN4wQ=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  buildInputs = optional javaSupport jdk;
+
+  nativeBuildInputs = [ removeReferencesTo ];
+
+  propagatedBuildInputs = optional zlibSupport zlib;
+
+  configureFlags =
+    optional enableShared "--enable-shared"
+    ++ optional javaSupport "--enable-java"
+    ++ optional cppSupport "--enable-cxx";
+
+  patches = [ ];
+
+  postInstall = ''
+    find "$out" -type f -exec remove-references-to -t ${stdenv.cc} '{}' +
+    moveToOutput 'bin/h5cc' "''${!outputDev}"
+    moveToOutput 'bin/h5c++' "''${!outputDev}"
+    moveToOutput 'bin/h5fc' "''${!outputDev}"
+    moveToOutput 'bin/h5pcc' "''${!outputDev}"
+  '';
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
+    maintainers = with lib.maintainers; [ stephen-huan ];
+    homepage = "https://www.hdfgroup.org/HDF5/";
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/tools/misc/hdf5/1.10.nix b/pkgs/tools/misc/hdf5/1.10.nix
deleted file mode 100644
index 7c0392deddc9..000000000000
--- a/pkgs/tools/misc/hdf5/1.10.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  removeReferencesTo,
-  cppSupport ? true,
-  zlibSupport ? true,
-  zlib,
-  enableShared ? !stdenv.hostPlatform.isStatic,
-  javaSupport ? false,
-  jdk,
-}:
-
-let
-  inherit (lib) optional;
-in
-
-stdenv.mkDerivation rec {
-  version = "1.10.11";
-  pname = "hdf5";
-  src = fetchurl {
-    url = "https://support.hdfgroup.org/ftp/HDF5/releases/hdf5-${lib.versions.majorMinor version}/${pname}-${version}/src/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-Cvx32lxGIXcJR1u++8qRwMtvHqYozNjDYZbPbFpN4wQ=";
-  };
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  buildInputs = optional javaSupport jdk;
-
-  nativeBuildInputs = [ removeReferencesTo ];
-
-  propagatedBuildInputs = optional zlibSupport zlib;
-
-  configureFlags =
-    optional enableShared "--enable-shared"
-    ++ optional javaSupport "--enable-java"
-    ++ optional cppSupport "--enable-cxx";
-
-  patches = [ ];
-
-  postInstall = ''
-    find "$out" -type f -exec remove-references-to -t ${stdenv.cc} '{}' +
-    moveToOutput 'bin/h5cc' "''${!outputDev}"
-    moveToOutput 'bin/h5c++' "''${!outputDev}"
-    moveToOutput 'bin/h5fc' "''${!outputDev}"
-    moveToOutput 'bin/h5pcc' "''${!outputDev}"
-  '';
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
-    maintainers = with lib.maintainers; [ stephen-huan ];
-    homepage = "https://www.hdfgroup.org/HDF5/";
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/tools/misc/hdf5/default.nix b/pkgs/tools/misc/hdf5/default.nix
deleted file mode 100644
index 0507bab15ca4..000000000000
--- a/pkgs/tools/misc/hdf5/default.nix
+++ /dev/null
@@ -1,158 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  cmake,
-  removeReferencesTo,
-  cppSupport ? true,
-  fortranSupport ? false,
-  fortran,
-  zlibSupport ? true,
-  zlib,
-  szipSupport ? false,
-  szip,
-  mpiSupport ? false,
-  mpi,
-  enableShared ? !stdenv.hostPlatform.isStatic,
-  enableStatic ? stdenv.hostPlatform.isStatic,
-  javaSupport ? false,
-  jdk,
-  usev110Api ? false,
-  threadsafe ? false,
-  python3,
-}:
-
-# cpp and mpi options are mutually exclusive
-# "-DALLOW_UNSUPPORTED=ON" could be used to force the build.
-assert !cppSupport || !mpiSupport;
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
-      szip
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
-  ++ optional fortranSupport fortran;
-
-  buildInputs =
-    optional fortranSupport fortran ++ optional szipSupport szip ++ optional javaSupport jdk;
-
-  propagatedBuildInputs = optional zlibSupport zlib ++ optional mpiSupport mpi;
-
-  cmakeFlags = [
-    "-DHDF5_INSTALL_CMAKE_DIR=${placeholder "dev"}/lib/cmake"
-    "-DBUILD_STATIC_LIBS=${lib.boolToString enableStatic}"
-  ]
-  ++ lib.optional stdenv.hostPlatform.isDarwin "-DHDF5_BUILD_WITH_INSTALL_NAME=ON"
-  ++ lib.optional cppSupport "-DHDF5_BUILD_CPP_LIB=ON"
-  ++ lib.optional fortranSupport "-DHDF5_BUILD_FORTRAN=ON"
-  ++ lib.optional szipSupport "-DHDF5_ENABLE_SZIP_SUPPORT=ON"
-  ++ lib.optionals mpiSupport [ "-DHDF5_ENABLE_PARALLEL=ON" ]
-  ++ lib.optional enableShared "-DBUILD_SHARED_LIBS=ON"
-  ++ lib.optional javaSupport "-DHDF5_BUILD_JAVA=ON"
-  ++ lib.optional usev110Api "-DDEFAULT_API_VERSION=v110"
-  ++ lib.optionals threadsafe [
-    "-DHDF5_ENABLE_THREADSAFE:BOOL=ON"
-    "-DHDF5_BUILD_HL_LIB=OFF"
-  ]
-  # broken in nixpkgs since around 1.14.3 -> 1.14.4.3
-  # https://github.com/HDFGroup/hdf5/issues/4208#issuecomment-2098698567
-  ++ lib.optional (
-    stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64
-  ) "-DHDF5_ENABLE_NONSTANDARD_FEATURE_FLOAT16=OFF";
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
-  +
-    lib.optionalString enableShared
-      # The shared build creates binaries with -shared suffixes,
-      # so we remove these suffixes.
-      ''
-        pushd ''${!outputBin}/bin
-        for file in *-shared; do
-          mv "$file" "''${file%%-shared}"
-        done
-        popd
-      ''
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
index 6fee0170889a..e4863e278b05 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2608,33 +2608,6 @@ with pkgs;
 
   hareThirdParty = recurseIntoAttrs (callPackage ./hare-third-party.nix { });
 
-  hdf5 = callPackage ../tools/misc/hdf5 {
-    fortranSupport = false;
-    fortran = gfortran;
-  };
-
-  hdf5_1_10 = callPackage ../tools/misc/hdf5/1.10.nix { };
-
-  hdf5-mpi = hdf5.override {
-    mpiSupport = true;
-    cppSupport = false;
-  };
-
-  hdf5-cpp = hdf5.override { cppSupport = true; };
-
-  hdf5-fortran = hdf5.override { fortranSupport = true; };
-
-  hdf5-fortran-mpi = hdf5.override {
-    fortranSupport = true;
-    mpiSupport = true;
-    cppSupport = false;
-  };
-
-  hdf5-threadsafe = hdf5.override {
-    cppSupport = false;
-    threadsafe = true;
-  };
-
   highlight = callPackage ../tools/text/highlight {
     lua = lua5;
   };
