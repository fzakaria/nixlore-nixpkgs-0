From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/20] cataclysm.pkgs: Use fixed-point helper for mkAsset
Date: Fri, 14 Nov 2025 20:45:27 +0000
Message-ID: <461699.patch.915e3ae65b7f@nixpkgs.nixlore.dev>
In-Reply-To: <461699@nixpkgs.nixlore.dev>
References: <461699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461699/commits/915e3ae65b7f563de2654283656a0bd50715035e
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/cataclysm-dda/pkgs/default.nix |   6 +-
 pkgs/games/cataclysm-dda/pkgs/mkAsset.nix | 101 +++++++++-------------
 2 files changed, 46 insertions(+), 61 deletions(-)

diff --git a/pkgs/games/cataclysm-dda/pkgs/default.nix b/pkgs/games/cataclysm-dda/pkgs/default.nix
index acc39765e72f..26779a5c5d3f 100644
--- a/pkgs/games/cataclysm-dda/pkgs/default.nix
+++ b/pkgs/games/cataclysm-dda/pkgs/default.nix
@@ -10,14 +10,14 @@ lib.makeScope newScope (
   in
   {
     buildMod = callPackage ./mkAsset.nix {
-      type = "mod";
+      assetType = "mod";
     };
     buildSoundPack = callPackage ./mkAsset.nix {
-      type = "soundpack";
+      assetType = "soundpack";
     };
 
     buildTileSet = callPackage ./mkAsset.nix {
-      type = "tileset";
+      assetType = "tileset";
     };
 
     mod = { };
diff --git a/pkgs/games/cataclysm-dda/pkgs/mkAsset.nix b/pkgs/games/cataclysm-dda/pkgs/mkAsset.nix
index 96e9a5758bd6..377724e8fdec 100644
--- a/pkgs/games/cataclysm-dda/pkgs/mkAsset.nix
+++ b/pkgs/games/cataclysm-dda/pkgs/mkAsset.nix
@@ -1,68 +1,53 @@
 {
-  stdenvNoCC,
   lib,
-  type,
+  stdenvNoCC,
+  assetType,
 }:
 
-assert lib.elem type [
+assert lib.elem assetType [
   "mod"
   "soundpack"
   "tileset"
 ];
 
-{
-  modName,
-  version,
-  src,
-  ...
-}@args:
-
-stdenvNoCC.mkDerivation (
-  args
-  // rec {
-    pname = args.pname or "cataclysm-dda-${type}-${modName}";
-
-    modRoot = args.modRoot or ".";
-
-    configurePhase =
-      args.configurePhase or ''
-        runHook preConfigure
-        runHook postConfigure
-      '';
-
-    buildPhase =
-      args.buildPhase or ''
-        runHook preBuild
-        runHook postBuild
-      '';
-
-    checkPhase =
-      args.checkPhase or ''
-        runHook preCheck
-        runHook postCheck
-      '';
-
-    installPhase =
-      let
-        baseDir =
-          {
-            mod = "mods";
-            soundpack = "sound";
-            tileset = "gfx";
-          }
-          .${type};
-      in
-      args.installPhase or ''
-        runHook preInstall
-        destdir="$out/share/cataclysm-dda/${baseDir}"
-        mkdir -p "$destdir"
-        cp -R "${modRoot}" "$destdir/${modName}"
-        runHook postInstall
-      '';
-
-    passthru = {
-      forTiles = true;
-      forCurses = type == "mod";
+lib.extendMkDerivation {
+  constructDrv = stdenvNoCC.mkDerivation;
+
+  excludeDrvArgNames = [
+    "modName"
+  ];
+
+  extendDrvArgs =
+    finalAttrs:
+    {
+      modName,
+      version,
+      src,
+      ...
+    }@args:
+    {
+      pname = args.pname or "cataclysm-${assetType}-${modName}";
+
+      modRoot = args.modRoot or ".";
+
+      installPhase =
+        let
+          baseDir =
+            {
+              mod = "mods";
+              soundpack = "sound";
+              tileset = "gfx";
+            }
+            .${assetType};
+        in
+        args.installPhase or ''
+          runHook preInstall
+
+          destdir="$out/share/cataclysm-dda/${baseDir}"
+          mkdir -p "$destdir"
+          cp -R "${finalAttrs.modRoot}" "$destdir/${modName}"
+
+          runHook postInstall
+        '';
     };
-  }
-)
+}
