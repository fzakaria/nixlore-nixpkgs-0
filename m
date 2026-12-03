From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/16] highscore-mupen64plus: use the same mupen64plus build as upstream
Date: Thu, 03 Dec 2026 17:17:08 +0000
Message-ID: <597118.patch.1875598a02aa@nixpkgs.nixlore.dev>
In-Reply-To: <597118@nixpkgs.nixlore.dev>
References: <597118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597118/commits/1875598a02aa4d8065053c976840672830d2069f
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../package.nix                               |  6 +++---
 .../package.nix                               |  6 +++---
 .../hi/highscore-mupen64plus/package.nix      | 19 ++++++++++---------
 3 files changed, 16 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/hi/highscore-mupen64plus-rsp-parallel/package.nix b/pkgs/by-name/hi/highscore-mupen64plus-rsp-parallel/package.nix
index 141515aae54a..a4e2cc710748 100644
--- a/pkgs/by-name/hi/highscore-mupen64plus-rsp-parallel/package.nix
+++ b/pkgs/by-name/hi/highscore-mupen64plus-rsp-parallel/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   cmake,
   pkg-config,
-  mupen64plus,
+  highscore-mupen64plus-core,
   libhighscore,
   unstableGitUpdater,
 }:
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    mupen64plus
+    highscore-mupen64plus-core
   ];
 
   passthru.updateScript = unstableGitUpdater {
@@ -41,6 +41,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/highscore-emu/parallel-rsp";
     license = lib.licenses.mit;
     inherit (libhighscore.meta) maintainers;
-    inherit (mupen64plus.meta) platforms;
+    inherit (highscore-mupen64plus-core.meta) platforms;
   };
 })
diff --git a/pkgs/by-name/hi/highscore-mupen64plus-video-parallel/package.nix b/pkgs/by-name/hi/highscore-mupen64plus-video-parallel/package.nix
index 26d1a3e338fb..25d553aa3ec8 100644
--- a/pkgs/by-name/hi/highscore-mupen64plus-video-parallel/package.nix
+++ b/pkgs/by-name/hi/highscore-mupen64plus-video-parallel/package.nix
@@ -5,7 +5,7 @@
   meson,
   ninja,
   pkg-config,
-  mupen64plus,
+  highscore-mupen64plus-core,
   libGL,
   vulkan-headers,
   vulkan-loader,
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    mupen64plus
+    highscore-mupen64plus-core
     libGL
     vulkan-headers
     vulkan-loader
@@ -49,6 +49,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/highscore-emu/parallel-rdp";
     license = lib.licenses.mit;
     inherit (libhighscore.meta) maintainers;
-    inherit (mupen64plus.meta) platforms;
+    inherit (highscore-mupen64plus-core.meta) platforms;
   };
 })
diff --git a/pkgs/by-name/hi/highscore-mupen64plus/package.nix b/pkgs/by-name/hi/highscore-mupen64plus/package.nix
index d489d2b1bbfc..dfbbecc6542c 100644
--- a/pkgs/by-name/hi/highscore-mupen64plus/package.nix
+++ b/pkgs/by-name/hi/highscore-mupen64plus/package.nix
@@ -7,10 +7,11 @@
   pkg-config,
   libGL,
   libhighscore,
-  mupen64plus,
+  highscore-mupen64plus-core,
 
   # Emulation mode: Performance
   gliden64,
+  highscore-mupen64plus-rsp-hle,
 
   # Emulation mode: Accuracy
   highscore-mupen64plus-rsp-parallel,
@@ -45,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libGL
     libhighscore
-    mupen64plus
+    highscore-mupen64plus-core
   ];
 
   passthru.updateScript = unstableGitUpdater {
@@ -54,12 +55,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   postInstall = ''
     mkdir -p $out/lib/mupen64plus $out/share
-    ln -s ${mupen64plus}/share/mupen64plus $out/share/
-    ln -sf ${mupen64plus}/lib/*.so* $out/lib/
-    ln -sf ${mupen64plus}/lib/mupen64plus/*.so* $out/lib/mupen64plus/
-    ln -sf ${gliden64}/lib/mupen64plus/*.so* $out/lib/mupen64plus/
-    ln -sf ${highscore-mupen64plus-rsp-parallel}/lib/mupen64plus/*.so* $out/lib/mupen64plus/
-    ln -sf ${highscore-mupen64plus-video-parallel}/lib/mupen64plus/*.so* $out/lib/mupen64plus/
+    ln -s ${highscore-mupen64plus-core}/share/mupen64plus $out/share/
+    ln -s ${highscore-mupen64plus-core}/lib/*.so* $out/lib/
+    ln -s ${highscore-mupen64plus-rsp-hle}/lib/mupen64plus/*.so* $out/lib/mupen64plus/
+    ln -s ${gliden64}/lib/mupen64plus/*.so* $out/lib/mupen64plus/
+    ln -s ${highscore-mupen64plus-rsp-parallel}/lib/mupen64plus/*.so* $out/lib/mupen64plus/
+    ln -s ${highscore-mupen64plus-video-parallel}/lib/mupen64plus/*.so* $out/lib/mupen64plus/
   '';
 
   meta = {
@@ -67,6 +68,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/highscore-emu/mupen64plus-highscore";
     license = lib.licenses.gpl2Plus;
     inherit (libhighscore.meta) maintainers;
-    inherit (mupen64plus.meta) platforms broken;
+    inherit (highscore-mupen64plus-core.meta) platforms;
   };
 })
