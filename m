From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openrct2: 0.4.31 -> 0.4.32, add assets fetch functionality
Date: Sun, 01 Mar 2026 18:18:42 +0000
Message-ID: <495567.patch.adb881339a97@nixpkgs.nixlore.dev>
In-Reply-To: <495567@nixpkgs.nixlore.dev>
References: <495567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495567/commits/adb881339a9772f10cf4258a1e0819b7eddedd3d
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openrct2/package.nix | 68 ++++++++++------------------
 1 file changed, 23 insertions(+), 45 deletions(-)

diff --git a/pkgs/by-name/op/openrct2/package.nix b/pkgs/by-name/op/openrct2/package.nix
index 2617d10b9b95..870f40e61171 100644
--- a/pkgs/by-name/op/openrct2/package.nix
+++ b/pkgs/by-name/op/openrct2/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   fetchurl,
   unzip,
+  nix-update-script,
 
   SDL2,
   cmake,
@@ -30,47 +31,37 @@
   pkg-config,
   speexdsp,
   zlib,
+
   withDiscordRpc ? false,
 }:
 
 let
-  openrct2-version = "0.4.31";
-
-  # Those versions MUST match the pinned versions within the CMakeLists.txt
-  # file. The REPLAYS repository from the CMakeLists.txt is not necessary.
-  objects-version = "1.7.6";
-  openmsx-version = "1.6.1";
-  opensfx-version = "1.0.6";
-  title-sequences-version = "0.4.26";
-
-  objects = fetchurl {
-    url = "https://github.com/OpenRCT2/objects/releases/download/v${objects-version}/objects.zip";
-    hash = "sha256-asoutEH76MAi/4TVn7Ue1+pXd1ZkCXDcmJ6raF/0VpY=";
-  };
-  openmsx = fetchurl {
-    url = "https://github.com/OpenRCT2/OpenMusic/releases/download/v${openmsx-version}/openmusic.zip";
-    hash = "sha256-mUs1DTsYDuHLlhn+J/frrjoaUjKEDEvUeonzP6id4aE=";
-  };
-  opensfx = fetchurl {
-    url = "https://github.com/OpenRCT2/OpenSoundEffects/releases/download/v${opensfx-version}/opensound.zip";
-    hash = "sha256-BrkPPhnCFnUt9EHVUbJqnj4bp3Vb3SECUEtzv5k2CL4=";
-  };
-  title-sequences = fetchurl {
-    url = "https://github.com/OpenRCT2/title-sequences/releases/download/v${title-sequences-version}/title-sequences.zip";
-    hash = "sha256-2ruXh7FXY0L8pN2fZLP4z6BKfmzpwruWEPR7dikFyFg=";
-  };
-in
-stdenv.mkDerivation (finalAttrs: {
   pname = "openrct2";
-  version = openrct2-version;
+  version = "0.4.32";
 
   src = fetchFromGitHub {
     owner = "OpenRCT2";
     repo = "OpenRCT2";
-    tag = "v${openrct2-version}";
-    hash = "sha256-jXcB2lwf/2O+TMSakp32it6T8Fg0e5QFcbMU89WoMjU=";
+    tag = "v${version}";
+    hash = "sha256-V5DF7kaxzT2OvTgP8oUPr3y2BCFRo/RkIRqxvTdMsJY=";
   };
 
+  assetsMeta = builtins.fromJSON (builtins.readFile "${src}/assets.json");
+  fetchAsset =
+    asset:
+    fetchurl {
+      url = assetsMeta.${asset}.url;
+      sha256 = assetsMeta.${asset}.sha256;
+    };
+
+  objects = fetchAsset "objects";
+  openmusic = fetchAsset "openmusic";
+  opensfx = fetchAsset "opensfx";
+  title-sequences = fetchAsset "title-sequences";
+in
+stdenv.mkDerivation (finalAttrs: {
+  inherit pname version src;
+
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -114,7 +105,7 @@ stdenv.mkDerivation (finalAttrs: {
   postUnpack = ''
     mkdir -p $sourceRoot/data/{object,sequence}
     unzip -o ${objects} -d $sourceRoot/data/object
-    unzip -o ${openmsx} -d $sourceRoot/data
+    unzip -o ${openmusic} -d $sourceRoot/data
     unzip -o ${opensfx} -d $sourceRoot/data
     unzip -o ${title-sequences} -d $sourceRoot/data/sequence
   '';
@@ -125,20 +116,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "/usr/share/doc/openrct2" "$out/share/doc/openrct2"
   '';
 
-  preConfigure =
-    # Verify that the correct version of each third party repository is used.
-    (
-      let
-        versionCheck = cmakeKey: version: ''
-          grep -q '^set(${cmakeKey}_VERSION "${version}")$' CMakeLists.txt \
-            || (echo "${cmakeKey} differs from expected version!"; exit 1)
-        '';
-      in
-      (versionCheck "OBJECTS" objects-version)
-      + (versionCheck "OPENMSX" openmsx-version)
-      + (versionCheck "OPENSFX" opensfx-version)
-      + (versionCheck "TITLE_SEQUENCE" title-sequences-version)
-    );
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Open source re-implementation of RollerCoaster Tycoon 2 (original game required)";
