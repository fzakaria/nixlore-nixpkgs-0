From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_090/100]_Revert_"gexiv2:_0.14.6_=E2=86=92_0.15.2"?=
Date: Sat, 04 Oct 2025 22:30:14 +0000
Message-ID: <448659.patch.ae4bd9b6ec6f@nixpkgs.nixlore.dev>
In-Reply-To: <448659@nixpkgs.nixlore.dev>
References: <448659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448659/commits/ae4bd9b6ec6fdea543180cebcdacd477b019fd6c
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 3993f943cc2a62a28453a80220bf03cca90b348d.
---
 pkgs/by-name/ge/gexiv2/package.nix | 29 ++++++++++++++---------------
 1 file changed, 14 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ge/gexiv2/package.nix b/pkgs/by-name/ge/gexiv2/package.nix
index 96305b1bcc76..ce21a32f7c62 100644
--- a/pkgs/by-name/ge/gexiv2/package.nix
+++ b/pkgs/by-name/ge/gexiv2/package.nix
@@ -11,13 +11,15 @@
   gnome,
   gobject-introspection,
   vala,
-  gi-docgen,
+  gtk-doc,
+  docbook-xsl-nons,
+  docbook_xml_dtd_43,
   python3,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+stdenv.mkDerivation rec {
   pname = "gexiv2";
-  version = "0.15.2";
+  version = "0.14.6";
 
   outputs = [
     "out"
@@ -26,8 +28,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   src = fetchurl {
-    url = "mirror://gnome/sources/gexiv2/${lib.versions.majorMinor finalAttrs.version}/gexiv2-${finalAttrs.version}.tar.xz";
-    sha256 = "o6JSMNzPjFilTEw8ZLkm/pSMI9w5ENN/+yaKYwXl+6w=";
+    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
+    sha256 = "YGwoqq57Hz71yOq+Xn3/18WhyGbSW3Zx+4R/4oenK4s=";
   };
 
   nativeBuildInputs = [
@@ -36,7 +38,9 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     gobject-introspection
     vala
-    gi-docgen
+    gtk-doc
+    docbook-xsl-nons
+    docbook_xml_dtd_43
     (python3.pythonOnBuildForHost.withPackages (ps: [ ps.pygobject3 ]))
   ]
   ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
@@ -60,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   preCheck =
     let
-      libSuffix = if stdenv.hostPlatform.isDarwin then "4.dylib" else "so.4";
+      libSuffix = if stdenv.hostPlatform.isDarwin then "2.dylib" else "so.2";
     in
     ''
       # Our gobject-introspection patches make the shared library paths absolute
@@ -68,17 +72,12 @@ stdenv.mkDerivation (finalAttrs: {
       # though, so we need to replace the absolute path with a local one during build.
       # We are using a symlink that will be overridden during installation.
       mkdir -p $out/lib
-      ln -s $PWD/gexiv2/libgexiv2-0.16.${libSuffix} $out/lib/libgexiv2-0.16.${libSuffix}
+      ln -s $PWD/gexiv2/libgexiv2.${libSuffix} $out/lib/libgexiv2.${libSuffix}
     '';
 
-  postFixup = ''
-    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
-    moveToOutput "share/doc" "$devdoc"
-  '';
-
   passthru = {
     updateScript = gnome.updateScript {
-      packageName = "gexiv2";
+      packageName = pname;
       versionPolicy = "odd-unstable";
     };
   };
@@ -90,4 +89,4 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = platforms.unix;
     teams = [ teams.gnome ];
   };
-})
+}
