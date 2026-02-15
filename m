From: "Henrique Oliveira" <ho.henrique@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yabridge: disable bitbridge support
Date: Sun, 15 Feb 2026 11:14:15 +0000
Message-ID: <490633.patch.8dadfa6fde26@nixpkgs.nixlore.dev>
In-Reply-To: <490633@nixpkgs.nixlore.dev>
References: <490633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490633/commits/8dadfa6fde2657da2ffee788765b7b6136ffe2a5
X-GitHub-Login: M0streng0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build failure with Wine WoW64 mode which no longer supports 32-bit
Winelib applications.

Fixes #490049"
---
 .../by-name/ya/yabridge/hardcode-dependencies.patch | 13 -------------
 pkgs/by-name/ya/yabridge/package.nix                | 10 ++++------
 2 files changed, 4 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/ya/yabridge/hardcode-dependencies.patch b/pkgs/by-name/ya/yabridge/hardcode-dependencies.patch
index beb4766c8561..581780f1cd33 100644
--- a/pkgs/by-name/ya/yabridge/hardcode-dependencies.patch
+++ b/pkgs/by-name/ya/yabridge/hardcode-dependencies.patch
@@ -1,16 +1,3 @@
-diff --git a/meson.build b/meson.build
-index 9e69128d..8c53ac88 100644
---- a/meson.build
-+++ b/meson.build
-@@ -226,7 +226,7 @@ if is_64bit_system
-   xcb_64bit_dep = dependency('xcb')
- endif
- if with_bitbridge
--  xcb_32bit_dep = winegcc.find_library('xcb')
-+  xcb_32bit_dep = winegcc.find_library('xcb', dirs: ['@libxcb32@/lib'])
- endif
- 
- # These are all headers-only libraries, and thus won't require separate 32-bit
 diff --git a/src/common/notifications.cpp b/src/common/notifications.cpp
 index 654b6c83..78ba2fe7 100644
 --- a/src/common/notifications.cpp
diff --git a/pkgs/by-name/ya/yabridge/package.nix b/pkgs/by-name/ya/yabridge/package.nix
index 0735d19ddfc5..e5f0ee796df9 100644
--- a/pkgs/by-name/ya/yabridge/package.nix
+++ b/pkgs/by-name/ya/yabridge/package.nix
@@ -1,9 +1,8 @@
 {
   lib,
-  multiStdenv,
+  stdenv,
   fetchFromGitHub,
   replaceVars,
-  pkgsi686Linux,
   dbus,
   meson,
   ninja,
@@ -73,7 +72,7 @@ let
     hash = "sha256-LsPHPoAL21XOKmF1Wl/tvLJGzjaCLjaDAcUtDvXdXSU=";
   };
 in
-multiStdenv.mkDerivation (finalAttrs: {
+stdenv.mkDerivation (finalAttrs: {
   pname = "yabridge";
   version = "5.1.1";
 
@@ -105,7 +104,6 @@ multiStdenv.mkDerivation (finalAttrs: {
     # Hard code bitbridge & runtime dependencies
     (replaceVars ./hardcode-dependencies.patch {
       libdbus = dbus.lib;
-      libxcb32 = pkgsi686Linux.libxcb;
       inherit wine;
     })
 
@@ -140,7 +138,7 @@ multiStdenv.mkDerivation (finalAttrs: {
   mesonFlags = [
     "--cross-file"
     "cross-wine.conf"
-    "-Dbitbridge=true"
+    "-Dbitbridge=false"
 
     # Requires CMake and is unnecessary
     "-Dtomlplusplus:generate_cmake_config=false"
@@ -149,7 +147,7 @@ multiStdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
     mkdir -p "$out/bin" "$out/lib"
-    cp yabridge-host{,-32}.exe{,.so} "$out/bin"
+    cp yabridge-host.exe{,.so} "$out/bin"
     cp libyabridge{,-chainloader}-{vst2,vst3,clap}.so "$out/lib"
     runHook postInstall
   '';
