From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] slobdict: 1.0.0 -> 1.2.0
Date: Wed, 18 Mar 2026 08:02:09 +0000
Message-ID: <500953.patch.24fcf3fbe23c@nixpkgs.nixlore.dev>
In-Reply-To: <500953@nixpkgs.nixlore.dev>
References: <500953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500953/commits/24fcf3fbe23cce1ea7b75b2c507ecc599ab97268
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slobdict/package.nix | 26 ++++++++++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sl/slobdict/package.nix b/pkgs/by-name/sl/slobdict/package.nix
index 50aa85b78213..3bd9099dea35 100644
--- a/pkgs/by-name/sl/slobdict/package.nix
+++ b/pkgs/by-name/sl/slobdict/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   blueprint-compiler,
   meson,
   ninja,
@@ -17,7 +18,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "slobdict";
-  version = "1.0.0";
+  version = "1.2.0";
 
   pyproject = false; # built with meson
 
@@ -25,11 +26,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "MuntashirAkon";
     repo = "SlobDict";
     tag = finalAttrs.version;
-    hash = "sha256-V6EmEpxUMZUN9lHSNs4nZBZI2QNxUUWWODukm01lYxY=";
+    hash = "sha256-4u0VqaPDpyflWkN119IOVqKxpsskou3ou1dqpuRSaHI=";
   };
 
   nativeBuildInputs = [
     blueprint-compiler
+    glib
     gobject-introspection
     meson
     ninja
@@ -62,13 +64,28 @@ python3Packages.buildPythonApplication (finalAttrs: {
     pymorphy3
     # python-romkan-ng not packaged
     xxhash
+
+    # Deps for cli mode
+    pygments
+    rich
+    premailer
+    cssutils
+    markdownify
   ];
 
   # Prevent double wrapping, let the Python wrapper use the args in preFixup.
   dontWrapGApps = true;
 
+  postBuild = ''
+    glib-compile-schemas --strict ../gnome-extension/slobdict@muntashir.dev/schemas
+  '';
+
   postInstall = ''
     chmod +x $out/bin/slobdict
+
+    mkdir -p $out/share/gnome-shell/extensions/slobdict@muntashir.dev
+    cp -r ../gnome-extension/slobdict@muntashir.dev/schemas $out/share/gnome-shell/extensions/slobdict@muntashir.dev
+    cp ../gnome-extension/slobdict@muntashir.dev/{extension.js,metadata.json} $out/share/gnome-shell/extensions/slobdict@muntashir.dev
   '';
 
   preFixup = ''
@@ -77,6 +94,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   strictDeps = true;
 
+  passthru = {
+    extensionPortalSlug = "slobdict";
+    extensionUuid = "slobdict@muntashir.dev";
+  };
+
   meta = {
     homepage = "https://github.com/MuntashirAkon/SlobDict";
     description = "Modern, lightweight GTK 4 dictionary app";
