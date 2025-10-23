From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.numpy{_1}: remove blas dependencies on darwin
Date: Thu, 23 Oct 2025 22:12:42 +0000
Message-ID: <455045.patch.054629830b4f@nixpkgs.nixlore.dev>
In-Reply-To: <455045@nixpkgs.nixlore.dev>
References: <455045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455045/commits/054629830b4fda2a9558e695abb082ea919bc79e
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that target sdk is 14.4, numpy is built using Accelerate. We no
longer need to inject blas / lapack for successful build.
---
 pkgs/development/python-modules/numpy/1.nix | 6 +++---
 pkgs/development/python-modules/numpy/2.nix | 7 ++++---
 2 files changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/numpy/1.nix b/pkgs/development/python-modules/numpy/1.nix
index 9e3b3a60d2e8..9b8b5f829048 100644
--- a/pkgs/development/python-modules/numpy/1.nix
+++ b/pkgs/development/python-modules/numpy/1.nix
@@ -32,7 +32,7 @@
   typing-extensions,
 }:
 
-assert (!blas.isILP64) && (!lapack.isILP64);
+assert stdenv.hostPlatform.isDarwin || ((!blas.isILP64) && (!lapack.isILP64));
 
 let
   cfg = writeTextFile {
@@ -107,7 +107,7 @@ buildPythonPackage rec {
   ++ lib.optionals (stdenv.hostPlatform.isDarwin) [ xcbuild.xcrun ]
   ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [ mesonEmulatorHook ];
 
-  buildInputs = [
+  buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [
     blas
     lapack
   ];
@@ -123,7 +123,7 @@ buildPythonPackage rec {
     export OMP_NUM_THREADS=$((NIX_BUILD_CORES > 64 ? 64 : NIX_BUILD_CORES))
   '';
 
-  preBuild = ''
+  preBuild = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
     ln -s ${cfg} site.cfg
   '';
 
diff --git a/pkgs/development/python-modules/numpy/2.nix b/pkgs/development/python-modules/numpy/2.nix
index 7bbd7781cb83..2442d3a195e7 100644
--- a/pkgs/development/python-modules/numpy/2.nix
+++ b/pkgs/development/python-modules/numpy/2.nix
@@ -33,7 +33,7 @@
   typing-extensions,
 }:
 
-assert (!blas.isILP64) && (!lapack.isILP64);
+assert stdenv.hostPlatform.isDarwin || ((!blas.isILP64) && (!lapack.isILP64));
 
 let
   cfg = writeTextFile {
@@ -107,12 +107,13 @@ buildPythonPackage rec {
     export OMP_NUM_THREADS=$((NIX_BUILD_CORES > 64 ? 64 : NIX_BUILD_CORES))
   '';
 
-  buildInputs = [
+  # On Darwin, we build using Accelerate framework blas implementation
+  buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [
     blas
     lapack
   ];
 
-  preBuild = ''
+  preBuild = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
     ln -s ${cfg} site.cfg
   '';
 
