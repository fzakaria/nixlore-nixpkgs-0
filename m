From: "novenary" <novenary@kwak.zip>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] factorio: make versions overriding more ergonomic
Date: Mon, 17 Aug 2026 20:39:45 +0000
Message-ID: <553707.patch.33e59a88b228@nixpkgs.nixlore.dev>
In-Reply-To: <553707@nixpkgs.nixlore.dev>
References: <553707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553707/commits/33e59a88b228cbbf9854e51db3c1b110e80bda80
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- accept versions in imported attrset form (prioritised)
- expose versions and versionsJson in passthru
---
 pkgs/by-name/fa/factorio/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fa/factorio/package.nix b/pkgs/by-name/fa/factorio/package.nix
index 8ebb23e358e1..ce6451c8c423 100644
--- a/pkgs/by-name/fa/factorio/package.nix
+++ b/pkgs/by-name/fa/factorio/package.nix
@@ -21,7 +21,8 @@
   wayland,
 
   mods-dat ? null,
-  versionsJson ? ./versions.json,
+  versions ? null,
+  versionsJson ? null,
   username ? "",
   token ? "", # get/reset token at https://factorio.com/profile
   experimental ? false, # true means to always use the latest branch
@@ -36,7 +37,7 @@ assert
 
 let
 
-  inherit (lib) importJSON;
+  inherit (lib) defaultTo importJSON;
 
   mods = args.mods or [ ];
 
@@ -94,7 +95,8 @@ let
 
   # NB `experimental` directs us to take the latest build, regardless of its branch;
   # hence the (stable, experimental) pairs may sometimes refer to the same distributable.
-  versions = importJSON versionsJson;
+  versionsJson = defaultTo ./versions.json args.versionsJson or null;
+  versions = defaultTo (importJSON versionsJson) args.versions or null;
   binDists = makeBinDists versions;
 
   actual =
@@ -212,7 +214,10 @@ let
         $out/bin/factorio
     '';
 
-    passthru.updateScript = ./update.py;
+    passthru = {
+      updateScript = ./update.py;
+      inherit versionsJson versions;
+    };
 
     meta = {
       description = "Game in which you build and maintain factories";
