From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] argagg: fix build on aarch64-darwin, enable tests
Date: Fri, 04 Dec 2026 05:02:16 +0000
Message-ID: <597337.patch.7bad1d79868a@nixpkgs.nixlore.dev>
In-Reply-To: <597337@nixpkgs.nixlore.dev>
References: <597337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597337/commits/7bad1d79868a5fc8211c715d2b0f1f4c50d32308
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ar/argagg/package.nix | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ar/argagg/package.nix b/pkgs/by-name/ar/argagg/package.nix
index b2fb86525cb1..0ba98e39bf25 100644
--- a/pkgs/by-name/ar/argagg/package.nix
+++ b/pkgs/by-name/ar/argagg/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  doctest,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -23,12 +24,21 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     substituteInPlace CMakeLists.txt \
       --replace-fail "cmake_minimum_required( VERSION 2.8 )" "cmake_minimum_required(VERSION 3.10)"
+
+    # The bundled doctest is too old for aarch64-darwin
+    rm test/doctest.h
+    substituteInPlace test/*.cpp \
+      --replace-fail '"doctest.h"' '<doctest/doctest.h>'
   '';
 
-  env = lib.optionalAttrs stdenv.cc.isClang {
-    # fixes: error: 'sprintf' is deprecated: This function is provided for compatibility reasons only.
-    NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations";
-  };
+  checkInputs = [ doctest ];
+
+  cmakeFlags = [
+    # Drop -Werror, newer doctest versions trigger warnings with clang
+    (lib.cmakeFeature "ARGAGG_TEST_COMPILE_FLAGS" "-std=c++11")
+  ];
+
+  doCheck = true;
 
   meta = {
     homepage = "https://github.com/vietjtnguyen/argagg";
@@ -47,6 +57,5 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = [ ];
     platforms = lib.platforms.all;
-    badPlatforms = [ "aarch64-darwin" ];
   };
 })
