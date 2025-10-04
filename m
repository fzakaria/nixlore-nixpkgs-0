From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ardour: remove dependency on gtk2
Date: Sat, 04 Oct 2025 19:50:29 +0000
Message-ID: <448608.patch.189c26c07796@nixpkgs.nixlore.dev>
In-Reply-To: <448608@nixpkgs.nixlore.dev>
References: <448608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448608/commits/189c26c07796ab9a49c9295bc83e632a1c29f951
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see: Tracking issue: Remove long end-of-life GTK 2 #410814
---
 pkgs/applications/audio/ardour/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/ardour/default.nix b/pkgs/applications/audio/ardour/default.nix
index 5ec4504270ea..393986b7cb87 100644
--- a/pkgs/applications/audio/ardour/default.nix
+++ b/pkgs/applications/audio/ardour/default.nix
@@ -19,7 +19,6 @@
   glibc,
   glibmm,
   graphviz,
-  gtkmm2,
   harvid,
   hidapi,
   itstool,
@@ -44,6 +43,7 @@
   lv2,
   makeWrapper,
   pango,
+  pangomm,
   perl,
   pkg-config,
   python3,
@@ -59,6 +59,7 @@
   vamp-plugin-sdk,
   wafHook,
   xjadeo,
+  xorg,
   optimize ? true, # disable to print Lua DSP script output to stdout
   videoSupport ? true,
 }:
@@ -128,7 +129,6 @@ stdenv.mkDerivation (
       flac
       fluidsynth
       glibmm
-      gtkmm2
       hidapi
       itstool
       kissfft
@@ -151,6 +151,7 @@ stdenv.mkDerivation (
       lrdf
       lv2
       pango
+      pangomm
       perl
       python3
       qm-dsp
@@ -163,6 +164,8 @@ stdenv.mkDerivation (
       suil
       taglib
       vamp-plugin-sdk
+      xorg.libXinerama
+      xorg.libXrandr
     ]
     ++ lib.optionals videoSupport [
       harvid
