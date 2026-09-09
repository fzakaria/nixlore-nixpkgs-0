From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] art-standalone: fix aarch64 cross-compilation
Date: Wed, 09 Sep 2026 12:33:05 +0000
Message-ID: <561591.patch.2f088fe27910@nixpkgs.nixlore.dev>
In-Reply-To: <561591@nixpkgs.nixlore.dev>
References: <561591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561591/commits/2f088fe2791065b1d2eec359c19844dea013ba9b
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/art-standalone/package.nix | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/art-standalone/package.nix b/pkgs/by-name/ar/art-standalone/package.nix
index 680100476ce0..467362e860d5 100644
--- a/pkgs/by-name/ar/art-standalone/package.nix
+++ b/pkgs/by-name/ar/art-standalone/package.nix
@@ -19,6 +19,7 @@
   libpng,
   makeWrapper,
   binutils,
+  vixl,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "art-standalone";
@@ -47,6 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   strictDeps = true;
+  __structuredAttrs = true;
 
   nativeBuildInputs = [
     jdk17
@@ -67,12 +69,20 @@ stdenv.mkDerivation (finalAttrs: {
     openssl
     xz
     zlib
-  ];
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isAarch64 [ vixl ];
 
   makeFlags = [
     "____LIBDIR=lib"
     "____PREFIX=${placeholder "out"}"
     "____INSTALL_ETC=${placeholder "out"}/etc"
+    "ARCH=${stdenv.hostPlatform.uname.processor}"
+    "HOST_CC=${stdenv.cc.targetPrefix}cc"
+    "HOST_CXX=${stdenv.cc.targetPrefix}c++"
+    "HOST_AR=${stdenv.cc.targetPrefix}ar"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isAarch64 [
+    "C_INCLUDE_PATH=${vixl}/include"
   ];
 
   postFixup = ''
@@ -86,7 +96,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://gitlab.com/android_translation_layer/art_standalone";
     # No license specified yet
     license = lib.licenses.unfree;
-    platforms = [ "x86_64-linux" ];
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
     maintainers = with lib.maintainers; [ onny ];
   };
 })
