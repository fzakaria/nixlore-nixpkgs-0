From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] modrinth-app: wrap with gsettings-desktop-schemas
Date: Mon, 11 Aug 2025 00:44:53 +0000
Message-ID: <432663.patch.537f5bab3bd0@nixpkgs.nixlore.dev>
In-Reply-To: <432663@nixpkgs.nixlore.dev>
References: <432663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432663/commits/537f5bab3bd0dc4677dfaa46d8a5f21bac9c435e
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes some issues on non-GTK desktops

Co-authored-by: Ludanta Spirito <guardspirit@protonmail.com>
---
 pkgs/by-name/mo/modrinth-app/package.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/modrinth-app/package.nix b/pkgs/by-name/mo/modrinth-app/package.nix
index 65ea5598cb1a..be0442eabfbb 100644
--- a/pkgs/by-name/mo/modrinth-app/package.nix
+++ b/pkgs/by-name/mo/modrinth-app/package.nix
@@ -4,7 +4,9 @@
   addDriverRunpath,
   alsa-lib,
   flite,
+  glib,
   glib-networking,
+  gsettings-desktop-schemas,
   jdk17,
   jdk21,
   jdk8,
@@ -30,9 +32,17 @@ symlinkJoin {
 
   paths = [ modrinth-app-unwrapped ];
 
-  nativeBuildInputs = [ wrapGAppsHook4 ];
+  strictDeps = true;
 
-  buildInputs = [ glib-networking ];
+  nativeBuildInputs = [
+    glib
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    glib-networking
+    gsettings-desktop-schemas
+  ];
 
   runtimeDependencies = lib.optionalString stdenv.hostPlatform.isLinux (
     lib.makeLibraryPath [
@@ -72,6 +82,8 @@ symlinkJoin {
       ''}
     )
 
+    glibPostInstallHook
+    gappsWrapperArgsHook
     wrapGAppsHook
   '';
 
