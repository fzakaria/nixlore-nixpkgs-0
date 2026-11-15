From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/23] nemo: 6.6.4 -> 6.8.5
Date: Sun, 15 Nov 2026 05:49:16 +0000
Message-ID: <588480.patch.d5103acae407@nixpkgs.nixlore.dev>
In-Reply-To: <588480@nixpkgs.nixlore.dev>
References: <588480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588480/commits/d5103acae407d592b9a98c712674314d3ba19c75
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/nemo/compare/6.6.4...6.8.5
---
 pkgs/by-name/ne/nemo/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nemo/package.nix b/pkgs/by-name/ne/nemo/package.nix
index 8de810afe0fb..c22c8ee460c7 100644
--- a/pkgs/by-name/ne/nemo/package.nix
+++ b/pkgs/by-name/ne/nemo/package.nix
@@ -23,6 +23,9 @@
   cinnamon-translations,
   libgsf,
   python3,
+  gst_all_1,
+  gtk-layer-shell,
+  wayland,
 }:
 
 let
@@ -37,13 +40,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "nemo";
-  version = "6.6.4";
+  version = "6.8.5";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "nemo";
     rev = finalAttrs.version;
-    hash = "sha256-HYrpq22rWScdweDQQlrQbOShYFH4FjZWQKBnvKIsOAI=";
+    hash = "sha256-Xop7ODd3nKr7rxVD4EwfdbA6Y8DYmpV1Dfejh0Sb39Y=";
   };
 
   patches = [
@@ -70,6 +73,10 @@ stdenv.mkDerivation (finalAttrs: {
     gvfs
     libgsf
     json-glib
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    gtk-layer-shell
+    wayland
   ];
 
   nativeBuildInputs = [
@@ -85,6 +92,8 @@ stdenv.mkDerivation (finalAttrs: {
   mesonFlags = [
     # use locales from cinnamon-translations
     "--localedir=${cinnamon-translations}/share/locale"
+    # see Mint's debian/rules
+    "-Dgtk_layer_shell=true"
   ];
 
   preFixup = ''
