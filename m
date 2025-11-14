From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/20] cataclysm.pkgs: Use lib.makeScope for pkgSet
Date: Fri, 14 Nov 2025 20:45:24 +0000
Message-ID: <461699.patch.5d63e2ea6914@nixpkgs.nixlore.dev>
In-Reply-To: <461699@nixpkgs.nixlore.dev>
References: <461699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461699/commits/5d63e2ea69148fbd9a319c27ad8d63fa75e9f0f4
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/cataclysm-dda/pkgs/default.nix | 36 +++++++----------------
 1 file changed, 11 insertions(+), 25 deletions(-)

diff --git a/pkgs/games/cataclysm-dda/pkgs/default.nix b/pkgs/games/cataclysm-dda/pkgs/default.nix
index 3d098d51ea51..7c19705253c7 100644
--- a/pkgs/games/cataclysm-dda/pkgs/default.nix
+++ b/pkgs/games/cataclysm-dda/pkgs/default.nix
@@ -1,34 +1,20 @@
 {
   lib,
-  callPackage,
+  newScope,
   build ? null,
 }:
+lib.makeScope newScope (
+  self:
+  let
+    inherit (self) callPackage;
+  in
+  {
+    mod = { };
 
-let
-  pkgs = {
-    mod = {
-    };
-
-    soundpack = {
-    };
+    soundpack = { };
 
     tileset = {
       UndeadPeople = callPackage ./tilesets/UndeadPeople { };
     };
-  };
-
-  pkgs' = lib.mapAttrs (_: mods: lib.filterAttrs isAvailable mods) pkgs;
-
-  isAvailable =
-    _: mod:
-    if (build == null) then
-      true
-    else if build.isTiles then
-      mod.forTiles or false
-    else if build.isCurses then
-      mod.forCurses or false
-    else
-      false;
-in
-
-lib.makeExtensible (_: pkgs')
+  }
+)
