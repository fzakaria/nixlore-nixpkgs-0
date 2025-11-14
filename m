From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/20] cataclysm.pkgs: Use Nixpkgs naming conventions
Date: Fri, 14 Nov 2025 20:45:28 +0000
Message-ID: <461699.patch.82186437b677@nixpkgs.nixlore.dev>
In-Reply-To: <461699@nixpkgs.nixlore.dev>
References: <461699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461699/commits/82186437b677bf93a131ab99f1408a0f57ec7971
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/cataclysm-dda/pkgs/default.nix | 23 +++++++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/cataclysm-dda/pkgs/default.nix b/pkgs/games/cataclysm-dda/pkgs/default.nix
index 26779a5c5d3f..1a4560559153 100644
--- a/pkgs/games/cataclysm-dda/pkgs/default.nix
+++ b/pkgs/games/cataclysm-dda/pkgs/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   newScope,
+  config,
   build ? null,
 }:
 lib.makeScope newScope (
@@ -20,12 +21,26 @@ lib.makeScope newScope (
       assetType = "tileset";
     };
 
-    mod = { };
+    mods = { };
 
-    soundpack = { };
+    soundPacks = { };
 
-    tileset = {
-      UndeadPeople = callPackage ./tilesets/UndeadPeople { };
+    tileSets = {
+      undead-people = callPackage ./tilesets/UndeadPeople { };
+    }
+    // lib.optionalAttrs config.allowAliases {
+      UndeadPeople = lib.warnOnInstantiate "'cataclysm.pkgs.tileSets.UndeadPeople' has been renamed to 'cataclysm.pkgs.tileSets.undead-people'" self.tileSets.undead-people;
     };
   }
+  // (lib.optionalAttrs config.allowAliases {
+    mod = lib.mapAttrs (
+      _: lib.warn "'cataclysm.pkgs.mod' has been renamed to 'cataclysm.pkgs.mods'"
+    ) self.mods;
+    soundpack = lib.mapAttrs (
+      _: lib.warn "'cataclysm.pkgs.soundpack' has been renamed to 'cataclysm.pkgs.soundPacks'"
+    ) self.soundPacks;
+    tileset = lib.mapAttrs (
+      _: lib.warn "'cataclysm.pkgs.tileset' has been renamed to 'cataclysm.pkgs.tileSets'"
+    ) self.tileSets;
+  })
 )
