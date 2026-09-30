From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] yaru: 25.10.3 -> 26.10.3
Date: Wed, 30 Sep 2026 03:20:38 +0000
Message-ID: <568480.patch.5ea8965a207c@nixpkgs.nixlore.dev>
In-Reply-To: <568480@nixpkgs.nixlore.dev>
References: <568480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568480/commits/5ea8965a207c7c772e4cf1a930cb0d985393ef56
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/ya/yaru-theme/package.nix | 25 ++++++++++++++-----------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ya/yaru-theme/package.nix b/pkgs/by-name/ya/yaru-theme/package.nix
index a3427391d77f..9942d479a118 100644
--- a/pkgs/by-name/ya/yaru-theme/package.nix
+++ b/pkgs/by-name/ya/yaru-theme/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchFromGitHub,
   meson,
   sassc,
@@ -9,22 +9,25 @@
   ninja,
   python3,
   gtk3,
-  gnome-themes-extra,
+  nix-update-script,
   humanity-icon-theme,
   hicolor-icon-theme,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "yaru";
-  version = "25.10.3";
+  version = "26.10.3";
 
   src = fetchFromGitHub {
     owner = "ubuntu";
     repo = "yaru";
-    rev = finalAttrs.version;
-    hash = "sha256-3cSVPObfmr62S6yTD2c8AO3s7lxb9KFVuYSydTIJ1jE=";
+    tag = finalAttrs.version;
+    hash = "sha256-E8CYl0i9/UzlwhnmBl8IDDeAoB9AxOWAbOnPm2HOcz0=";
   };
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   nativeBuildInputs = [
     meson
     sassc
@@ -32,10 +35,8 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     ninja
     python3
-  ];
-  buildInputs = [
-    gtk3
-    gnome-themes-extra
+    gtk3 # for gtk-update-icon-cache
+    hicolor-icon-theme # its setup hook symlinks inherited parent icon themes
   ];
   propagatedBuildInputs = [
     humanity-icon-theme
@@ -46,6 +47,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = "patchShebangs .";
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Ubuntu community theme 'yaru' - default Ubuntu theme since 18.10";
     homepage = "https://github.com/ubuntu/yaru";
@@ -55,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
       lgpl21Only
       lgpl3Only
     ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [
       mershl
       moni
