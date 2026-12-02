From: "Alexandru Nechita" <alexandru.italia32@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waytator: use wrapGAppsHook4 instead of makeWrapper
Date: Wed, 02 Dec 2026 23:21:11 +0000
Message-ID: <596847.patch.e9f84d328d6c@nixpkgs.nixlore.dev>
In-Reply-To: <596847@nixpkgs.nixlore.dev>
References: <596847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596847/commits/e9f84d328d6c75e7a454a821c8d933f7b3a12e4b
X-GitHub-Login: alexandru0-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes crases on opening color and file dialogs
---
 pkgs/by-name/wa/waytator/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/wa/waytator/package.nix b/pkgs/by-name/wa/waytator/package.nix
index af7e649bf3a9..2bb836b2f7b7 100644
--- a/pkgs/by-name/wa/waytator/package.nix
+++ b/pkgs/by-name/wa/waytator/package.nix
@@ -6,7 +6,7 @@
   meson,
   ninja,
   pkg-config,
-  makeWrapper,
+  wrapGAppsHook4,
   wayland-scanner,
 
   gtk4,
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     meson
     ninja
     pkg-config
-    makeWrapper
+    wrapGAppsHook4
     wayland-scanner
   ];
 
@@ -63,8 +63,8 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
   ];
 
-  postFixup = ''
-    wrapProgram $out/bin/waytator \
+  preFixup = ''
+    gappsWrapperArgs+=(
       --prefix PATH : ${
         lib.makeBinPath (
           [
@@ -74,6 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
           ++ lib.optional enableOcr tesseract
         )
       }
+    )
   '';
 
   mesonBuildType = "release";
