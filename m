From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gcc-arm-embedded-{13,14,15}: set RPATH before the interpreter
Date: Thu, 22 Oct 2026 11:56:23 +0000
Message-ID: <577329.patch.a6dd68d4532e@nixpkgs.nixlore.dev>
In-Reply-To: <577329@nixpkgs.nixlore.dev>
References: <577329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577329/commits/a6dd68d4532ebf266346e8e23ce2e202a10597a9
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to work around a patchelf bug: https://github.com/NixOS/patchelf/issues/674

fixes https://github.com/NixOS/nixpkgs/issues/577189
---
 pkgs/by-name/gc/gcc-arm-embedded-13/package.nix | 4 +++-
 pkgs/by-name/gc/gcc-arm-embedded-14/package.nix | 4 +++-
 pkgs/by-name/gc/gcc-arm-embedded-15/package.nix | 4 +++-
 3 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gc/gcc-arm-embedded-13/package.nix b/pkgs/by-name/gc/gcc-arm-embedded-13/package.nix
index 834511545ade..c76a49d4357c 100644
--- a/pkgs/by-name/gc/gcc-arm-embedded-13/package.nix
+++ b/pkgs/by-name/gc/gcc-arm-embedded-13/package.nix
@@ -58,11 +58,12 @@ stdenv.mkDerivation (finalAttrs: {
     rm $out/bin/{arm-none-eabi-gdb-py,arm-none-eabi-gdb-add-index-py} || :
   '';
 
+  # Set RPATH before the interpreter to work around a patchelf bug:
+  # https://github.com/NixOS/patchelf/issues/674
   preFixup =
     lib.optionalString stdenv.hostPlatform.isLinux ''
       find $out -type f | while read f; do
         patchelf "$f" > /dev/null 2>&1 || continue
-        patchelf --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) "$f" || true
         patchelf --set-rpath ${
           lib.makeLibraryPath [
             "$out"
@@ -71,6 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
             libxcrypt-legacy
           ]
         } "$f" || true
+        patchelf --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) "$f" || true
       done
     ''
     + lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) ''
diff --git a/pkgs/by-name/gc/gcc-arm-embedded-14/package.nix b/pkgs/by-name/gc/gcc-arm-embedded-14/package.nix
index 3cb26751a4ee..d065bf82623c 100644
--- a/pkgs/by-name/gc/gcc-arm-embedded-14/package.nix
+++ b/pkgs/by-name/gc/gcc-arm-embedded-14/package.nix
@@ -45,10 +45,11 @@ stdenv.mkDerivation (finalAttrs: {
     rm $out/bin/{arm-none-eabi-gdb-py,arm-none-eabi-gdb-add-index-py} || :
   '';
 
+  # Set RPATH before the interpreter to work around a patchelf bug:
+  # https://github.com/NixOS/patchelf/issues/674
   preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     find $out -type f | while read f; do
       patchelf "$f" > /dev/null 2>&1 || continue
-      patchelf --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) "$f" || true
       patchelf --set-rpath ${
         lib.makeLibraryPath [
           "$out"
@@ -59,6 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
           zstd
         ]
       } "$f" || true
+      patchelf --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) "$f" || true
     done
   '';
 
diff --git a/pkgs/by-name/gc/gcc-arm-embedded-15/package.nix b/pkgs/by-name/gc/gcc-arm-embedded-15/package.nix
index 01fcd8d4b29e..abeb70248246 100644
--- a/pkgs/by-name/gc/gcc-arm-embedded-15/package.nix
+++ b/pkgs/by-name/gc/gcc-arm-embedded-15/package.nix
@@ -45,10 +45,11 @@ stdenv.mkDerivation (finalAttrs: {
     rm $out/bin/{arm-none-eabi-gdb-py,arm-none-eabi-gdb-add-index-py} || :
   '';
 
+  # Set RPATH before the interpreter to work around a patchelf bug:
+  # https://github.com/NixOS/patchelf/issues/674
   preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     find $out -type f | while read f; do
       patchelf "$f" > /dev/null 2>&1 || continue
-      patchelf --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) "$f" || true
       patchelf --set-rpath ${
         lib.makeLibraryPath [
           "$out"
@@ -59,6 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
           zstd
         ]
       } "$f" || true
+      patchelf --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) "$f" || true
     done
   '';
 
