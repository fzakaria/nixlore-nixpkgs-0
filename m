From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdal: fix tests with proj 9.8.0
Date: Sat, 14 Mar 2026 14:58:59 +0000
Message-ID: <499843.patch.b3fefb80d8da@nixpkgs.nixlore.dev>
In-Reply-To: <499843@nixpkgs.nixlore.dev>
References: <499843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499843/commits/b3fefb80d8da88ede34f7e37ab5e28ca9803478a
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gdal/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/gd/gdal/package.nix b/pkgs/by-name/gd/gdal/package.nix
index 011aa5a3f941..28b085b8ec0a 100644
--- a/pkgs/by-name/gd/gdal/package.nix
+++ b/pkgs/by-name/gd/gdal/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   callPackage,
   fetchFromGitHub,
+  fetchpatch2,
 
   useMinimalFeatures ? false,
   useArmadillo ? (!useMinimalFeatures),
@@ -92,6 +93,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-W9MSZP+qmG7r2SzjOXbeYebY5vx8z8cpySv/sGyj42Y=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      name = "fix-test-ogr-geojson";
+      url = "https://github.com/OSGeo/gdal/commit/01a8dbb1e2eb64ba98888255d116d23d6e165ee5.patch?full_index=1";
+      hash = "sha256-JpDc/0pkLR76qI90MKRP09HUMAqnUZoLVb5+y3AaftA=";
+    })
+  ];
+
   nativeBuildInputs = [
     bison
     cmake
