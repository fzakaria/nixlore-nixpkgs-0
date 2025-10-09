From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.islpy: use cmakeBool/cmakeFeature
Date: Thu, 09 Oct 2025 17:11:11 +0000
Message-ID: <450365.patch.1e4e0e103bf7@nixpkgs.nixlore.dev>
In-Reply-To: <450365@nixpkgs.nixlore.dev>
References: <450365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450365/commits/1e4e0e103bf76a91c0687be31845c7905f95118f
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/islpy/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/islpy/default.nix b/pkgs/development/python-modules/islpy/default.nix
index afa1cf15e467..c748d527a554 100644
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
+    (lib.cmakeOptionType "list" "ISL_INC_DIRS" "${lib.getDev isl}/include")
+    (lib.cmakeOptionType "list" "ISL_LIB_DIRS" "${lib.getLib isl}/lib")
   ];
 
   # Force resolving the package from $out to make generated ext files usable by tests
