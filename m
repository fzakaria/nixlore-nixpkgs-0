From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] libxml2: prepare for use in stdenv bootstrap
Date: Tue, 30 Dec 2025 12:42:22 +0000
Message-ID: <475301.patch.1de510773f57@nixpkgs.nixlore.dev>
In-Reply-To: <475301@nixpkgs.nixlore.dev>
References: <475301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475301/commits/1de510773f5715bc6cc9dd102d0fdee7639765ac
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libxml2/common.nix  | 18 +++++++++++++-----
 pkgs/development/libraries/libxml2/default.nix | 14 +++++++-------
 2 files changed, 20 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/libraries/libxml2/common.nix b/pkgs/development/libraries/libxml2/common.nix
index 6fbae9218df3..30fa423f58a8 100644
--- a/pkgs/development/libraries/libxml2/common.nix
+++ b/pkgs/development/libraries/libxml2/common.nix
@@ -3,7 +3,9 @@
   darwin,
   lib,
   pkg-config,
-  autoreconfHook,
+  autoconf,
+  automake,
+  libtool,
   python3,
   doxygen,
   ncurses,
@@ -55,7 +57,9 @@ stdenv'.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     pkg-config
-    autoreconfHook
+    autoconf
+    automake
+    libtool
   ]
   ++ lib.optionals pythonSupport [
     doxygen
@@ -104,15 +108,19 @@ stdenv'.mkDerivation (finalAttrs: {
 
   doCheck = (stdenv.hostPlatform == stdenv.buildPlatform) && stdenv.hostPlatform.libc != "musl";
   preCheck =
-    lib.optional stdenv.hostPlatform.isDarwin ''
+    lib.optionalString stdenv.hostPlatform.isDarwin ''
       export DYLD_LIBRARY_PATH="$PWD/.libs:$DYLD_LIBRARY_PATH"
     ''
     # cyg prefix doesn't work for python modules
-    ++ lib.optional (stdenv.hostPlatform.isCygwin && pythonSupport) ''
+    + lib.optionalString (stdenv.hostPlatform.isCygwin && pythonSupport) ''
       ln -s cygxml2mod.dll python/.libs/libxml2mod.dll
     '';
 
-  preConfigure = lib.optionalString (lib.versionAtLeast stdenv.hostPlatform.darwinMinVersion "11") ''
+  # Uses `autoreconf -i` instead of autoreconfHook to avoid gettext dependency
+  preConfigure = ''
+    autoreconf -i
+  ''
+  + lib.optionalString (lib.versionAtLeast stdenv.hostPlatform.darwinMinVersion "11") ''
     MACOSX_DEPLOYMENT_TARGET=10.16
   '';
 
diff --git a/pkgs/development/libraries/libxml2/default.nix b/pkgs/development/libraries/libxml2/default.nix
index 96b6611a298e..ff240d646868 100644
--- a/pkgs/development/libraries/libxml2/default.nix
+++ b/pkgs/development/libraries/libxml2/default.nix
@@ -2,6 +2,7 @@
   lib,
   callPackage,
   fetchFromGitLab,
+  fetchurl,
   fetchpatch,
 }:
 
@@ -52,14 +53,13 @@ let
         ];
       };
     };
-    libxml2 = callPackage ./common.nix {
+    libxml2 = callPackage ./common.nix rec {
       version = "2.15.4";
-      src = fetchFromGitLab {
-        domain = "gitlab.gnome.org";
-        owner = "GNOME";
-        repo = "libxml2";
-        tag = "v${packages.libxml2.version}";
-        hash = "sha256-NHk5HIGBRmWwRbX2JMBmMDiIDdee2atZEfhz3QTgcOo=";
+      # can't use fetchFromGitLab in early stdenv bootstrap
+      src = fetchurl {
+        name = "libxml2-${version}-source.tar.gz";
+        url = "https://gitlab.gnome.org/api/v4/projects/GNOME%2Flibxml2/repository/archive.tar.gz?sha=refs/tags/v${packages.libxml2.version}";
+        hash = "sha256-pWnunFnquxl6DVBHBG11fuFMhvstSnNFVbYzy1WErSU=";
       };
       extraMeta = {
         maintainers = with lib.maintainers; [
