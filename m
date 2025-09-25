From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.islpy: use cmakeBool/cmakeFeature
Date: Thu, 25 Sep 2025 03:00:50 +0000
Message-ID: <445932.patch.a271bfc8e73d@nixpkgs.nixlore.dev>
In-Reply-To: <445932@nixpkgs.nixlore.dev>
References: <445932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445932/commits/a271bfc8e73d8ef2c88f9ddea9c3d2a1c80c6e56
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/islpy/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/islpy/default.nix b/pkgs/development/python-modules/islpy/default.nix
index afa1cf15e467..66a3530f06ae 100644
--- a/pkgs/development/python-modules/islpy/default.nix
+++ b/pkgs/development/python-modules/islpy/default.nix
@@ -46,10 +46,10 @@ buildPythonPackage rec {
   dontUseCmakeConfigure = true;
 
   cmakeFlags = [
-    "-DUSE_SHIPPED_ISL=OFF"
-    "-DUSE_BARVINOK=OFF"
-    "-DISL_INC_DIRS:LIST='${lib.getDev isl}/include'"
-    "-DISL_LIB_DIRS:LIST='${lib.getLib isl}/lib'"
+    (lib.cmakeBool "USE_SHIPPED_ISL" false)
+    (lib.cmakeBool "USE_BARVINOK" false)
+    (lib.cmakeFeature "ISL_INC_DIRS" "${lib.getDev isl}/include")
+    (lib.cmakeFeature "ISL_LIB_DIRS" "${lib.getLib isl}/lib")
   ];
 
   # Force resolving the package from $out to make generated ext files usable by tests
