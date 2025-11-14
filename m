From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/20] cataclysm._tests: init
Date: Fri, 14 Nov 2025 20:45:37 +0000
Message-ID: <461699.patch.67e8d5401327@nixpkgs.nixlore.dev>
In-Reply-To: <461699@nixpkgs.nixlore.dev>
References: <461699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461699/commits/67e8d5401327c531676d87a46aaafe630ffef732
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/cataclysm-dda/default.nix |  2 ++
 pkgs/games/cataclysm-dda/tests.nix   | 24 ++++++++++++++++++++++++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/games/cataclysm-dda/tests.nix

diff --git a/pkgs/games/cataclysm-dda/default.nix b/pkgs/games/cataclysm-dda/default.nix
index a450de4a1026..4b183142d9bd 100644
--- a/pkgs/games/cataclysm-dda/default.nix
+++ b/pkgs/games/cataclysm-dda/default.nix
@@ -32,6 +32,8 @@ lib.makeScope newScope (
     mkCataclysm = callPackage ./mkCataclysm.nix { };
     wrapCDDA = _: throw "'cataclysm.wrapCDDA' should be accessed via 'cataclysm.$GAME.withMods'";
     pkgs = callPackage ./pkgs { };
+
+    _tests = callPackage ./tests.nix { };
   }
   // lib.optionalAttrs config.allowAliases {
     buildMod = lib.warn "'cataclysm.buildMod' has been moved to 'cataclysm.pkgs.buildMod'" self.pkgs.buildMod;
diff --git a/pkgs/games/cataclysm-dda/tests.nix b/pkgs/games/cataclysm-dda/tests.nix
new file mode 100644
index 000000000000..bcc2a15d0070
--- /dev/null
+++ b/pkgs/games/cataclysm-dda/tests.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  dark-days-ahead,
+  dark-days-ahead-unstable,
+  bright-nights,
+  the-last-generation,
+}:
+# Test building the various games in different
+# permutations
+let
+  testGame = game: {
+    "${game.pname}-base" = game;
+    "${game.pname}-tiles" = game.withTiles;
+    "${game.pname}-mods" = game.withTiles.withMods (p: [ p.tileSets.undead-people ]);
+  };
+in
+lib.mergeAttrsList (
+  lib.map testGame [
+    dark-days-ahead
+    dark-days-ahead-unstable
+    bright-nights
+    the-last-generation
+  ]
+)
