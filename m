From: "DeimElias" <deimelias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] freerdp: update default from SDL2 to SDL3
Date: Sat, 17 Jan 2026 18:27:04 +0000
Message-ID: <481111.patch.d17afac85d13@nixpkgs.nixlore.dev>
In-Reply-To: <481111@nixpkgs.nixlore.dev>
References: <481111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481111/commits/d17afac85d131d7f59d22023ddde314b470ef6d5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SDL2 version has been deprecated https://github.com/FreeRDP/FreeRDP/pull/11223

(cherry picked from commit 413b9b11c27dcd3bf2a801f026cc8f38dc866f9b)
---
 pkgs/by-name/fr/freerdp/package.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/freerdp/package.nix b/pkgs/by-name/fr/freerdp/package.nix
index b46f5d2ebc7d..201ecbb7b6be 100644
--- a/pkgs/by-name/fr/freerdp/package.nix
+++ b/pkgs/by-name/fr/freerdp/package.nix
@@ -46,6 +46,9 @@
   SDL2,
   SDL2_ttf,
   SDL2_image,
+  sdl3,
+  sdl3-ttf,
+  sdl3-image,
   systemd,
   libjpeg_turbo,
   libkrb5,
@@ -53,6 +56,7 @@
   buildServer ? true,
   nocaps ? false,
   withUnfree ? false,
+  withSDL2 ? false,
 
   # tries to compile and run generate_argument_docbook.c
   withManPages ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
@@ -134,9 +138,9 @@ stdenv.mkDerivation (finalAttrs: {
     pcre2
     pcsclite
     pkcs11helper
-    SDL2
-    SDL2_ttf
-    SDL2_image
+    sdl3
+    sdl3-ttf
+    sdl3-image
     uriparser
     zlib
   ]
@@ -147,6 +151,11 @@ stdenv.mkDerivation (finalAttrs: {
     wayland
     wayland-scanner
   ]
+  ++ lib.optionals withSDL2 [
+    SDL2
+    SDL2_ttf
+    SDL2_image
+  ]
   ++ lib.optionals withUnfree [
     faac
   ];
