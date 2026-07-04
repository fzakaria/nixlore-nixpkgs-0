From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orca-slicer: build with clang
Date: Sat, 04 Jul 2026 08:08:37 +0000
Message-ID: <538320.patch.5027ff7314bc@nixpkgs.nixlore.dev>
In-Reply-To: <538320@nixpkgs.nixlore.dev>
References: <538320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538320/commits/5027ff7314bc6183d39f4c5fe8923e38c72b2f0d
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orca-slicer/package.nix | 53 +++++++++++--------------
 1 file changed, 24 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix
index 4d2945638e07..d791e5de6b14 100644
--- a/pkgs/by-name/or/orca-slicer/package.nix
+++ b/pkgs/by-name/or/orca-slicer/package.nix
@@ -1,5 +1,5 @@
 {
-  stdenv,
+  clangStdenv,
   lib,
   binutils,
   fetchFromGitHub,
@@ -39,7 +39,7 @@
   wxwidgets_3_3,
   libx11,
   libnoise,
-  withSystemd ? stdenv.hostPlatform.isLinux,
+  withSystemd ? clangStdenv.hostPlatform.isLinux,
   withNvidiaGLWorkaround ? false,
 }:
 let
@@ -58,7 +58,10 @@ let
         ];
       });
 in
-stdenv.mkDerivation (finalAttrs: {
+# Build with clang even on Linux, because GCC uses absolutely obscene amounts of memory
+# on this particular code base (OOM with 32GB memory and --cores 16 on GCC, succeeds
+# with --cores 32 on clang).
+clangStdenv.mkDerivation (finalAttrs: {
   pname = "orca-slicer";
   version = "2.4.1";
 
@@ -152,32 +155,24 @@ stdenv.mkDerivation (finalAttrs: {
   env = {
     NLOPT = nlopt;
 
-    NIX_CFLAGS_COMPILE = toString (
-      [
-        "-Wno-ignored-attributes"
-        "-I${opencv.out}/include/opencv4"
-        "-Wno-error=incompatible-pointer-types"
-        "-Wno-template-id-cdtor"
-        "-Wno-uninitialized"
-        "-Wno-unused-result"
-        "-Wno-deprecated-declarations"
-        "-Wno-use-after-free"
-        "-Wno-format-overflow"
-        "-Wno-stringop-overflow"
-        "-DBOOST_ALLOW_DEPRECATED_HEADERS"
-        "-DBOOST_MATH_DISABLE_STD_FPCLASSIFY"
-        "-DBOOST_MATH_NO_LONG_DOUBLE_MATH_FUNCTIONS"
-        "-DBOOST_MATH_DISABLE_FLOAT128"
-        "-DBOOST_MATH_NO_QUAD_SUPPORT"
-        "-DBOOST_MATH_MAX_FLOAT128_DIGITS=0"
-        "-DBOOST_CSTDFLOAT_NO_LIBQUADMATH_SUPPORT"
-        "-DBOOST_MATH_DISABLE_FLOAT128_BUILTIN_FPCLASSIFY"
-      ]
-      # Making it compatible with GCC 14+, see https://github.com/SoftFever/OrcaSlicer/pull/7710
-      ++ lib.optionals (stdenv.cc.isGNU && lib.versionAtLeast stdenv.cc.version "14") [
-        "-Wno-error=template-id-cdtor"
-      ]
-    );
+    NIX_CFLAGS_COMPILE = toString [
+      "-Wno-ignored-attributes"
+      "-I${opencv.out}/include/opencv4"
+      "-Wno-error=incompatible-pointer-types"
+      "-Wno-error=format-security"
+      "-Wno-uninitialized"
+      "-Wno-unused-result"
+      "-Wno-deprecated-declarations"
+      "-Wno-format-overflow"
+      "-DBOOST_ALLOW_DEPRECATED_HEADERS"
+      "-DBOOST_MATH_DISABLE_STD_FPCLASSIFY"
+      "-DBOOST_MATH_NO_LONG_DOUBLE_MATH_FUNCTIONS"
+      "-DBOOST_MATH_DISABLE_FLOAT128"
+      "-DBOOST_MATH_NO_QUAD_SUPPORT"
+      "-DBOOST_MATH_MAX_FLOAT128_DIGITS=0"
+      "-DBOOST_CSTDFLOAT_NO_LIBQUADMATH_SUPPORT"
+      "-DBOOST_MATH_DISABLE_FLOAT128_BUILTIN_FPCLASSIFY"
+    ];
 
     NIX_LDFLAGS = toString [
       (lib.optionalString withSystemd "-ludev")
