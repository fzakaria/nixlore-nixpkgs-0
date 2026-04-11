From: "Baum" <sometree@sometree.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtk4: 4.20.3 -> 4.22.1
Date: Sat, 11 Apr 2026 15:52:06 +0000
Message-ID: <509010.patch.38e8277a270c@nixpkgs.nixlore.dev>
In-Reply-To: <509010@nixpkgs.nixlore.dev>
References: <509010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509010/commits/38e8277a270cb30baadd1cab4cc27281ccd2b6cf
X-GitHub-Login: sometreee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gtk4/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gt/gtk4/package.nix b/pkgs/by-name/gt/gtk4/package.nix
index 1c4f88ccb9f5..c9684bb67e53 100644
--- a/pkgs/by-name/gt/gtk4/package.nix
+++ b/pkgs/by-name/gt/gtk4/package.nix
@@ -65,19 +65,15 @@
   testers,
   darwinMinVersionHook,
 }:
-
 let
-
   gtkCleanImmodulesCache = replaceVars ./hooks/clean-immodules-cache.sh {
     gtk_module_path = "gtk-4.0";
     gtk_binary_version = "4.0.0";
   };
-
 in
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "gtk4";
-  version = "4.20.3";
+  version = "4.22.1";
 
   outputs = [
     "out"
@@ -93,7 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/gtk/${lib.versions.majorMinor finalAttrs.version}/gtk-${finalAttrs.version}.tar.xz";
-    hash = "sha256-KHPykDCIpmxxFz6i7YX/riZqZrlyw6SEK7svbxh+wVM=";
+    hash = "sha256-zXtanEESfab7MhxahCrXPGLmmW+c4/GWDKUJ9lWdVfw=";
   };
 
   # TODO: make it unconditional on rebuild, drop on version >= 4.20.4
@@ -115,6 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
     pkg-config
     python3
+    shared-mime-info
     sassc
     gi-docgen
     libxml2 # for xmllint
