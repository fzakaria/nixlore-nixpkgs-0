From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastjet: 3.4.3 -> 3.5.1
Date: Tue, 21 Apr 2026 21:57:32 +0000
Message-ID: <512205.patch.e805e1156918@nixpkgs.nixlore.dev>
In-Reply-To: <512205@nixpkgs.nixlore.dev>
References: <512205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512205/commits/e805e115691867136a72a586e9c900585578eea7
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastjet/package.nix | 32 ++++++++++++++---------------
 pkgs/by-name/ri/rivet/package.nix   |  1 +
 2 files changed, 17 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/fa/fastjet/package.nix b/pkgs/by-name/fa/fastjet/package.nix
index 2f165241ff7a..b045142ae3ee 100644
--- a/pkgs/by-name/fa/fastjet/package.nix
+++ b/pkgs/by-name/fa/fastjet/package.nix
@@ -2,39 +2,39 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch,
+  cmake,
   python ? null,
   withPython ? false,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fastjet";
-  version = "3.4.3";
+  version = "3.5.1";
 
   src = fetchurl {
     url = "https://fastjet.fr/repo/fastjet-${finalAttrs.version}.tar.gz";
-    hash = "sha256-zBdUcb+rhla4xhg6jl6a0F1fdQbkbzISqagjCQW49qM=";
+    hash = "sha256-mkFUFj5yBB3uP93pyyToFGJeF4CRqHNKatU3XlNxtCM=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://gitlab.com/fastjet/fastjet/-/commit/57ff0184c7cf578bbcdee3667aeaa64288cbae1a.diff";
-      hash = "sha256-uz8q7s+YAmbB4oXB+wyaSLo4gWSbEEPdATGDBrxT0vg=";
-    })
+  nativeBuildInputs = [
+    cmake
   ];
+  buildInputs = lib.optional withPython python;
 
   postPatch = ''
-    patchShebangs --build fastjet-config.in
+    # HAS_SHARED is never set in the current fastjet's CMakeLists.txt
+    # Remove for 3.5.2
+    substituteInPlace fastjet-config.in \
+      --replace-fail '@HAS_SHARED@' 'yes'
   '';
 
-  buildInputs = lib.optional withPython python;
-
-  configureFlags = [
-    "--enable-allcxxplugins"
+  cmakeFlags = [
+    (lib.cmakeBool "FASTJET_ENABLE_ALLCXXPLUGINS" true)
+    # These are substituted in .pc files, and can't be absolute paths
+    (lib.cmakeOptionType "STRING" "CMAKE_INSTALL_LIBDIR" "lib")
+    (lib.cmakeOptionType "STRING" "CMAKE_INSTALL_INCLUDEDIR" "include")
   ]
-  ++ lib.optional withPython "--enable-pyext";
-
-  enableParallelBuilding = true;
+  ++ lib.optional withPython (lib.cmakeBool "FASTJET_ENABLE_PYTHON" true);
 
   meta = {
     description = "Software package for jet finding in pp and e+e− collisions";
diff --git a/pkgs/by-name/ri/rivet/package.nix b/pkgs/by-name/ri/rivet/package.nix
index 30228474e46b..e496d6cf68e4 100644
--- a/pkgs/by-name/ri/rivet/package.nix
+++ b/pkgs/by-name/ri/rivet/package.nix
@@ -96,6 +96,7 @@ stdenv.mkDerivation rec {
 
   configureFlags = [
     "--with-fastjet=${fastjet}"
+    "--with-fjcontrib=${fastjet-contrib}"
     "--with-yoda=${yoda}"
     "--with-hepmc3=${hepmc3}"
     "--with-highfive=${highfive}"
