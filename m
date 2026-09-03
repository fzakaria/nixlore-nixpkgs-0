From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] gtksourceview5: 5.20.0 -> 5.21.0
Date: Thu, 03 Sep 2026 11:49:16 +0000
Message-ID: <559510.patch.7002eaf084fc@nixpkgs.nixlore.dev>
In-Reply-To: <559510@nixpkgs.nixlore.dev>
References: <559510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559510/commits/7002eaf084fcd8f7c9878472374d06dc58d1d69b
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gtksourceview/-/compare/5.20.0...5.21.0
---
 pkgs/development/libraries/gtksourceview/5.x.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gtksourceview/5.x.nix b/pkgs/development/libraries/gtksourceview/5.x.nix
index fd60f48350d7..2ac477e972da 100644
--- a/pkgs/development/libraries/gtksourceview/5.x.nix
+++ b/pkgs/development/libraries/gtksourceview/5.x.nix
@@ -20,12 +20,13 @@
   dbus,
   xvfb-run,
   shared-mime-info,
+  glibcLocalesUtf8,
   testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gtksourceview";
-  version = "5.20.0";
+  version = "5.21.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -38,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/gtksourceview/${lib.versions.majorMinor finalAttrs.version}/gtksourceview-${finalAttrs.version}.tar.xz";
-    hash = "sha256-44vNI/UrhurfD+TYveaY46jKECMiuLTPGlGsKUpEjBs=";
+    hash = "sha256-ZffOnS7Gg8b/myelDZCfOr72X3QtEQEeG4+LhIyt8Pc=";
   };
 
   patches = [
@@ -79,6 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeCheckInputs = [
     xvfb-run
     dbus
+    glibcLocalesUtf8
   ];
 
   mesonFlags = [
