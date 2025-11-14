From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/20] cataclysm: Move asset builders to the asset pkgSet
Date: Fri, 14 Nov 2025 20:45:26 +0000
Message-ID: <461699.patch.cdf707768071@nixpkgs.nixlore.dev>
In-Reply-To: <461699@nixpkgs.nixlore.dev>
References: <461699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461699/commits/cdf7077680718756ed5b80643319b5c1dac13f74
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/cataclysm-dda/default.nix      | 13 +----
 pkgs/games/cataclysm-dda/pkgs/default.nix | 11 ++++
 pkgs/games/cataclysm-dda/pkgs/mkAsset.nix | 68 +++++++++++++++++++++++
 3 files changed, 82 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/games/cataclysm-dda/pkgs/mkAsset.nix

diff --git a/pkgs/games/cataclysm-dda/default.nix b/pkgs/games/cataclysm-dda/default.nix
index 3c0e4991a100..268105819caf 100644
--- a/pkgs/games/cataclysm-dda/default.nix
+++ b/pkgs/games/cataclysm-dda/default.nix
@@ -23,16 +23,6 @@ lib.makeScope newScope (
 
     pkgs = callPackage ./pkgs { };
 
-    buildMod = callPackage ./builder.nix {
-      type = "mod";
-    };
-    buildSoundPack = callPackage ./builder.nix {
-      type = "soundpack";
-    };
-
-    buildTileSet = callPackage ./builder.nix {
-      type = "tileset";
-    };
     wrapCDDA = callPackage ./wrapper.nix { };
 
     # Required to fix `pkgs` and `withMods` attrs after applying `overrideAttrs`.
@@ -66,6 +56,9 @@ lib.makeScope newScope (
       new;
   }
   // lib.optionalAttrs config.allowAliases {
+    buildMod = lib.warn "'cataclysm.buildMod' has been moved to 'cataclysm.pkgs.buildMod'" self.pkgs.buildMod;
+    buildSoundPack = lib.warn "'cataclysm.buildSoundPack' has been moved to 'cataclysm.pkgs.buildSoundPack'" self.pkgs.buildSoundPack;
+    buildTileSet = lib.warn "'cataclysm.buildTileSet' has been moved to 'cataclysm.pkgs.buildTileSet'" self.pkgs.buildTileSet;
     stable = lib.mapAttrs (
       _: lib.warn "'cataclysm.stable' has been renamed to 'cataclysm.dark-days-ahead'"
     ) self.dark-days-ahead;
diff --git a/pkgs/games/cataclysm-dda/pkgs/default.nix b/pkgs/games/cataclysm-dda/pkgs/default.nix
index 7c19705253c7..acc39765e72f 100644
--- a/pkgs/games/cataclysm-dda/pkgs/default.nix
+++ b/pkgs/games/cataclysm-dda/pkgs/default.nix
@@ -9,6 +9,17 @@ lib.makeScope newScope (
     inherit (self) callPackage;
   in
   {
+    buildMod = callPackage ./mkAsset.nix {
+      type = "mod";
+    };
+    buildSoundPack = callPackage ./mkAsset.nix {
+      type = "soundpack";
+    };
+
+    buildTileSet = callPackage ./mkAsset.nix {
+      type = "tileset";
+    };
+
     mod = { };
 
     soundpack = { };
diff --git a/pkgs/games/cataclysm-dda/pkgs/mkAsset.nix b/pkgs/games/cataclysm-dda/pkgs/mkAsset.nix
new file mode 100644
index 000000000000..96e9a5758bd6
--- /dev/null
+++ b/pkgs/games/cataclysm-dda/pkgs/mkAsset.nix
@@ -0,0 +1,68 @@
+{
+  stdenvNoCC,
+  lib,
+  type,
+}:
+
+assert lib.elem type [
+  "mod"
+  "soundpack"
+  "tileset"
+];
+
+{
+  modName,
+  version,
+  src,
+  ...
+}@args:
+
+stdenvNoCC.mkDerivation (
+  args
+  // rec {
+    pname = args.pname or "cataclysm-dda-${type}-${modName}";
+
+    modRoot = args.modRoot or ".";
+
+    configurePhase =
+      args.configurePhase or ''
+        runHook preConfigure
+        runHook postConfigure
+      '';
+
+    buildPhase =
+      args.buildPhase or ''
+        runHook preBuild
+        runHook postBuild
+      '';
+
+    checkPhase =
+      args.checkPhase or ''
+        runHook preCheck
+        runHook postCheck
+      '';
+
+    installPhase =
+      let
+        baseDir =
+          {
+            mod = "mods";
+            soundpack = "sound";
+            tileset = "gfx";
+          }
+          .${type};
+      in
+      args.installPhase or ''
+        runHook preInstall
+        destdir="$out/share/cataclysm-dda/${baseDir}"
+        mkdir -p "$destdir"
+        cp -R "${modRoot}" "$destdir/${modName}"
+        runHook postInstall
+      '';
+
+    passthru = {
+      forTiles = true;
+      forCurses = type == "mod";
+    };
+  }
+)
