From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lz4: remove testing code
Date: Sun, 18 Oct 2026 16:50:49 +0000
Message-ID: <575660.patch.973c9da9942b@nixpkgs.nixlore.dev>
In-Reply-To: <575660@nixpkgs.nixlore.dev>
References: <575660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575660/commits/973c9da9942b959535b780788a87c103128746e7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We build with CMake, but the tests use Make and don't reuse the things we just built.
---
 pkgs/by-name/lz/lz4/package.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/lz/lz4/package.nix b/pkgs/by-name/lz/lz4/package.nix
index 1dd1396a2c99..3fae68cfb3ef 100644
--- a/pkgs/by-name/lz/lz4/package.nix
+++ b/pkgs/by-name/lz/lz4/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  valgrind,
   testers,
 }:
 
@@ -22,10 +21,6 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
   ];
 
-  nativeCheckInputs = lib.optionals finalAttrs.finalPackage.doCheck [
-    valgrind
-  ];
-
   strictDeps = true;
 
   outputs = [
@@ -38,8 +33,9 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeDir = "../build/cmake";
   cmakeBuildDir = "build-dist";
 
-  doCheck = false; # tests take a very long time
-  checkTarget = "test";
+  # Tests take a very long time, and use Make, which rebuilds
+  # the code which we build with CMake instead of re-using it.
+  doCheck = false;
 
   passthru.tests = {
     version = testers.testVersion {
