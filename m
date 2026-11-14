From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spglib: migrate to by-name
Date: Sat, 14 Nov 2026 16:08:31 +0000
Message-ID: <588252.patch.5c8120c10648@nixpkgs.nixlore.dev>
In-Reply-To: <588252@nixpkgs.nixlore.dev>
References: <588252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588252/commits/5c8120c10648c9ad3f0e716f17babff691a445d2
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spglib/package.nix            | 42 +++++++++++++++++++
 pkgs/development/libraries/spglib/default.nix | 42 -------------------
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 42 insertions(+), 46 deletions(-)
 create mode 100644 pkgs/by-name/sp/spglib/package.nix
 delete mode 100644 pkgs/development/libraries/spglib/default.nix

diff --git a/pkgs/by-name/sp/spglib/package.nix b/pkgs/by-name/sp/spglib/package.nix
new file mode 100644
index 000000000000..973fade80772
--- /dev/null
+++ b/pkgs/by-name/sp/spglib/package.nix
@@ -0,0 +1,42 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  gfortran,
+  gtest,
+  llvmPackages,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "spglib";
+  version = "2.8.0"; # N.B: if you change this, please update: pythonPackages.spglib
+
+  src = fetchFromGitHub {
+    owner = "spglib";
+    repo = "spglib";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-lnD/tUY/fXxgOS/aB8tesTyLcqpOBzjZaMO2Kjznf1M=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    gfortran
+    gtest
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ llvmPackages.openmp ];
+
+  cmakeFlags = [ "-DSPGLIB_WITH_Fortran=On" ];
+
+  doCheck = true;
+
+  meta = {
+    description = "C library for finding and handling crystal symmetries";
+    homepage = "https://spglib.github.io/spglib/";
+    changelog = "https://github.com/spglib/spglib/raw/v${finalAttrs.version}/ChangeLog";
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.markuskowa ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/development/libraries/spglib/default.nix b/pkgs/development/libraries/spglib/default.nix
deleted file mode 100644
index e1b8263eb567..000000000000
--- a/pkgs/development/libraries/spglib/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  cmake,
-  gfortran,
-  gtest,
-  openmp,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "spglib";
-  version = "2.8.0"; # N.B: if you change this, please update: pythonPackages.spglib
-
-  src = fetchFromGitHub {
-    owner = "spglib";
-    repo = "spglib";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-lnD/tUY/fXxgOS/aB8tesTyLcqpOBzjZaMO2Kjznf1M=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    gfortran
-    gtest
-  ];
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ openmp ];
-
-  cmakeFlags = [ "-DSPGLIB_WITH_Fortran=On" ];
-
-  doCheck = true;
-
-  meta = {
-    description = "C library for finding and handling crystal symmetries";
-    homepage = "https://spglib.github.io/spglib/";
-    changelog = "https://github.com/spglib/spglib/raw/v${finalAttrs.version}/ChangeLog";
-    license = lib.licenses.bsd3;
-    maintainers = [ lib.maintainers.markuskowa ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 39785bc15551..059ac4e7c709 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2600,10 +2600,6 @@ with pkgs;
 
   specup = haskellPackages.specup.bin;
 
-  spglib = callPackage ../development/libraries/spglib {
-    inherit (llvmPackages) openmp;
-  };
-
   spice-gtk = callPackage ../by-name/sp/spice-glib/package.nix { withGtk = true; };
 
   # to match naming of other package repositories
