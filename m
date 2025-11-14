From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/20] cataclysm: Rename git and unstable to dda
Date: Fri, 14 Nov 2025 20:45:25 +0000
Message-ID: <461699.patch.42205b8a731b@nixpkgs.nixlore.dev>
In-Reply-To: <461699@nixpkgs.nixlore.dev>
References: <461699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461699/commits/42205b8a731b3a91cc2a37ee61f66d7e1e155a26
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/cataclysm-dda/default.nix | 22 +++++++++++++++++-----
 pkgs/top-level/aliases.nix           |  2 ++
 pkgs/top-level/all-packages.nix      |  6 +-----
 3 files changed, 20 insertions(+), 10 deletions(-)

diff --git a/pkgs/games/cataclysm-dda/default.nix b/pkgs/games/cataclysm-dda/default.nix
index 5d9b3166219f..3c0e4991a100 100644
--- a/pkgs/games/cataclysm-dda/default.nix
+++ b/pkgs/games/cataclysm-dda/default.nix
@@ -1,20 +1,24 @@
-{ lib, newScope }:
+{
+  lib,
+  config,
+  newScope,
+}:
 lib.makeScope newScope (
   self:
   let
     inherit (self) callPackage;
   in
   {
-    stable = {
+    dark-days-ahead = {
       tiles = callPackage ./dda/stable.nix { };
 
-      curses = self.stable.tiles.override { tiles = false; };
+      curses = self.darkDaysAhead.tiles.override { tiles = false; };
     };
 
-    git = {
+    dark-days-ahead-unstable = {
       tiles = callPackage ./dda/git.nix { };
 
-      curses = self.git.tiles.override { tiles = false; };
+      curses = self.darkDaysAheadUnstable.tiles.override { tiles = false; };
     };
 
     pkgs = callPackage ./pkgs { };
@@ -61,4 +65,12 @@ lib.makeScope newScope (
       in
       new;
   }
+  // lib.optionalAttrs config.allowAliases {
+    stable = lib.mapAttrs (
+      _: lib.warn "'cataclysm.stable' has been renamed to 'cataclysm.dark-days-ahead'"
+    ) self.dark-days-ahead;
+    git = lib.mapAttrs (
+      _: lib.warn "'cataclysm.git' has been renamed to 'cataclysm.dark-days-ahead-unstable'"
+    ) self.dark-days-ahead-unstable;
+  }
 )
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8e8b07be4f7f..d4a1f12bb2ff 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -406,6 +406,8 @@ mapAliases {
   cargo-sync-readme = throw "'cargo-sync-readme' has been removed because upstream 404s"; # Converted to throw 2025-12-18
   cargonode = throw "'cargonode' has been removed due to lack of upstream maintenance"; # Added 2025-06-18
   cask = throw "'cask' has been renamed to/replaced by 'emacs.pkgs.cask'"; # Converted to throw 2025-10-27
+  cataclysm-dda = cataclysmPackages.dark-days-ahead.withTiles; # Added 2025-11-13
+  cataclysm-dda-git = cataclysmPackages.dark-days-ahead-unstable.withTiles; # Added 2025-11-13
   cataclysmDDA = warnAlias "'cataclysmDDA' has been renamed cataclysmPackages" cataclysmPackages; # Added 2025-11-13
   catalyst-browser = throw "'catalyst-browser' has been removed due to a lack of maintenance and not satisfying our security criteria for browsers."; # Added 2025-06-25
   cataract = throw "'cataract' has been removed due to a lack of maintenace"; # Added 2025-08-25
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9f0268187324..fa8b2c824425 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12070,14 +12070,10 @@ with pkgs;
 
   cataclysmPackages = recurseIntoAttrs (callPackage ../games/cataclysm-dda { });
 
-  cataclysm-dda = cataclysmPackages.stable.tiles;
-
-  cataclysm-dda-git = cataclysmPackages.git.tiles;
-
   construoBase = construo.override {
     withLibGL = false;
     withLibGLU = false;
-    withLibglut = false;
+    withLibglut = true;
   };
 
   crawlTiles = callPackage ../by-name/cr/crawl/package.nix {
