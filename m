From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/20] cataclysm: Move lib functions to the pkgSet
Date: Fri, 14 Nov 2025 20:45:23 +0000
Message-ID: <461699.patch.5e457b1a2edb@nixpkgs.nixlore.dev>
In-Reply-To: <461699@nixpkgs.nixlore.dev>
References: <461699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461699/commits/5e457b1a2edba400caa12938eb1fa0bbb579d8cc
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/cataclysm-dda/default.nix | 49 ++++++++++++++++++++++++----
 pkgs/games/cataclysm-dda/lib.nix     | 47 --------------------------
 2 files changed, 42 insertions(+), 54 deletions(-)
 delete mode 100644 pkgs/games/cataclysm-dda/lib.nix

diff --git a/pkgs/games/cataclysm-dda/default.nix b/pkgs/games/cataclysm-dda/default.nix
index 83638b556733..5d9b3166219f 100644
--- a/pkgs/games/cataclysm-dda/default.nix
+++ b/pkgs/games/cataclysm-dda/default.nix
@@ -17,13 +17,48 @@ lib.makeScope newScope (
       curses = self.git.tiles.override { tiles = false; };
     };
 
-    inherit (callPackage ./lib.nix { })
-      buildMod
-      buildSoundPack
-      buildTileSet
-      wrapCDDA
-      attachPkgs
-      ;
     pkgs = callPackage ./pkgs { };
+
+    buildMod = callPackage ./builder.nix {
+      type = "mod";
+    };
+    buildSoundPack = callPackage ./builder.nix {
+      type = "soundpack";
+    };
+
+    buildTileSet = callPackage ./builder.nix {
+      type = "tileset";
+    };
+    wrapCDDA = callPackage ./wrapper.nix { };
+
+    # Required to fix `pkgs` and `withMods` attrs after applying `overrideAttrs`.
+    #
+    # Example:
+    #     let
+    #       myBuild = cataclysmDDA.jenkins.latest.tiles.overrideAttrs (_: {
+    #         x = "hello";
+    #       });
+    #
+    #       # This refers to the derivation before overriding! So, `badExample.x` is not accessible.
+    #       badExample = myBuild.withMods (_: []);
+    #
+    #       # `myBuild` is correctly referred by `withMods` and `goodExample.x` is accessible.
+    #       goodExample = let
+    #         inherit (cataclysmDDA) attachPkgs pkgs;
+    #       in
+    #       (attachPkgs pkgs myBuild).withMods (_: []);
+    #     in
+    #     goodExample.x  # returns "hello"
+    attachPkgs =
+      pkgs: super:
+      let
+        new = super.overrideAttrs (old: {
+          passthru = old.passthru // {
+            pkgs = pkgs.override { build = new; };
+            withMods = self.wrapCDDA new;
+          };
+        });
+      in
+      new;
   }
 )
diff --git a/pkgs/games/cataclysm-dda/lib.nix b/pkgs/games/cataclysm-dda/lib.nix
deleted file mode 100644
index aed4a1efd38c..000000000000
--- a/pkgs/games/cataclysm-dda/lib.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{ callPackage }:
-
-rec {
-  buildMod = callPackage ./builder.nix {
-    type = "mod";
-  };
-
-  buildSoundPack = callPackage ./builder.nix {
-    type = "soundpack";
-  };
-
-  buildTileSet = callPackage ./builder.nix {
-    type = "tileset";
-  };
-
-  wrapCDDA = callPackage ./wrapper.nix { };
-
-  # Required to fix `pkgs` and `withMods` attrs after applying `overrideAttrs`.
-  #
-  # Example:
-  #     let
-  #       myBuild = cataclysmDDA.jenkins.latest.tiles.overrideAttrs (_: {
-  #         x = "hello";
-  #       });
-  #
-  #       # This refers to the derivation before overriding! So, `badExample.x` is not accessible.
-  #       badExample = myBuild.withMods (_: []);
-  #
-  #       # `myBuild` is correctly referred by `withMods` and `goodExample.x` is accessible.
-  #       goodExample = let
-  #         inherit (cataclysmDDA) attachPkgs pkgs;
-  #       in
-  #       (attachPkgs pkgs myBuild).withMods (_: []);
-  #     in
-  #     goodExample.x  # returns "hello"
-  attachPkgs =
-    pkgs: super:
-    let
-      self = super.overrideAttrs (old: {
-        passthru = old.passthru // {
-          pkgs = pkgs.override { build = self; };
-          withMods = wrapCDDA self;
-        };
-      });
-    in
-    self;
-}
