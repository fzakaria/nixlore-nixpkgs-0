From: "MithicSpirit" <rpc01234@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] zathuraPkgs.zathura_core: 2026.05.20 -> 2026.07.18
Date: Mon, 28 Sep 2026 21:17:32 +0000
Message-ID: <568026.patch.371a9276524b@nixpkgs.nixlore.dev>
In-Reply-To: <568026@nixpkgs.nixlore.dev>
References: <568026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568026/commits/371a9276524b60488092eed386fd6e1c7f1a39e9
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- gtk3 -> gtk4
- xxhash for hashing
- meson option "tests" removed upstream
- checks require xvfb-run and weston
---
 .../misc/zathura/core/default.nix             | 24 ++++++++++++-------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/misc/zathura/core/default.nix b/pkgs/applications/misc/zathura/core/default.nix
index 858ad36cee8c..6281768f7781 100644
--- a/pkgs/applications/misc/zathura/core/default.nix
+++ b/pkgs/applications/misc/zathura/core/default.nix
@@ -4,20 +4,21 @@
   fetchFromGitHub,
   meson,
   ninja,
-  wrapGAppsHook3,
+  wrapGAppsHook4,
   pkg-config,
   gitUpdater,
   appstream-glib,
   json-glib,
   desktop-file-utils,
   python3,
-  gtk3,
+  gtk4,
   girara,
   gettext,
   gnome,
   libheif,
   libjxl,
   libxml2,
+  xxhash,
   check,
   sqlite,
   glib,
@@ -28,12 +29,14 @@
   librsvg,
   gtk-mac-integration,
   webp-pixbuf-loader,
+  xvfb-run,
+  weston,
   versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zathura";
-  version = "2026.05.20";
+  version = "2026.07.18";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -42,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "pwmt";
     repo = "zathura";
     tag = finalAttrs.version;
-    hash = "sha256-ChrIJKPVukkW6d/grGcMJ6sZ9sctIOmyJv6TAehh1T8=";
+    hash = "sha256-LngYOW1dNR+x/4Yh1W07dTxidqK0FOvJOl2RRecchvE=";
   };
 
   outputs = [
@@ -58,11 +61,8 @@ stdenv.mkDerivation (finalAttrs: {
     "-Dmanpages=enabled"
     "-Dconvert-icon=enabled"
     "-Dsynctex=enabled"
-    "-Dtests=disabled"
     # by default, zathura searches for zathurarc under $out/etc
     "-Dsysconfdir=/etc"
-    # Make sure tests are enabled for doCheck
-    # (lib.mesonEnable "tests" finalAttrs.finalPackage.doCheck)
     (lib.mesonEnable "seccomp" stdenv.hostPlatform.isLinux)
     (lib.mesonEnable "landlock" stdenv.hostPlatform.isLinux)
   ];
@@ -74,13 +74,13 @@ stdenv.mkDerivation (finalAttrs: {
     desktop-file-utils
     python3.pythonOnBuildForHost.pkgs.sphinx
     gettext
-    wrapGAppsHook3
+    wrapGAppsHook4
     libxml2
     appstream-glib
   ];
 
   buildInputs = [
-    gtk3
+    gtk4
     girara
     libintl
     sqlite
@@ -90,6 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
     check
     json-glib
     texlive.bin.core
+    xxhash
   ]
   ++ lib.optional stdenv.hostPlatform.isLinux libseccomp
   ++ lib.optional stdenv.hostPlatform.isDarwin gtk-mac-integration;
@@ -106,6 +107,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = !stdenv.hostPlatform.isDarwin;
 
+  nativeCheckInputs = [
+    xvfb-run
+    weston
+  ];
+
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
