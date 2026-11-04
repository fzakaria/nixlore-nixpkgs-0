From: "Arnaud TANGUY" <arn.tanguy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/27] magnum-plugins: faad2/plutosvg unit tests fixed upstream
Date: Wed, 04 Nov 2026 13:27:11 +0000
Message-ID: <583190.patch.8f92a5b17173@nixpkgs.nixlore.dev>
In-Reply-To: <583190@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190/commits/8f92a5b171738eb04e6338946a51335da8d0c2b6
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/corrade/package.nix        |  7 +++----
 pkgs/by-name/ma/magnum-plugins/package.nix | 20 +++++++++-----------
 pkgs/by-name/ma/magnum/package.nix         |  6 +++---
 3 files changed, 15 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/co/corrade/package.nix b/pkgs/by-name/co/corrade/package.nix
index 7d823dbe90e2..9027ceed90dd 100644
--- a/pkgs/by-name/co/corrade/package.nix
+++ b/pkgs/by-name/co/corrade/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "corrade";
-  version = "2020.06-unstable-2026-02-16";
+  version = "2020.06-unstable-2026-11-13";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -16,9 +16,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "mosra";
     repo = "corrade";
-    # 20 year anniversary commit
-    rev = "2b7251d8bd8833a12f0d9b8deffca7a290340d3c";
-    hash = "sha256-Jm11HY+Hyyf8KG4ET9IC2hEn1jLv0e4SZGo8dA5PYO8=";
+    rev = "dd288e0ad9d8c12f2ec233c41c0368e99fc57628";
+    hash = "sha256-0EjDapOETSHGiEePA574v5YQQq5zXkIuUjyXMT3aB3M=";
   };
 
   nativeBuildInputs = [ cmake ];
diff --git a/pkgs/by-name/ma/magnum-plugins/package.nix b/pkgs/by-name/ma/magnum-plugins/package.nix
index 4e663c00462b..55ddfdd880e6 100644
--- a/pkgs/by-name/ma/magnum-plugins/package.nix
+++ b/pkgs/by-name/ma/magnum-plugins/package.nix
@@ -40,7 +40,7 @@
   withDrMp3AudioImporter ? true,
   withDrWavAudioImporter ? true,
   withEtcDecImageConverter ? true,
-  withFaad2AudioImporter ? false,
+  withFaad2AudioImporter ? true,
   withFreetypeFont ? true,
   withGlslangShaderConverter ? false,
   withGltfImporter ? true,
@@ -56,7 +56,7 @@
   withMiniExrImageConverter ? true,
   withOpenExrImageConverter ? false,
   withOpenExrImporter ? false,
-  withPlutoSvgImporter ? false,
+  withPlutoSvgImporter ? true,
   withPngImageConverter ? true,
   withPngImporter ? true,
   withPrimitiveImporter ? true,
@@ -93,9 +93,13 @@ assert lib.assertMsg (
   !(withHarfBuzzFont && !withFreetypeFont)
 ) "magnum-plugins: withHarfBuzzFont needs withFreetypeFont to be enabled";
 
+assert lib.assertMsg (
+  !(withStanfordImporter && !withAssimpImporter)
+) "magnum-plugins: withStanfordImporter needs withAssimpImporter to be enabled";
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "magnum-plugins";
-  version = "2020.06-unstable-2026-11-07";
+  version = "2020.06-unstable-2026-11-16";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -104,8 +108,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "mosra";
     repo = "magnum-plugins";
-    rev = "b99e314c51ed2e47eb408d6b921f802d90102ecb";
-    hash = "sha256-dMCWKFXZHtrX/ybVXXfuC4n0vOruHX1H86osLTlYpWM=";
+    rev = "f15693ae5007b342ef7282de7e655496b5e7bade";
+    hash = "sha256-L86RwzazDBqUOHqS/svmT1/wjjtovN9f2UZXhOdq+SY=";
   };
 
   nativeBuildInputs = [
@@ -195,12 +199,6 @@ stdenv.mkDerivation (finalAttrs: {
     "-DKTX2_ZSTANDARD=ON"
   ];
 
-  disabledTests = [
-    "Faad2AudioImporterTest" # -> decoding error
-    # Images *image and *pngImage have mean delta above threshold, actual 0.069987 but at most 0.069 expected. Max delta 2.75 is within threshold 2.75.
-    "PlutoSvgImporterTest"
-  ];
-
   meta = {
     description = "Plugins for the Magnum C++11 graphics engine";
     homepage = "https://github.com/mosra/magnum-plugins";
diff --git a/pkgs/by-name/ma/magnum/package.nix b/pkgs/by-name/ma/magnum/package.nix
index 11d197023fb7..b7a145c04720 100644
--- a/pkgs/by-name/ma/magnum/package.nix
+++ b/pkgs/by-name/ma/magnum/package.nix
@@ -43,7 +43,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "magnum";
-  version = "2020.06-unstable-2026-11-07";
+  version = "2020.06-unstable-2026-11-14";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -51,8 +51,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "mosra";
     repo = "magnum";
-    rev = "d2ef8a037791734eb06e63b1e2685e7cf1db3485";
-    hash = "sha256-MNZJ5+VeE4TkHMSMprbPnA2ekwBYzT7R9PwrvUgxfdU=";
+    rev = "f0907f1c1d1247e6b9e2120ccf42971430edf5e0";
+    hash = "sha256-8yGB3dgVdVl6qxDBN65midi2ojLvKv8d/MoU1U81RsE=";
   };
 
   nativeBuildInputs = [
