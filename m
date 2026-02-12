From: "LuoChen" <luochen1990@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hmcl: support wayland for game instances
Date: Thu, 12 Feb 2026 02:02:55 +0000
Message-ID: <489615.patch.74531025d734@nixpkgs.nixlore.dev>
In-Reply-To: <489615@nixpkgs.nixlore.dev>
References: <489615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489615/commits/74531025d734f985a778f2df10d4a0dbdd74c242
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replaces `glfw` with `glfw3-minecraft` and forces LWJGL to use the system GLFW library when running on Wayland. This improves compatibility for Minecraft instances on Wayland compositors.

(cherry picked from commit f0cbdac3ab0f7c1b2f9309d4b9ef25201e455e11)
---
 pkgs/by-name/hm/hmcl/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hm/hmcl/package.nix b/pkgs/by-name/hm/hmcl/package.nix
index cf2444d3c08a..f55fc381d661 100644
--- a/pkgs/by-name/hm/hmcl/package.nix
+++ b/pkgs/by-name/hm/hmcl/package.nix
@@ -26,7 +26,7 @@
   xorg,
   glib,
   libGL,
-  glfw,
+  glfw3-minecraft,
   openal,
   libglvnd,
   alsa-lib,
@@ -131,7 +131,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   runtimeDeps = [
     libGL
-    glfw
+    glfw3-minecraft
     glib
     openal
     libglvnd
@@ -182,6 +182,7 @@ stdenv.mkDerivation (finalAttrs: {
         lib.makeBinPath (minecraftJdks ++ lib.optional stdenv.hostPlatform.isLinux xorg.xrandr)
       }" \
       --run 'cd $HOME' \
+      --prefix JAVA_TOOL_OPTIONS " " "-Dorg.lwjgl.glfw.libname=${lib.getLib glfw3-minecraft}/lib/libglfw.so" \
       ''${gappsWrapperArgs[@]}
   '';
 
