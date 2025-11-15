From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] open-watcom-v2-unwrapped: Only pull in DOSBox when building docs, fix docs build
Date: Sat, 15 Nov 2025 21:23:55 +0000
Message-ID: <462045.patch.48886168b35d@nixpkgs.nixlore.dev>
In-Reply-To: <462045@nixpkgs.nixlore.dev>
References: <462045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462045/commits/48886168b35d804dbb5625db12651d135b83c995
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We were doing it like this in the past, only changed to unconditionally pulling in DOSBox cus upstream said it
might be necessary.

Turns out that the docs build hasn't worked in awhile cus DOSBox doesn't launch without OpenGL available to it.
Since the docsless variant is unaffected, DOSBox does only seem necessary when building the docs.

Also, fix the docs build by using llvmpipe for OpenGL.
---
 pkgs/development/compilers/open-watcom/v2.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/open-watcom/v2.nix b/pkgs/development/compilers/open-watcom/v2.nix
index 17b426340bd7..8e9091292f35 100644
--- a/pkgs/development/compilers/open-watcom/v2.nix
+++ b/pkgs/development/compilers/open-watcom/v2.nix
@@ -3,10 +3,11 @@
   lib,
   fetchFromGitHub,
   unstableGitUpdater,
-  dosbox,
 
   # Docs cause an immense increase in build time, up to 2 additional hours
   withDocs ? false,
+  dosbox,
+  mesa,
   ghostscript,
 
   # GUI tools aren't ported to non-MS platforms, building them usually just wastes time
@@ -27,7 +28,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     patchShebangs *.sh
-
+  ''
+  # Patch references to current time & date into SOURCE_DATE_EPOCH-respecting ones
+  + ''
     substituteInPlace bld/wipfc/configure \
       --replace-fail '`date ' '`date -ud "@$SOURCE_DATE_EPOCH" '
 
@@ -38,16 +41,20 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace build/makeinit \
       --replace-fail '$+$(%__CYEAR__)$-' "$(date -ud "@$SOURCE_DATE_EPOCH" +'%Y')"
   ''
+  # (SDL? DOSBox?) needs OpenGL now, and that doesn't seem to play nicely anymore with the dummy driver
+  + ''
+    substituteInPlace build/mif/wgmlcmd.mif \
+      --replace-fail 'SDL_VIDEODRIVER=dummy' 'SDL_VIDEODRIVER=offscreen'
+  ''
   + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
     substituteInPlace build/mif/local.mif \
       --replace-fail '-static' ""
   '';
 
-  nativeBuildInputs = [
-    dosbox
-  ]
-  ++ lib.optionals withDocs [
+  nativeBuildInputs = lib.optionals withDocs [
+    dosbox # running prebuilt WGML tool to create docs
     ghostscript
+    mesa.llvmpipeHook # DOSBox doesn't seem to launch without OpenGL available, even on SDL dummy platform
   ];
 
   configurePhase = ''
