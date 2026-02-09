From: "LuoChen" <luochen1990@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hmcl: support wayland for game instances
Date: Mon, 09 Feb 2026 04:16:54 +0000
Message-ID: <488585.patch.f0cbdac3ab0f@nixpkgs.nixlore.dev>
In-Reply-To: <488585@nixpkgs.nixlore.dev>
References: <488585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488585/commits/f0cbdac3ab0f7c1b2f9309d4b9ef25201e455e11
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replaces `glfw` with `glfw3-minecraft` and forces LWJGL to use the system GLFW library when running on Wayland. This improves compatibility for Minecraft instances on Wayland compositors.
---
 pkgs/by-name/hm/hmcl/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hm/hmcl/package.nix b/pkgs/by-name/hm/hmcl/package.nix
index aa7a55dd59d2..1e83762059de 100644
--- a/pkgs/by-name/hm/hmcl/package.nix
+++ b/pkgs/by-name/hm/hmcl/package.nix
@@ -32,7 +32,7 @@
   xrandr,
   glib,
   libGL,
-  glfw,
+  glfw3-minecraft,
   openal,
   libglvnd,
   alsa-lib,
@@ -137,7 +137,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   runtimeDeps = [
     libGL
-    glfw
+    glfw3-minecraft
     glib
     openal
     libglvnd
@@ -188,6 +188,7 @@ stdenv.mkDerivation (finalAttrs: {
         lib.makeBinPath (minecraftJdks ++ lib.optional stdenv.hostPlatform.isLinux xrandr)
       }" \
       --run 'cd $HOME' \
+      --prefix JAVA_TOOL_OPTIONS " " "-Dorg.lwjgl.glfw.libname=${lib.getLib glfw3-minecraft}/lib/libglfw.so" \
       ''${gappsWrapperArgs[@]}
   '';
 
