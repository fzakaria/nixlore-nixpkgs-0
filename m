From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/20] cataclysm.mkCataclysm: Add withTiles to build with tiles
Date: Fri, 14 Nov 2025 20:45:32 +0000
Message-ID: <461699.patch.c076d17448fe@nixpkgs.nixlore.dev>
In-Reply-To: <461699@nixpkgs.nixlore.dev>
References: <461699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461699/commits/c076d17448fee9e8300fd745ade9fc08a9408a88
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/cataclysm-dda/default.nix     | 24 ++++++++++++------------
 pkgs/games/cataclysm-dda/mkCataclysm.nix |  6 ++++++
 2 files changed, 18 insertions(+), 12 deletions(-)

diff --git a/pkgs/games/cataclysm-dda/default.nix b/pkgs/games/cataclysm-dda/default.nix
index 1421827a2e85..2c40bc6be9ad 100644
--- a/pkgs/games/cataclysm-dda/default.nix
+++ b/pkgs/games/cataclysm-dda/default.nix
@@ -9,19 +9,19 @@ lib.makeScope newScope (
     inherit (self) callPackage;
   in
   {
-    dark-days-ahead = {
-      tiles = self.attachPkgs self.pkgs (self.darkDaysAhead.curses.overrideAttrs { hasTiles = false; });
+    dark-days-ahead =
+      self.attachPkgs self.pkgs (callPackage ./dda/stable.nix { })
+      // (lib.optionalAttrs config.allowAliases {
+        tiles = lib.warnOnInstantiate "'cataclysm.dark-days-ahead.tiles' is now accessed with the helper 'cataclysm.dark-days-ahead.withTiles'" self.dark-days-ahead.withTiles;
+        curses = lib.warnOnInstantiate "'cataclysm.dark-days-ahead.curses ' is now named 'cataclysm.dark-days-ahead'" self.dark-days-ahead;
+      });
 
-      curses = self.attachPkgs self.pkgs (callPackage ./dda/git.nix { });
-    };
-
-    dark-days-ahead-unstable = {
-      tiles = self.attachPkgs self.pkgs (
-        self.darkDaysAheadUnstable.curses.overrideAttrs { hasTiles = false; }
-      );
-
-      curses = self.attachPkgs self.pkgs (callPackage ./dda/git.nix { });
-    };
+    dark-days-ahead-unstable =
+      self.attachPkgs self.pkgs (callPackage ./dda/git.nix { })
+      // (lib.optionalAttrs config.allowAliases {
+        tiles = lib.warnOnInstantiate "'cataclysm.dark-days-ahead-unstable.tiles' is now accessed with the helper 'cataclysm.dark-days-ahead-unstable.withTiles'" self.dark-days-ahead-unstable.withTiles;
+        curses = lib.warnOnInstantiate "'cataclysm.dark-days-ahead-unstable.curses ' is now named 'cataclysm.dark-days-ahead-unstable'" self.dark-days-ahead-unstable;
+      });
 
     mkCataclysm = callPackage ./mkCataclysm.nix { };
     pkgs = callPackage ./pkgs { };
diff --git a/pkgs/games/cataclysm-dda/mkCataclysm.nix b/pkgs/games/cataclysm-dda/mkCataclysm.nix
index 2a5c3fa9373c..f94c6ec836fc 100644
--- a/pkgs/games/cataclysm-dda/mkCataclysm.nix
+++ b/pkgs/games/cataclysm-dda/mkCataclysm.nix
@@ -133,6 +133,12 @@ lib.extendMkDerivation {
       passthru = {
         isTiles = finalAttrs.hasTiles;
         isCurses = !finalAttrs.hasTiles;
+
+        # Creates a derivation with tiles enabled
+        withTiles = finalAttrs.finalPackage.overrideAttrs (old: {
+          pname = old.pname + "-tiles";
+          hasTiles = true;
+        });
       }
       // passthru;
 
