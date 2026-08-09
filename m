From: =?utf-8?q?Marco_K=C3=B6pcke?= <marco.koepcke@tudock.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] spice-gtk: 0.42 -> 0.43
Date: Sun, 09 Aug 2026 15:12:27 +0000
Message-ID: <550821.patch.8c5eae41b469@nixpkgs.nixlore.dev>
In-Reply-To: <550821@nixpkgs.nixlore.dev>
References: <550821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550821/commits/8c5eae41b46911dd877f337b95c57d1d0361784a
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spice-gtk/package.nix | 39 +++++++++++++++++----------
 1 file changed, 25 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/sp/spice-gtk/package.nix b/pkgs/by-name/sp/spice-gtk/package.nix
index caa65e8c6c71..1c1247b352ca 100644
--- a/pkgs/by-name/sp/spice-gtk/package.nix
+++ b/pkgs/by-name/sp/spice-gtk/package.nix
@@ -1,15 +1,15 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitLab,
   acl,
+  buildPackages,
   cyrus_sasl,
-  docbook_xsl,
   libepoxy,
   gettext,
+  gi-docgen,
   gobject-introspection,
   gst_all_1,
-  gtk-doc,
   gtk3,
   hwdata,
   json-glib,
@@ -38,6 +38,9 @@
   wayland-scanner,
   zlib,
   wrapGAppsHook3,
+  withIntrospection ?
+    lib.meta.availableOn stdenv.hostPlatform gobject-introspection
+    && stdenv.hostPlatform.emulatorAvailable buildPackages,
   withPolkit ? stdenv.hostPlatform.isLinux,
 }:
 
@@ -64,37 +67,39 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "spice-gtk";
-  version = "0.42";
+  version = "0.43";
 
   outputs = [
     "out"
     "dev"
-    "devdoc"
     "man"
   ];
 
-  src = fetchurl {
-    url = "https://www.spice-space.org/download/gtk/spice-gtk-${finalAttrs.version}.tar.xz";
-    sha256 = "sha256-k4ARfxgRrR+qGBLLZgJHm2KQ1KDYzEQtREJ/f2wOelg=";
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    owner = "spice";
+    repo = "spice-gtk";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-e0B3shnXDwKMPvy1nyz/iNPPRGJbnygh0bqIufq/93g=";
+    fetchSubmodules = true;
   };
+  # Required since we strip .git
+  postUnpack = ''
+    echo "${finalAttrs.version}" > source/.tarball-version
+  '';
 
   depsBuildBuild = [
     pkg-config
   ];
 
   nativeBuildInputs = [
-    docbook_xsl
     gettext
-    gobject-introspection
-    gtk-doc
     meson
     ninja
     perl
     pkg-config
     python3
     python3.pkgs.pyparsing
-    python3.pkgs.six
-    vala
     wrapGAppsHook3
   ]
   ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
@@ -102,6 +107,11 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     wayland-scanner
+  ]
+  ++ lib.optionals withIntrospection [
+    gi-docgen
+    gobject-introspection
+    vala
   ];
 
   buildInputs = [
@@ -122,7 +132,6 @@ stdenv.mkDerivation (finalAttrs: {
     pixman
     spice-protocol
     usbredir
-    vala
     zlib
   ]
   ++ lib.optionals withPolkit [
@@ -140,6 +149,8 @@ stdenv.mkDerivation (finalAttrs: {
   mesonFlags = [
     "-Dusb-acl-helper-dir=${placeholder "out"}/bin"
     "-Dusb-ids-path=${hwdata}/share/hwdata/usb.ids"
+    (lib.mesonEnable "introspection" withIntrospection)
+    (lib.mesonEnable "vapi" withIntrospection)
   ]
   ++ lib.optionals (!withPolkit) [
     "-Dpolkit=disabled"
