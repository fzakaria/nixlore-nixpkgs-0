From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mate-utils: 1.28.0 -> 1.28.1
Date: Tue, 05 May 2026 15:55:38 +0000
Message-ID: <516924.patch.be79ab6c7825@nixpkgs.nixlore.dev>
In-Reply-To: <516924@nixpkgs.nixlore.dev>
References: <516924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516924/commits/be79ab6c782504ebab6c6a286e8a4ca9ff21eb71
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mate-desktop/mate-utils/compare/v1.28.0...v1.28.1
---
 pkgs/by-name/ma/mate-utils/package.nix | 31 ++++++++++++++++++++------
 1 file changed, 24 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ma/mate-utils/package.nix b/pkgs/by-name/ma/mate-utils/package.nix
index 1dd76a649967..53a4f62c9cdc 100644
--- a/pkgs/by-name/ma/mate-utils/package.nix
+++ b/pkgs/by-name/ma/mate-utils/package.nix
@@ -1,9 +1,12 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
   pkg-config,
+  autoconf-archive,
+  autoreconfHook,
   gettext,
+  gtk-doc,
   itstool,
   glib,
   gtk-layer-shell,
@@ -13,33 +16,43 @@
   libcanberra-gtk3,
   inkscape,
   udisks,
+  mate-common,
   mate-desktop,
   mate-panel,
   hicolor-icon-theme,
   wayland,
   wrapGAppsHook3,
+  yelp-tools,
   gitUpdater,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mate-utils";
-  version = "1.28.0";
+  version = "1.28.1";
   outputs = [
     "out"
     "man"
   ];
 
-  src = fetchurl {
-    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor finalAttrs.version}/mate-utils-${finalAttrs.version}.tar.xz";
-    sha256 = "WESdeg0dkA/wO3jKn36Ywh6X9H/Ca+5/8cYYNPIviNM=";
+  src = fetchFromGitHub {
+    owner = "mate-desktop";
+    repo = "mate-utils";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-0G25g4vpfufbvUYjCRJVBv9r5t/gnkDzWGKTf8N5MFQ=";
   };
 
   nativeBuildInputs = [
+    autoconf-archive
+    autoreconfHook
     pkg-config
     gettext
+    gtk-doc
     itstool
     inkscape
+    mate-common # mate-common.m4 macros
     wrapGAppsHook3
+    yelp-tools
   ];
 
   buildInputs = [
@@ -58,9 +71,14 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     # Workaround undefined version requirements
     # https://github.com/mate-desktop/mate-utils/issues/361
-    substituteInPlace configure \
+    substituteInPlace configure.ac \
       --replace-fail '>= $GTK_LAYER_SHELL_REQUIRED_VERSION' "" \
       --replace-fail '>= $GDK_WAYLAND_REQUIRED_VERSION' ""
+
+    # Do not build gsearchtool help translations
+    # https://github.com/mate-desktop/mate-utils/issues/210
+    substituteInPlace gsearchtool/help/Makefile.am \
+      --replace 'if USE_NLS' 'if FALSE'
   '';
 
   configureFlags = [ "--enable-wayland" ];
@@ -70,7 +88,6 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/mate-utils";
     odd-unstable = true;
     rev-prefix = "v";
   };
