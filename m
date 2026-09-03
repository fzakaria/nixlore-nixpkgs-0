From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] libglycin: 2.1.5 -> 2.2.beta.1
Date: Thu, 03 Sep 2026 11:49:22 +0000
Message-ID: <559510.patch.b477267f27b6@nixpkgs.nixlore.dev>
In-Reply-To: <559510@nixpkgs.nixlore.dev>
References: <559510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559510/commits/b477267f27b6cf0e194ec17cbd4c548ce7c90e1d
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/glycin/-/compare/2.1.5...2.2.beta.1
---
 pkgs/by-name/gl/glycin-loaders/package.nix |  9 +++------
 pkgs/by-name/li/libglycin-gtk4/package.nix | 12 ++++--------
 pkgs/by-name/li/libglycin/package.nix      | 18 +++++++-----------
 3 files changed, 14 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/gl/glycin-loaders/package.nix b/pkgs/by-name/gl/glycin-loaders/package.nix
index bb6e645bb5f1..f1c4feba809f 100644
--- a/pkgs/by-name/gl/glycin-loaders/package.nix
+++ b/pkgs/by-name/gl/glycin-loaders/package.nix
@@ -7,7 +7,6 @@
   glib,
   gtk4,
   libglycin,
-  lcms2,
   libheif,
   libjxl,
   librsvg,
@@ -67,7 +66,6 @@ stdenv.mkDerivation (finalAttrs: {
   checkInputs = [
     glib
     gtk4
-    lcms2
   ];
 
   mesonFlags = [
@@ -85,8 +83,9 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   postPatch = ''
-    substituteInPlace glycin-loaders/meson.build \
-      --replace-fail "cargo_target_dir / rust_target / loader," "cargo_target_dir / '${stdenv.hostPlatform.rust.cargoShortTarget}' / rust_target / loader,"
+    substituteInPlace meson.build --replace-fail \
+      "meson.get_external_property('rust_target')" \
+      "'${stdenv.hostPlatform.rust.cargoShortTarget}'"
   ''
   + lib.optionalString finalAttrs.finalPackage.doCheck ''
     chmod +x build-aux/setup-integration-test.py
@@ -108,8 +107,6 @@ stdenv.mkDerivation (finalAttrs: {
     rm -r $out/share/thumbnailers
   '';
 
-  env.CARGO_BUILD_TARGET = stdenv.hostPlatform.rust.rustcTargetSpec;
-
   passthru = {
     inherit enabledLoaders;
 
diff --git a/pkgs/by-name/li/libglycin-gtk4/package.nix b/pkgs/by-name/li/libglycin-gtk4/package.nix
index b5181f595b22..fbf4c7170f12 100644
--- a/pkgs/by-name/li/libglycin-gtk4/package.nix
+++ b/pkgs/by-name/li/libglycin-gtk4/package.nix
@@ -7,7 +7,6 @@
   glib,
   gobject-introspection,
   gtk4,
-  lcms2,
   libglycin,
   libseccomp,
   meson,
@@ -53,7 +52,6 @@ stdenv.mkDerivation (finalAttrs: {
     fontconfig
     glib
     libseccomp
-    lcms2
     gtk4
   ];
 
@@ -63,7 +61,6 @@ stdenv.mkDerivation (finalAttrs: {
     # TODO: these should not be required by .pc file
     fontconfig
     libseccomp
-    lcms2
   ];
 
   mesonFlags = [
@@ -79,9 +76,10 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     patchShebangs \
       build-aux/crates-version.py
-    substituteInPlace libglycin/meson.build --replace-fail \
-      "cargo_output = cargo_target_dir / rust_target" \
-      "cargo_output = cargo_target_dir / '${stdenv.hostPlatform.rust.cargoShortTarget}' / rust_target"
+
+    substituteInPlace meson.build --replace-fail \
+      "meson.get_external_property('rust_target')" \
+      "'${stdenv.hostPlatform.rust.cargoShortTarget}'"
   '';
 
   postFixup = ''
@@ -89,8 +87,6 @@ stdenv.mkDerivation (finalAttrs: {
     moveToOutput "share/doc" "$devdoc"
   '';
 
-  env.CARGO_BUILD_TARGET = stdenv.hostPlatform.rust.rustcTargetSpec;
-
   strictDeps = true;
 
   meta = {
diff --git a/pkgs/by-name/li/libglycin/package.nix b/pkgs/by-name/li/libglycin/package.nix
index d8cb4a7d5938..da3f918ac3f6 100644
--- a/pkgs/by-name/li/libglycin/package.nix
+++ b/pkgs/by-name/li/libglycin/package.nix
@@ -19,7 +19,6 @@
   libglycin-gtk4,
   fontconfig,
   libseccomp,
-  lcms2,
   gnome,
   replaceVars,
   bubblewrap,
@@ -32,7 +31,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "libglycin";
-  version = "2.1.5";
+  version = "2.2.beta.1";
 
   outputs = [
     "out"
@@ -44,12 +43,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/glycin/${lib.versions.majorMinor finalAttrs.version}/glycin-${finalAttrs.version}.tar.xz";
-    hash = "sha256-bAl1fukGMwpgtnBXU6pWvKAHrSGblebjU3UQ1BvDQcg=";
+    hash = "sha256-cp4nQEYOE7F8CotGrKDACEmTJdi66G3g/l54RuMyjeE=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-6vCucnT3xPWSm3TSi3WzgJdiiBFHvGMpab4d53OfThg=";
+    hash = "sha256-zL0kQtajGiic2/3CZ85FOGFW0dZ9MpSd31QglVT6fOU=";
   };
 
   nativeBuildInputs = [
@@ -71,7 +70,6 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     fontconfig
     libseccomp
-    lcms2
   ];
 
   propagatedBuildInputs = [
@@ -79,7 +77,6 @@ stdenv.mkDerivation (finalAttrs: {
     # TODO: these should not be required by .pc file
     fontconfig
     libseccomp
-    lcms2
   ];
 
   mesonFlags = [
@@ -95,9 +92,10 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     patchShebangs \
       build-aux/crates-version.py
-    substituteInPlace libglycin/meson.build --replace-fail \
-      "cargo_output = cargo_target_dir / rust_target" \
-      "cargo_output = cargo_target_dir / '${stdenv.hostPlatform.rust.cargoShortTarget}' / rust_target"
+
+    substituteInPlace meson.build --replace-fail \
+      "meson.get_external_property('rust_target')" \
+      "'${stdenv.hostPlatform.rust.cargoShortTarget}'"
   '';
 
   postFixup = ''
@@ -105,8 +103,6 @@ stdenv.mkDerivation (finalAttrs: {
     moveToOutput "share/doc" "$devdoc"
   '';
 
-  env.CARGO_BUILD_TARGET = stdenv.hostPlatform.rust.rustcTargetSpec;
-
   strictDeps = true;
 
   passthru = {
