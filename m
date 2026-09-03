From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] libadwaita: 1.9.3 -> 1.10.beta.1
Date: Thu, 03 Sep 2026 11:49:18 +0000
Message-ID: <559510.patch.5aa24669b9b6@nixpkgs.nixlore.dev>
In-Reply-To: <559510@nixpkgs.nixlore.dev>
References: <559510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559510/commits/5aa24669b9b6203f622366dd8cd366a06ea1ed3d
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/libadwaita/-/compare/1.9.3...1.10.beta.1
---
 pkgs/by-name/li/libadwaita/package.nix | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/li/libadwaita/package.nix b/pkgs/by-name/li/libadwaita/package.nix
index c158da4ee9af..9a056354e547 100644
--- a/pkgs/by-name/li/libadwaita/package.nix
+++ b/pkgs/by-name/li/libadwaita/package.nix
@@ -1,15 +1,16 @@
 {
   lib,
   stdenv,
-  fetchFromGitLab,
+  fetchurl,
   gi-docgen,
+  glibcLocalesUtf8,
   meson,
+  ministream,
   ninja,
   pkg-config,
   sassc,
   vala,
   gobject-introspection,
-  appstream,
   fribidi,
   glib,
   gtk4,
@@ -23,7 +24,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libadwaita";
-  version = "1.9.3";
+  version = "1.10.beta.1";
 
   outputs = [
     "out"
@@ -32,12 +33,9 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   outputBin = "devdoc"; # demo app
 
-  src = fetchFromGitLab {
-    domain = "gitlab.gnome.org";
-    owner = "GNOME";
-    repo = "libadwaita";
-    tag = finalAttrs.version;
-    hash = "sha256-1V3L10YgRnOoJud/lybfSj2AYOY0kRAJdfamJg+S1fo=";
+  src = fetchurl {
+    url = "mirror://gnome/sources/libadwaita/${lib.versions.majorMinor finalAttrs.version}/libadwaita-${finalAttrs.version}.tar.xz";
+    hash = "sha256-rthyFmnYqg1nPmZkivhg0K8fow4+q1Mlko6Rd8skRTQ=";
   };
 
   depsBuildBuild = [
@@ -63,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    appstream
+    ministream
     fribidi
   ];
 
@@ -73,6 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeCheckInputs = [
     adwaita-icon-theme
+    glibcLocalesUtf8
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     xvfb-run
@@ -128,7 +127,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
-    changelog = "https://gitlab.gnome.org/GNOME/libadwaita/-/blob/${finalAttrs.src.tag}/NEWS";
+    changelog = "https://gitlab.gnome.org/GNOME/libadwaita/-/blob/${finalAttrs.version}/NEWS";
     description = "Library to help with developing UI for mobile devices using GTK/GNOME";
     mainProgram = "adwaita-1-demo";
     homepage = "https://gitlab.gnome.org/GNOME/libadwaita";
