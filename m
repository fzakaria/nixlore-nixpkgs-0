From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] dart.media_kit_libs_linux: use packageRoot
Date: Mon, 01 Sep 2025 03:08:57 +0000
Message-ID: <439054.patch.e2ad6a29ac34@nixpkgs.nixlore.dev>
In-Reply-To: <439054@nixpkgs.nixlore.dev>
References: <439054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439054/commits/e2ad6a29ac34b83cfe549c8ef7f15793fe26c28b
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../media_kit_libs_linux/default.nix          | 30 +++++++++----------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/compilers/dart/package-source-builders/media_kit_libs_linux/default.nix b/pkgs/development/compilers/dart/package-source-builders/media_kit_libs_linux/default.nix
index bae7bc188997..6076dd4868db 100644
--- a/pkgs/development/compilers/dart/package-source-builders/media_kit_libs_linux/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/media_kit_libs_linux/default.nix
@@ -1,16 +1,9 @@
 {
   lib,
   stdenv,
+  mimalloc,
 }:
 
-# Implementation notes
-
-# The patch exploits the fact that the download part is enclosed with "# ---"
-# To use this module you will need to pass the CMake variable MIMALLOC_LIB
-# example: -DMIMALLOC_LIB=${pkgs.mimalloc}/lib/mimalloc.o
-
-# Direct link for the original CMakeLists.txt: https://raw.githubusercontent.com/media-kit/media-kit/main/libs/linux/media_kit_libs_linux/linux/CMakeLists.txt
-
 { version, src, ... }:
 
 stdenv.mkDerivation {
@@ -20,13 +13,20 @@ stdenv.mkDerivation {
 
   dontBuild = true;
 
-  postPatch =
-    lib.optionalString (lib.versionAtLeast version "1.2.1") ''
-      sed -i '/if(MIMALLOC_USE_STATIC_LIBS)/,/unset(MIMALLOC_USE_STATIC_LIBS CACHE)/d' linux/CMakeLists.txt
-    ''
-    + lib.optionalString (lib.versionOlder version "1.2.1") ''
-      awk -i inplace 'BEGIN {opened = 0}; /# --*[^$]*/ { print (opened ? "]===]" : "#[===["); opened = !opened }; {print $0}' linux/CMakeLists.txt
-    '';
+  # Remove mimalloc download
+  # Direct link for the original CMakeLists.txt: https://raw.githubusercontent.com/media-kit/media-kit/main/libs/linux/media_kit_libs_linux/linux/CMakeLists.txt
+  postPatch = ''
+    pushd ${src.passthru.packageRoot}
+  ''
+  + lib.optionalString (lib.versionAtLeast version "1.2.1") ''
+    sed -i '/if(MIMALLOC_USE_STATIC_LIBS)/,/unset(MIMALLOC_USE_STATIC_LIBS CACHE)/c\set(MIMALLOC_LIB "${lib.getLib mimalloc}/lib/mimalloc.o" CACHE INTERNAL "")' linux/CMakeLists.txt
+  ''
+  + lib.optionalString (lib.versionOlder version "1.2.1") ''
+    sed -i '/# --\+/,/# --\+/c\set(MIMALLOC_LIB "${lib.getLib mimalloc}/lib/mimalloc.o")' linux/CMakeLists.txt
+  ''
+  + ''
+    popd
+  '';
 
   installPhase = ''
     runHook preInstall
