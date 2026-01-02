From: "Jarrad Hope" <jarrad@logos.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libyuv: enable Windows builds and disable tests on MinGW
Date: Fri, 02 Jan 2026 19:06:34 +0000
Message-ID: <476339.patch.3feffe71aa65@nixpkgs.nixlore.dev>
In-Reply-To: <476339@nixpkgs.nixlore.dev>
References: <476339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476339/commits/3feffe71aa6586dddca016cdfedac358167a7009
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The unit test binary is huge and can fail to assemble on MinGW

("too many sections" / "file too big"). It also cannot run in cross builds.

Gate tests/checks to native builds, use build-machine CMake in cross builds,

and allow Windows in meta.platforms.
---
 pkgs/by-name/li/libyuv/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libyuv/package.nix b/pkgs/by-name/li/libyuv/package.nix
index f8de345929ea..ce0184c908d8 100644
--- a/pkgs/by-name/li/libyuv/package.nix
+++ b/pkgs/by-name/li/libyuv/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchgit,
   cmake,
+  buildPackages,
   libjpeg,
   gtest,
 }:
@@ -23,15 +24,19 @@ stdenv.mkDerivation {
   ];
 
   nativeBuildInputs = [
-    cmake
+    # CMake must run on the build machine in cross builds.
+    buildPackages.cmake
   ];
 
   cmakeFlags = [
-    "-DUNIT_TEST=ON"
+    # The unit test binary is huge and can fail to assemble on MinGW
+    # ("too many sections"/"file too big"). It's also not runnable in cross builds.
+    (lib.cmakeBool "UNIT_TEST" (stdenv.hostPlatform == stdenv.buildPlatform && !stdenv.hostPlatform.isMinGW))
   ];
 
   buildInputs = [
     libjpeg
+  ] ++ lib.optionals (stdenv.hostPlatform == stdenv.buildPlatform && !stdenv.hostPlatform.isMinGW) [
     gtest
   ];
 
@@ -47,7 +52,7 @@ stdenv.mkDerivation {
   # [==========] 3454 tests from 8 test suites ran.
   # [  PASSED  ] 3376 tests.
   # [  FAILED  ] 78 tests
-  doCheck = !stdenv.hostPlatform.isLoongArch64;
+  doCheck = stdenv.hostPlatform == stdenv.buildPlatform && !stdenv.hostPlatform.isLoongArch64 && !stdenv.hostPlatform.isMinGW;
 
   checkPhase = ''
     runHook preCheck
@@ -61,7 +66,7 @@ stdenv.mkDerivation {
     homepage = "https://chromium.googlesource.com/libyuv/libyuv";
     description = "Open source project that includes YUV scaling and conversion functionality";
     mainProgram = "yuvconvert";
-    platforms = lib.platforms.unix;
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
     maintainers = with lib.maintainers; [ leixb ];
     license = lib.licenses.bsd3;
   };
