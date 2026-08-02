From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] gyroflow: lens_profile v36 -> v41
Date: Sun, 02 Aug 2026 14:24:17 +0000
Message-ID: <548433.patch.1c2fb74323c8@nixpkgs.nixlore.dev>
In-Reply-To: <548433@nixpkgs.nixlore.dev>
References: <548433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548433/commits/1c2fb74323c8a02ba2247403052caf1f4c327e35
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gy/gyroflow/package.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/gy/gyroflow/package.nix b/pkgs/by-name/gy/gyroflow/package.nix
index 9e506ff0b338..11af31b198ca 100644
--- a/pkgs/by-name/gy/gyroflow/package.nix
+++ b/pkgs/by-name/gy/gyroflow/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   rustPlatform,
   fetchFromGitHub,
+  fetchurl,
   makeDesktopItem,
   clang,
   copyDesktopItems,
@@ -21,11 +22,11 @@
   zlib,
 }:
 let
-  lens-profiles = fetchFromGitHub {
-    owner = "gyroflow";
-    repo = "lens_profiles";
-    tag = "v36";
-    hash = "sha256-JjH7cGT9hzB9pv0W6FUPaejkiUj357IM2siJNrSHiYY=";
+  lens-profiles-version = "v41";
+
+  lens-profiles-db = fetchurl {
+    url = "https://github.com/gyroflow/lens_profiles/releases/download/${lens-profiles-version}/profiles.cbor.gz";
+    hash = "sha256-W5E2aXt13fnNogll8X54a2yFMOPVkQn4dQUGlgLn9nY=";
   };
 in
 rustPlatform.buildRustPackage rec {
@@ -75,6 +76,8 @@ rustPlatform.buildRustPackage rec {
   ];
 
   postPatch = ''
+    install -Dm644 ${lens-profiles-db} resources/camera_presets/profiles.cbor.gz
+
     substituteInPlace build.rs \
       --replace-fail 'println!("cargo:rustc-link-lib=static:+whole-archive=z")' ""
   ''
@@ -162,7 +165,7 @@ rustPlatform.buildRustPackage rec {
 
         png2icns $contents/Resources/AppIcon.icns resources/icon_1024_mac.png
 
-        ln -s ${lens-profiles} $contents/Resources/camera_presets
+        install -Dm644 ${lens-profiles-db} $contents/Resources/camera_presets/profiles.cbor.gz
 
         install_name_tool -add_rpath ${mdk-sdk}/lib $out/bin/gyroflow
         mv $out/bin/gyroflow $contents/MacOS/gyroflow
@@ -174,7 +177,6 @@ rustPlatform.buildRustPackage rec {
       ''
         mkdir -p $out/opt/Gyroflow
         cp -r resources $out/opt/Gyroflow/
-        ln -s ${lens-profiles} $out/opt/Gyroflow/resources/camera_presets
 
         rm -rf $out/lib
         patchelf $out/bin/gyroflow --add-rpath ${mdk-sdk}/lib
