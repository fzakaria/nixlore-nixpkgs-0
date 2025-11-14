From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/20] cataclysm.mkCataclysm: Add withMods helper to builder
Date: Fri, 14 Nov 2025 20:45:33 +0000
Message-ID: <461699.patch.17f95b155ab3@nixpkgs.nixlore.dev>
In-Reply-To: <461699@nixpkgs.nixlore.dev>
References: <461699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461699/commits/17f95b155ab3778805d0e0dc79751912fe099c04
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/cataclysm-dda/default.nix     | 34 ++----------------------
 pkgs/games/cataclysm-dda/mkCataclysm.nix |  6 ++++-
 2 files changed, 7 insertions(+), 33 deletions(-)

diff --git a/pkgs/games/cataclysm-dda/default.nix b/pkgs/games/cataclysm-dda/default.nix
index 2c40bc6be9ad..1919938a15f0 100644
--- a/pkgs/games/cataclysm-dda/default.nix
+++ b/pkgs/games/cataclysm-dda/default.nix
@@ -10,14 +10,14 @@ lib.makeScope newScope (
   in
   {
     dark-days-ahead =
-      self.attachPkgs self.pkgs (callPackage ./dda/stable.nix { })
+      (callPackage ./dda/stable.nix { })
       // (lib.optionalAttrs config.allowAliases {
         tiles = lib.warnOnInstantiate "'cataclysm.dark-days-ahead.tiles' is now accessed with the helper 'cataclysm.dark-days-ahead.withTiles'" self.dark-days-ahead.withTiles;
         curses = lib.warnOnInstantiate "'cataclysm.dark-days-ahead.curses ' is now named 'cataclysm.dark-days-ahead'" self.dark-days-ahead;
       });
 
     dark-days-ahead-unstable =
-      self.attachPkgs self.pkgs (callPackage ./dda/git.nix { })
+      (callPackage ./dda/git.nix { })
       // (lib.optionalAttrs config.allowAliases {
         tiles = lib.warnOnInstantiate "'cataclysm.dark-days-ahead-unstable.tiles' is now accessed with the helper 'cataclysm.dark-days-ahead-unstable.withTiles'" self.dark-days-ahead-unstable.withTiles;
         curses = lib.warnOnInstantiate "'cataclysm.dark-days-ahead-unstable.curses ' is now named 'cataclysm.dark-days-ahead-unstable'" self.dark-days-ahead-unstable;
@@ -27,36 +27,6 @@ lib.makeScope newScope (
     pkgs = callPackage ./pkgs { };
 
     wrapCDDA = callPackage ./wrapper.nix { };
-
-    # Required to fix `pkgs` and `withMods` attrs after applying `overrideAttrs`.
-    #
-    # Example:
-    #     let
-    #       myBuild = cataclysmDDA.jenkins.latest.tiles.overrideAttrs (_: {
-    #         x = "hello";
-    #       });
-    #
-    #       # This refers to the derivation before overriding! So, `badExample.x` is not accessible.
-    #       badExample = myBuild.withMods (_: []);
-    #
-    #       # `myBuild` is correctly referred by `withMods` and `goodExample.x` is accessible.
-    #       goodExample = let
-    #         inherit (cataclysmDDA) attachPkgs pkgs;
-    #       in
-    #       (attachPkgs pkgs myBuild).withMods (_: []);
-    #     in
-    #     goodExample.x  # returns "hello"
-    attachPkgs =
-      pkgs: super:
-      let
-        new = super.overrideAttrs (old: {
-          passthru = old.passthru // {
-            pkgs = pkgs.override { build = new; };
-            withMods = self.wrapCDDA new;
-          };
-        });
-      in
-      new;
   }
   // lib.optionalAttrs config.allowAliases {
     buildMod = lib.warn "'cataclysm.buildMod' has been moved to 'cataclysm.pkgs.buildMod'" self.pkgs.buildMod;
diff --git a/pkgs/games/cataclysm-dda/mkCataclysm.nix b/pkgs/games/cataclysm-dda/mkCataclysm.nix
index f94c6ec836fc..c3d4a9d20c45 100644
--- a/pkgs/games/cataclysm-dda/mkCataclysm.nix
+++ b/pkgs/games/cataclysm-dda/mkCataclysm.nix
@@ -1,6 +1,8 @@
 {
   lib,
   stdenv,
+  pkgs,
+  wrapCDDA,
   callPackage,
   runtimeShell,
   cmake,
@@ -15,7 +17,6 @@
   libX11,
   freetype,
   zlib,
-  pkgs,
 }:
 
 lib.extendMkDerivation {
@@ -139,6 +140,9 @@ lib.extendMkDerivation {
           pname = old.pname + "-tiles";
           hasTiles = true;
         });
+
+        inherit pkgs;
+        withMod = wrapCDDA finalAttrs.finalPackage;
       }
       // passthru;
 
