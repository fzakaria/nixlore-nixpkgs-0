From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flatpak-builder: fix building with svg icons
Date: Sat, 01 Aug 2026 20:10:11 +0000
Message-ID: <548187.patch.ae9e3fcd9126@nixpkgs.nixlore.dev>
In-Reply-To: <548187@nixpkgs.nixlore.dev>
References: <548187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548187/commits/ae9e3fcd91265c0bdf28c318534e0f1fab83d76f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 449b91edfb1d63815dd825f356a94cb3dc446817)
---
 pkgs/development/tools/flatpak-builder/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/tools/flatpak-builder/default.nix b/pkgs/development/tools/flatpak-builder/default.nix
index 6699ce4d33d6..420f02811b3f 100644
--- a/pkgs/development/tools/flatpak-builder/default.nix
+++ b/pkgs/development/tools/flatpak-builder/default.nix
@@ -14,6 +14,9 @@
   xmlto,
   meson,
   ninja,
+  gnome,
+  librsvg,
+  makeWrapper,
 
   acl,
   appstream,
@@ -42,6 +45,11 @@
   attr,
 }:
 
+let
+  gdkPixbufLoadersCache = gnome._gdkPixbufCacheBuilder_DO_NOT_USE {
+    extraLoaders = [ librsvg ];
+  };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "flatpak-builder";
   version = "1.4.4";
@@ -95,6 +103,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxslt
     pkg-config
     xmlto
+    makeWrapper
   ];
 
   buildInputs = [
@@ -132,6 +141,7 @@ stdenv.mkDerivation (finalAttrs: {
       for file in ${installed_testdir}/{test-builder.sh,test-builder-python.sh,test-builder-deprecated.sh}; do
         patchShebangs $file
       done
+      wrapProgram $out/bin/flatpak-builder --set GDK_PIXBUF_MODULE_FILE ${gdkPixbufLoadersCache}
     '';
 
   passthru = {
