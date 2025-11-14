From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/20] cataclysm: Use lib.makeScope for pkgSet
Date: Fri, 14 Nov 2025 20:45:22 +0000
Message-ID: <461699.patch.f57ca9a7448a@nixpkgs.nixlore.dev>
In-Reply-To: <461699@nixpkgs.nixlore.dev>
References: <461699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461699/commits/f57ca9a7448a768cfd895a592dee024c191a9a88
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/cataclysm-dda/default.nix | 58 +++++++++++-----------------
 1 file changed, 23 insertions(+), 35 deletions(-)

diff --git a/pkgs/games/cataclysm-dda/default.nix b/pkgs/games/cataclysm-dda/default.nix
index a02d46020b55..83638b556733 100644
--- a/pkgs/games/cataclysm-dda/default.nix
+++ b/pkgs/games/cataclysm-dda/default.nix
@@ -1,41 +1,29 @@
-{ newScope }:
-
-let
-  callPackage = newScope self;
-
-  stable = rec {
-    tiles = callPackage ./dda/stable.nix { };
-
-    curses = tiles.override { tiles = false; };
-  };
-
-  git = rec {
-    tiles = callPackage ./dda/git.nix { };
-
-    curses = tiles.override { tiles = false; };
-  };
-
-  lib = callPackage ./lib.nix { };
-
-  pkgs = callPackage ./pkgs { };
-
-  self = {
-    inherit
-      callPackage
-      stable
-      git
-      ;
-
-    inherit (lib)
+{ lib, newScope }:
+lib.makeScope newScope (
+  self:
+  let
+    inherit (self) callPackage;
+  in
+  {
+    stable = {
+      tiles = callPackage ./dda/stable.nix { };
+
+      curses = self.stable.tiles.override { tiles = false; };
+    };
+
+    git = {
+      tiles = callPackage ./dda/git.nix { };
+
+      curses = self.git.tiles.override { tiles = false; };
+    };
+
+    inherit (callPackage ./lib.nix { })
       buildMod
       buildSoundPack
       buildTileSet
       wrapCDDA
       attachPkgs
       ;
-
-    inherit pkgs;
-  };
-in
-
-self
+    pkgs = callPackage ./pkgs { };
+  }
+)
