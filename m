From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hmat-oss: fix build on darwin
Date: Fri, 21 Nov 2025 01:35:24 +0000
Message-ID: <463604.patch.dd92b9d35cf3@nixpkgs.nixlore.dev>
In-Reply-To: <463604@nixpkgs.nixlore.dev>
References: <463604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463604/commits/dd92b9d35cf38cf6bad1c70456b5f6218585eb5f
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hm/hmat-oss/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/hm/hmat-oss/package.nix b/pkgs/by-name/hm/hmat-oss/package.nix
index 569ec114d158..bc5974ee8a89 100644
--- a/pkgs/by-name/hm/hmat-oss/package.nix
+++ b/pkgs/by-name/hm/hmat-oss/package.nix
@@ -20,14 +20,15 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   cmakeFlags = [
-    "-DHMAT_GIT_VERSION=OFF"
+    (lib.cmakeBool "HMAT_GIT_VERSION" false)
+    # Find BLAS/LAPACK via pkg-config to avoid linking against Accelerate on Darwin.
+    (lib.cmakeBool "BLA_PREFER_PKGCONFIG" true)
+    (lib.cmakeFeature "CBLAS_INCLUDE_DIR" "${lib.getDev blas}/include")
   ];
 
   nativeBuildInputs = [
     cmake
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    pkg-config # used to find the LAPACK
+    pkg-config
   ];
 
   buildInputs = [
@@ -35,8 +36,6 @@ stdenv.mkDerivation (finalAttrs: {
     lapack
   ];
 
-  enableParallelBuilding = true;
-
   meta = {
     description = "Hierarchical matrix C/C++ library";
     homepage = "https://github.com/jeromerobert/hmat-oss";
