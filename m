From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.islpy: remove unused buildInputs imath
Date: Thu, 25 Sep 2025 03:00:49 +0000
Message-ID: <445932.patch.9caf80e3d800@nixpkgs.nixlore.dev>
In-Reply-To: <445932@nixpkgs.nixlore.dev>
References: <445932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445932/commits/9caf80e3d80003e26cfc58f58a6cad726a320815
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

imath refers to the submodule of the vendored isl, not the imath package in
nixpkgs. Disabling USE_SHIPPED_ISL also disables USE_SHIPPED_IMATH.
---
 pkgs/development/python-modules/islpy/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/islpy/default.nix b/pkgs/development/python-modules/islpy/default.nix
index 16b896e4fd19..afa1cf15e467 100644
--- a/pkgs/development/python-modules/islpy/default.nix
+++ b/pkgs/development/python-modules/islpy/default.nix
@@ -12,7 +12,6 @@
   typing-extensions,
 
   # buildInputs
-  imath,
   isl,
 
   # tests
@@ -41,7 +40,6 @@ buildPythonPackage rec {
   ];
 
   buildInputs = [
-    imath
     isl
   ];
 
@@ -49,7 +47,6 @@ buildPythonPackage rec {
 
   cmakeFlags = [
     "-DUSE_SHIPPED_ISL=OFF"
-    "-DUSE_SHIPPED_IMATH=OFF"
     "-DUSE_BARVINOK=OFF"
     "-DISL_INC_DIRS:LIST='${lib.getDev isl}/include'"
     "-DISL_LIB_DIRS:LIST='${lib.getLib isl}/lib'"
