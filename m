From: "reo101" <pavel.atanasov2001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] waytator: 1.4.0 -> 1.5.1
Date: Mon, 26 Oct 2026 11:54:53 +0000
Message-ID: <579192.patch.d0a12757be2c@nixpkgs.nixlore.dev>
In-Reply-To: <579192@nixpkgs.nixlore.dev>
References: <579192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579192/commits/d0a12757be2c0daab22a3bfdc93b04481ef94a01
X-GitHub-Login: reo101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds screen recording and a video editor.
New build inputs: ffmpeg, libdrm, pipewire, rubberband, libgbm, libGL.
New runtime input: gifski, for GIF export.

https://github.com/faetalize/waytator/releases/tag/v1.5.1
---
 pkgs/by-name/wa/waytator/package.nix | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/waytator/package.nix b/pkgs/by-name/wa/waytator/package.nix
index b38c6a8dba0d..88f99bb79496 100644
--- a/pkgs/by-name/wa/waytator/package.nix
+++ b/pkgs/by-name/wa/waytator/package.nix
@@ -13,10 +13,17 @@
   gtk4-layer-shell,
   wayland-protocols,
   wayland-scanner,
+  ffmpeg,
+  libdrm,
+  pipewire,
+  rubberband,
+  libgbm,
+  libGL,
+  gifski,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "waytator";
-  version = "1.4.0";
+  version = "1.5.1";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -25,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "faetalize";
     repo = "waytator";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OnEUDSxKJCZsN0v2BV/QQ8ceI4BSaY9LH+QucziY1EA=";
+    hash = "sha256-yzHS4Xy6FgVEqx4zDkr1OXQRz6xht7ILkjKUnsaXm/E=";
   };
 
   depsBuildBuild = [ pkg-config ];
@@ -43,6 +50,12 @@ stdenv.mkDerivation (finalAttrs: {
     libadwaita
     gtk4-layer-shell
     wayland-protocols
+    ffmpeg
+    libdrm
+    pipewire
+    rubberband
+    libgbm
+    libGL
   ];
 
   postFixup = ''
@@ -51,6 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
         lib.makeBinPath [
           tesseract
           wl-clipboard
+          gifski
         ]
       }
   '';
@@ -59,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     homepage = "https://github.com/faetalize/waytator";
-    description = "Screenshot annotator and lightweight image editor";
+    description = "Screenshot annotator and lightweight image and video editor";
     license = lib.licenses.gpl3Plus;
     mainProgram = "waytator";
     maintainers = with lib.maintainers; [
