From: "Ian Kilgore" <iank@iank.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] liquid-dsp: tidy
Date: Sun, 19 Jul 2026 16:26:27 +0000
Message-ID: <543544.patch.f08b7d8a73c6@nixpkgs.nixlore.dev>
In-Reply-To: <543544@nixpkgs.nixlore.dev>
References: <543544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543544/commits/f08b7d8a73c614396e246d4d20ada1352918ea15
X-GitHub-Login: iank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

attribute ordering, remove unused arg, patch comments
---
 pkgs/by-name/li/liquid-dsp/package.nix | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/li/liquid-dsp/package.nix b/pkgs/by-name/li/liquid-dsp/package.nix
index 55e1192680bc..55e7f60d85df 100644
--- a/pkgs/by-name/li/liquid-dsp/package.nix
+++ b/pkgs/by-name/li/liquid-dsp/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   cmake,
   fetchFromGitHub,
-  autoreconfHook,
   darwin,
   fixDarwinDylibNames,
 }:
@@ -19,10 +18,13 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-IvWtoXuuIvpJfY4cyRUsPHgax2/aytYShSdxEStiPYI=";
   };
 
-  cmakeFlags = [
-    # Prevent native cpu arch from leaking into binaries.
-    (lib.cmakeBool "ENABLE_SIMD" false)
-    (lib.cmakeBool "FIND_SIMD" false)
+  patches = [
+    # Fix CMake absolute include/lib paths issue, see also
+    # - https://github.com/NixOS/nixpkgs/issues/144170
+    # - https://github.com/jgaeddert/liquid-dsp/pull/450
+    ./fix-cmake-pc-paths.patch
+    # liquid.h uses va_list; needs stdarg.h
+    ./include-stdarg.patch
   ];
 
   nativeBuildInputs = [
@@ -33,9 +35,10 @@ stdenv.mkDerivation rec {
     fixDarwinDylibNames
   ];
 
-  patches = [
-    ./fix-cmake-pc-paths.patch
-    ./include-stdarg.patch
+  cmakeFlags = [
+    # Prevent native cpu arch from leaking into binaries.
+    (lib.cmakeBool "ENABLE_SIMD" false)
+    (lib.cmakeBool "FIND_SIMD" false)
   ];
 
   doCheck = true;
