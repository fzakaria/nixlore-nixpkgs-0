From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_5/5]_libcloudproviders:_0.3.6_=E2=86=92_0.4.0?=
Date: Tue, 27 Jan 2026 08:53:21 +0000
Message-ID: <484316.patch.808164c10c73@nixpkgs.nixlore.dev>
In-Reply-To: <484316@nixpkgs.nixlore.dev>
References: <484316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484316/commits/808164c10c7308624b2505b791c535542f98c0d5
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/libcloudproviders/-/compare/0.3.6...0.4.0
---
 pkgs/by-name/li/libcloudproviders/package.nix | 26 +++++++++++++------
 1 file changed, 18 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/li/libcloudproviders/package.nix b/pkgs/by-name/li/libcloudproviders/package.nix
index ff18b38d237a..352e77bd3c79 100644
--- a/pkgs/by-name/li/libcloudproviders/package.nix
+++ b/pkgs/by-name/li/libcloudproviders/package.nix
@@ -7,8 +7,7 @@
   pkg-config,
   gobject-introspection,
   vala,
-  gtk-doc,
-  docbook_xsl,
+  gi-docgen,
   glib,
   mesonEmulatorHook,
   gnome,
@@ -18,11 +17,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libcloudproviders";
-  version = "0.3.6";
+  version = "0.4.0";
 
   src = fetchurl {
     url = "mirror://gnome/sources/libcloudproviders/${lib.versions.majorMinor finalAttrs.version}/libcloudproviders-${finalAttrs.version}.tar.xz";
-    hash = "sha256-O3URCzpP3vTFxaRA5IcB/gVNKuBh0VbIkTa7W6BedLc=";
+    hash = "sha256-JHsijRAnsmg4aOfXCA04aTpFfpCKrdDBGdUt5Zo5gGQ=";
   };
 
   outputs = [
@@ -32,24 +31,35 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   mesonFlags = [
-    "-Denable-gtk-doc=true"
+    "-Ddocumentation=true"
   ];
 
   strictDeps = true;
+
+  depsBuildBuild = [
+    pkg-config
+  ];
+
   nativeBuildInputs = [
     meson
     ninja
     pkg-config
     gobject-introspection
     vala
-    gtk-doc
-    docbook_xsl
+    gi-docgen
   ]
   ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
     mesonEmulatorHook
   ];
 
-  buildInputs = [ glib ];
+  buildInputs = [
+    glib
+  ];
+
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
 
   passthru = {
     updateScript = gnome.updateScript {
