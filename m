From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/32] eccodes: move to pkgs/by-name
Date: Mon, 12 Jan 2026 16:31:34 +0000
Message-ID: <479415.patch.8b085e094cb2@nixpkgs.nixlore.dev>
In-Reply-To: <479415@nixpkgs.nixlore.dev>
References: <479415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479415/commits/8b085e094cb2d434a2b41bf5f49060d873bf27dc
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds

gccStdenv is the same as stdenv on linux, platforms other than darwin
and linux may get a rebuild, however i don't think they were even
cosidered when doing this stdenv override
---
 pkgs/by-name/ec/eccodes/package.nix           | 82 ++++++++++++++++++
 .../development/libraries/eccodes/default.nix | 83 -------------------
 pkgs/top-level/all-packages.nix               |  5 --
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 83 insertions(+), 89 deletions(-)
 create mode 100644 pkgs/by-name/ec/eccodes/package.nix
 delete mode 100644 pkgs/development/libraries/eccodes/default.nix

diff --git a/pkgs/by-name/ec/eccodes/package.nix b/pkgs/by-name/ec/eccodes/package.nix
new file mode 100644
index 000000000000..5ea1a9d7df36
--- /dev/null
+++ b/pkgs/by-name/ec/eccodes/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  gccStdenv,
+  fetchurl,
+  cmake,
+  netcdf,
+  openjpeg,
+  libaec,
+  libpng,
+  gfortran,
+  perl,
+  ctestCheckHook,
+  enablePython ? false,
+  python3Packages ? null,
+  enablePosixThreads ? false,
+  enableOpenMPThreads ? false,
+}:
+gccStdenv.mkDerivation rec {
+  pname = "eccodes";
+  version = "2.44.0";
+
+  src = fetchurl {
+    url = "https://confluence.ecmwf.int/download/attachments/45757960/eccodes-${version}-Source.tar.gz";
+    hash = "sha256-x1+x+Rt2W2uLR3RjKopvvOyWk02wFftjwq0lYK7dRDs=";
+  };
+
+  postPatch = ''
+    substituteInPlace cmake/FindOpenJPEG.cmake --replace openjpeg-2.1 ${openjpeg.incDir}
+
+    # https://github.com/ecmwf/ecbuild/issues/40
+    substituteInPlace cmake/ecbuild_config.h.in \
+      --replace @CMAKE_INSTALL_PREFIX@/@INSTALL_LIB_DIR@ @eccodes_FULL_INSTALL_LIB_DIR@ \
+      --replace @CMAKE_INSTALL_PREFIX@/@INSTALL_BIN_DIR@ @eccodes_FULL_INSTALL_BIN_DIR@
+    substituteInPlace cmake/pkg-config.pc.in \
+      --replace '$'{prefix}/@INSTALL_LIB_DIR@ @eccodes_FULL_INSTALL_LIB_DIR@ \
+      --replace '$'{prefix}/@INSTALL_INCLUDE_DIR@ @eccodes_FULL_INSTALL_INCLUDE_DIR@ \
+      --replace '$'{prefix}/@INSTALL_BIN_DIR@ @eccodes_FULL_INSTALL_BIN_DIR@
+    substituteInPlace cmake/ecbuild_install_project.cmake \
+      --replace '$'{CMAKE_INSTALL_PREFIX}/'$'{INSTALL_INCLUDE_DIR} '$'{'$'{PROJECT_NAME}_FULL_INSTALL_INCLUDE_DIR}
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    gfortran
+    perl
+  ];
+
+  buildInputs = [
+    netcdf
+    openjpeg
+    libaec
+    libpng
+  ];
+
+  propagatedBuildInputs = lib.optionals enablePython [
+    python3Packages.python
+    python3Packages.numpy
+  ];
+
+  cmakeFlags = [
+    "-DENABLE_PYTHON=${if enablePython then "ON" else "OFF"}"
+    "-DENABLE_PNG=ON"
+    "-DENABLE_ECCODES_THREADS=${if enablePosixThreads then "ON" else "OFF"}"
+    "-DENABLE_ECCODES_OMP_THREADS=${if enableOpenMPThreads then "ON" else "OFF"}"
+  ];
+
+  doCheck = true;
+  nativeCheckInputs = [ ctestCheckHook ];
+  checkFlags = [
+    "-R"
+    # Only do tests that don't require downloading 120MB of testdata
+    "eccodes_t_(definitions|calendar|unit_tests|md5|uerra|grib_2nd_order_numValues|julian)"
+  ];
+
+  meta = {
+    homepage = "https://confluence.ecmwf.int/display/ECC/";
+    license = lib.licenses.asl20;
+    maintainers = [ ];
+    platforms = lib.platforms.unix;
+    description = "ECMWF library for reading and writing GRIB, BUFR and GTS abbreviated header";
+  };
+}
diff --git a/pkgs/development/libraries/eccodes/default.nix b/pkgs/development/libraries/eccodes/default.nix
deleted file mode 100644
index 84ee929e0d1c..000000000000
--- a/pkgs/development/libraries/eccodes/default.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{
-  fetchurl,
-  lib,
-  stdenv,
-  cmake,
-  netcdf,
-  openjpeg,
-  libaec,
-  libpng,
-  gfortran,
-  perl,
-  ctestCheckHook,
-  enablePython ? false,
-  pythonPackages,
-  enablePosixThreads ? false,
-  enableOpenMPThreads ? false,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "eccodes";
-  version = "2.44.0";
-
-  src = fetchurl {
-    url = "https://confluence.ecmwf.int/download/attachments/45757960/eccodes-${version}-Source.tar.gz";
-    hash = "sha256-x1+x+Rt2W2uLR3RjKopvvOyWk02wFftjwq0lYK7dRDs=";
-  };
-
-  postPatch = ''
-    substituteInPlace cmake/FindOpenJPEG.cmake --replace openjpeg-2.1 ${openjpeg.incDir}
-
-    # https://github.com/ecmwf/ecbuild/issues/40
-    substituteInPlace cmake/ecbuild_config.h.in \
-      --replace @CMAKE_INSTALL_PREFIX@/@INSTALL_LIB_DIR@ @eccodes_FULL_INSTALL_LIB_DIR@ \
-      --replace @CMAKE_INSTALL_PREFIX@/@INSTALL_BIN_DIR@ @eccodes_FULL_INSTALL_BIN_DIR@
-    substituteInPlace cmake/pkg-config.pc.in \
-      --replace '$'{prefix}/@INSTALL_LIB_DIR@ @eccodes_FULL_INSTALL_LIB_DIR@ \
-      --replace '$'{prefix}/@INSTALL_INCLUDE_DIR@ @eccodes_FULL_INSTALL_INCLUDE_DIR@ \
-      --replace '$'{prefix}/@INSTALL_BIN_DIR@ @eccodes_FULL_INSTALL_BIN_DIR@
-    substituteInPlace cmake/ecbuild_install_project.cmake \
-      --replace '$'{CMAKE_INSTALL_PREFIX}/'$'{INSTALL_INCLUDE_DIR} '$'{'$'{PROJECT_NAME}_FULL_INSTALL_INCLUDE_DIR}
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    gfortran
-    perl
-  ];
-
-  buildInputs = [
-    netcdf
-    openjpeg
-    libaec
-    libpng
-  ];
-
-  propagatedBuildInputs = lib.optionals enablePython [
-    pythonPackages.python
-    pythonPackages.numpy
-  ];
-
-  cmakeFlags = [
-    "-DENABLE_PYTHON=${if enablePython then "ON" else "OFF"}"
-    "-DENABLE_PNG=ON"
-    "-DENABLE_ECCODES_THREADS=${if enablePosixThreads then "ON" else "OFF"}"
-    "-DENABLE_ECCODES_OMP_THREADS=${if enableOpenMPThreads then "ON" else "OFF"}"
-  ];
-
-  doCheck = true;
-  nativeCheckInputs = [ ctestCheckHook ];
-  checkFlags = [
-    "-R"
-    # Only do tests that don't require downloading 120MB of testdata
-    "eccodes_t_(definitions|calendar|unit_tests|md5|uerra|grib_2nd_order_numValues|julian)"
-  ];
-
-  meta = {
-    homepage = "https://confluence.ecmwf.int/display/ECC/";
-    license = lib.licenses.asl20;
-    maintainers = [ ];
-    platforms = lib.platforms.unix;
-    description = "ECMWF library for reading and writing GRIB, BUFR and GTS abbreviated header";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bf52a865aea1..14c67ff594c0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6695,11 +6695,6 @@ with pkgs;
       ;
   };
 
-  eccodes = callPackage ../development/libraries/eccodes {
-    pythonPackages = python3Packages;
-    stdenv = if stdenv.hostPlatform.isDarwin then gccStdenv else stdenv;
-  };
-
   vapoursynth-editor = libsForQt5.callPackage ../by-name/va/vapoursynth/editor.nix { };
 
   enchant2 = callPackage ../development/libraries/enchant/2.x.nix { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1cb29e0e88c8..a32ba6995988 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4769,7 +4769,7 @@ self: super: with self; {
   eccodes = toPythonModule (
     pkgs.eccodes.override {
       enablePython = true;
-      pythonPackages = self;
+      python3Packages = self;
     }
   );
 
