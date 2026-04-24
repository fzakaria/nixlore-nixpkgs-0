From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] hdf5_1_10: migrate to by-name
Date: Fri, 24 Apr 2026 13:58:40 +0000
Message-ID: <513085.patch.5ddefbe74dfe@nixpkgs.nixlore.dev>
In-Reply-To: <513085@nixpkgs.nixlore.dev>
References: <513085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513085/commits/5ddefbe74dfe4214cfdb49f7cc937477eab760b0
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor Composer 2.5
---
 pkgs/by-name/hd/hdf5_1_10/package.nix | 69 +++++++++++++++++++++++++++
 pkgs/tools/misc/hdf5/1.10.nix         | 69 ---------------------------
 pkgs/top-level/all-packages.nix       |  2 -
 3 files changed, 69 insertions(+), 71 deletions(-)
 create mode 100644 pkgs/by-name/hd/hdf5_1_10/package.nix
 delete mode 100644 pkgs/tools/misc/hdf5/1.10.nix

diff --git a/pkgs/by-name/hd/hdf5_1_10/package.nix b/pkgs/by-name/hd/hdf5_1_10/package.nix
new file mode 100644
index 000000000000..7a846c11c075
--- /dev/null
+++ b/pkgs/by-name/hd/hdf5_1_10/package.nix
@@ -0,0 +1,69 @@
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
+stdenv.mkDerivation (finalAttrs: {
+  version = "1.10.11";
+  pname = "hdf5";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    url = "https://support.hdfgroup.org/ftp/HDF5/releases/hdf5-${lib.versions.majorMinor finalAttrs.version}/hdf5-${finalAttrs.version}/src/hdf5-${finalAttrs.version}.tar.bz2";
+    hash = "sha256-Cvx32lxGIXcJR1u++8qRwMtvHqYozNjDYZbPbFpN4wQ=";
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
+})
diff --git a/pkgs/tools/misc/hdf5/1.10.nix b/pkgs/tools/misc/hdf5/1.10.nix
deleted file mode 100644
index 7a846c11c075..000000000000
--- a/pkgs/tools/misc/hdf5/1.10.nix
+++ /dev/null
@@ -1,69 +0,0 @@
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
-stdenv.mkDerivation (finalAttrs: {
-  version = "1.10.11";
-  pname = "hdf5";
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  src = fetchurl {
-    url = "https://support.hdfgroup.org/ftp/HDF5/releases/hdf5-${lib.versions.majorMinor finalAttrs.version}/hdf5-${finalAttrs.version}/src/hdf5-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-Cvx32lxGIXcJR1u++8qRwMtvHqYozNjDYZbPbFpN4wQ=";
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
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 40aca6cdb83e..c2903740007b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2343,8 +2343,6 @@ with pkgs;
 
   hareThirdParty = recurseIntoAttrs (callPackage ./hare-third-party.nix { });
 
-  hdf5_1_10 = callPackage ../tools/misc/hdf5/1.10.nix { };
-
   hdf5-mpi = hdf5.override {
     mpiSupport = true;
     cppSupport = false;
