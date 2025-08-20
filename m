From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] python3Packages.islpy: use cmakeFlags instead of pypaBuildFlags
Date: Wed, 20 Aug 2025 18:39:35 +0000
Message-ID: <435351.patch.d3a5ae5f8469@nixpkgs.nixlore.dev>
In-Reply-To: <435351@nixpkgs.nixlore.dev>
References: <435351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435351/commits/d3a5ae5f84693329db94c2be04f7d60756358908
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possible using scikit-build-core's setup hook
---
 pkgs/development/python-modules/islpy/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/islpy/default.nix b/pkgs/development/python-modules/islpy/default.nix
index 9ccafe8c6c5e..b84b5d3bb998 100644
--- a/pkgs/development/python-modules/islpy/default.nix
+++ b/pkgs/development/python-modules/islpy/default.nix
@@ -47,12 +47,12 @@ buildPythonPackage rec {
 
   dontUseCmakeConfigure = true;
 
-  pypaBuildFlags = [
-    "--config-setting=cmake.define.USE_SHIPPED_ISL=OFF"
-    "--config-setting=cmake.define.USE_SHIPPED_IMATH=OFF"
-    "--config-setting=cmake.define.USE_BARVINOK=OFF"
-    "--config-setting=cmake.define.ISL_INC_DIRS:LIST='${lib.getDev isl}/include'"
-    "--config-setting=cmake.define.ISL_LIB_DIRS:LIST='${lib.getLib isl}/lib'"
+  cmakeFlags = [
+    "-DUSE_SHIPPED_ISL=OFF"
+    "-DUSE_SHIPPED_IMATH=OFF"
+    "-DUSE_BARVINOK=OFF"
+    "-DISL_INC_DIRS:LIST='${lib.getDev isl}/include'"
+    "-DISL_LIB_DIRS:LIST='${lib.getLib isl}/lib'"
   ];
 
   # Force resolving the package from $out to make generated ext files usable by tests
