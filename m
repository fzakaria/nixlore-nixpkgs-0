From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hmcl: only use glfw3-minecraft for linux
Date: Wed, 25 Feb 2026 04:09:34 +0000
Message-ID: <493903.patch.795d3dfdbaf4@nixpkgs.nixlore.dev>
In-Reply-To: <493903@nixpkgs.nixlore.dev>
References: <493903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493903/commits/795d3dfdbaf4ae2f1ccbfef1eba60e144b934efc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 22a4a55dff3b03c1e1a737849fadf80d1b6e8eb9)
---
 pkgs/by-name/hm/hmcl/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hm/hmcl/package.nix b/pkgs/by-name/hm/hmcl/package.nix
index 107697657d46..4bce8b5921b2 100644
--- a/pkgs/by-name/hm/hmcl/package.nix
+++ b/pkgs/by-name/hm/hmcl/package.nix
@@ -26,6 +26,7 @@
   xorg,
   glib,
   libGL,
+  glfw3,
   glfw3-minecraft,
   openal,
   libglvnd,
@@ -37,6 +38,9 @@
   callPackage,
   gtk3,
 }:
+let
+  glfw3' = if stdenv.hostPlatform.isLinux then glfw3-minecraft else glfw3;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "hmcl";
   version = "3.11.1";
@@ -131,7 +135,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   runtimeDeps = [
     libGL
-    glfw3-minecraft
+    glfw3'
     glib
     openal
     libglvnd
@@ -182,7 +186,7 @@ stdenv.mkDerivation (finalAttrs: {
         lib.makeBinPath (minecraftJdks ++ lib.optional stdenv.hostPlatform.isLinux xorg.xrandr)
       }" \
       --run 'cd $HOME' \
-      --prefix JAVA_TOOL_OPTIONS " " "-Dorg.lwjgl.glfw.libname=${lib.getLib glfw3-minecraft}/lib/libglfw.so" \
+      ${lib.optionalString stdenv.hostPlatform.isLinux ''--prefix JAVA_TOOL_OPTIONS " " "-Dorg.lwjgl.glfw.libname=${lib.getLib glfw3'}/lib/libglfw.so"''} \
       ''${gappsWrapperArgs[@]}
   '';
 
