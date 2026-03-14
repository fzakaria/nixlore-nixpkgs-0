From: "Joshua Brot" <joshua@jbrot.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtk4: 4.20.3 -> 4.22.0
Date: Sat, 14 Mar 2026 00:52:29 +0000
Message-ID: <499721.patch.862e73a20086@nixpkgs.nixlore.dev>
In-Reply-To: <499721@nixpkgs.nixlore.dev>
References: <499721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499721/commits/862e73a20086ccb7592a3b823ef6ed4702a92261
X-GitHub-Login: jbrot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Drop upstreamed 32-bit patch (per TODO comment)
- Add shared-mime-info to nativeBuildInputs (new build-time dependency)

Changelog: https://gitlab.gnome.org/GNOME/gtk/-/raw/4.22.0/NEWS
---
 pkgs/by-name/gt/gtk4/package.nix | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/gt/gtk4/package.nix b/pkgs/by-name/gt/gtk4/package.nix
index 1c4f88ccb9f5..7dfd95e63003 100644
--- a/pkgs/by-name/gt/gtk4/package.nix
+++ b/pkgs/by-name/gt/gtk4/package.nix
@@ -4,7 +4,6 @@
   buildPackages,
   replaceVars,
   fetchurl,
-  fetchpatch,
   pkg-config,
   docutils,
   gettext,
@@ -77,7 +76,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gtk4";
-  version = "4.20.3";
+  version = "4.22.0";
 
   outputs = [
     "out"
@@ -93,15 +92,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/gtk/${lib.versions.majorMinor finalAttrs.version}/gtk-${finalAttrs.version}.tar.xz";
-    hash = "sha256-KHPykDCIpmxxFz6i7YX/riZqZrlyw6SEK7svbxh+wVM=";
+    hash = "sha256-7TkyRp09iR31NFHyzSg4CvdnP3NqpEO7Pdp620CZTx4=";
   };
 
-  # TODO: make it unconditional on rebuild, drop on version >= 4.20.4
-  patches = lib.optional stdenv.hostPlatform.is32bit (fetchpatch {
-    url = "https://gitlab.gnome.org/GNOME/gtk/-/commit/3b7ed49f26700c65fa9c6f41cf40d4fd5f921756.diff";
-    hash = "sha256-P6cE7fnR5W+H0EWQWJ3hYSu4MwMygPIfS6e0IiXlQv8=";
-  });
-
   depsBuildBuild = [
     pkg-config
   ];
@@ -118,6 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
     sassc
     gi-docgen
     libxml2 # for xmllint
+    shared-mime-info # for update-mime-database
   ]
   ++ lib.optionals (compileSchemas && !stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
     mesonEmulatorHook
