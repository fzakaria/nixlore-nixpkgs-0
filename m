From: "Misaka13514" <Misaka13514@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glfw3-minecraft: expand Wayland window position patch
Date: Fri, 13 Mar 2026 20:53:31 +0000
Message-ID: <499671.patch.32de5cf720fc@nixpkgs.nixlore.dev>
In-Reply-To: <499671@nixpkgs.nixlore.dev>
References: <499671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499671/commits/32de5cf720fc8ef8b576e0a0bed402ac92ebb2a5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minecraft Forge utilizes strict error callbacks during initialization.
When running on native Wayland, attempting to set the window position
triggers a `GLFW_FEATURE_UNAVAILABLE` (0x1000C) error in GLFW 3.4,
causing the game to crash immediately.

This updates the existing `window-position.patch` to also demote
the error in `_glfwSetWindowPosWayland` to a stderr warning.

Credit to Prior5151 on AUR for the extended fix approach.

(cherry picked from commit 8af1b65f04ac18c5d5d3910ef82985ec49f46d9a)
---
 pkgs/by-name/gl/glfw3/window-position.patch | 35 ++++++++++++---------
 1 file changed, 21 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/gl/glfw3/window-position.patch b/pkgs/by-name/gl/glfw3/window-position.patch
index 7f57b856af93..61828365f12b 100644
--- a/pkgs/by-name/gl/glfw3/window-position.patch
+++ b/pkgs/by-name/gl/glfw3/window-position.patch
@@ -1,30 +1,37 @@
-From 807d9b0efe86e85a54cd2daf7da2ba1591b39f14 Mon Sep 17 00:00:00 2001
-From: uku <hi@uku.moe>
-Date: Sat, 27 Dec 2025 19:25:42 +0100
-Subject: [PATCH] fix: dismiss warning about window position being unavailable
+Dismiss warnings about window position being unavailable on Wayland.
 
 In addition to the other glfw patches, this one is required on certain
 compositors such as niri and waywall to be able to launch Minecraft at
 all.
----
- src/wl_window.c | 4 ++--
- 1 file changed, 2 insertions(+), 2 deletions(-)
 
-diff --git a/src/wl_window.c b/src/wl_window.c
-index ad39b2e0..38f86a17 100644
+This patch expands the suppression to setting positions. This
+prevents Minecraft Forge environments from crashing on Wayland when
+strict error callbacks are used.
+
+Original get-position fix by: uku <hi@uku.moe>
+Expanded to include set-position, inspired by Prior5151's fix on AUR.
+https://aur.archlinux.org/packages/glfw-wayland-minecraft-cursorfix#comment-1013099
+
 --- a/src/wl_window.c
 +++ b/src/wl_window.c
-@@ -2293,8 +2293,8 @@ void _glfwGetWindowPosWayland(_GLFWwindow* window, int* xpos, int* ypos)
+@@ -2236,16 +2236,16 @@ void _glfwGetWindowPosWayland(_GLFWwindow* window, int* xpos, int* ypos)
      // A Wayland client is not aware of its position, so just warn and leave it
      // as (0, 0)
  
 -    _glfwInputError(GLFW_FEATURE_UNAVAILABLE,
 -                    "Wayland: The platform does not provide the window position");
 +    fprintf(stderr,
-+            "[GLFW] Wayland: The platform does not provide the window position\n");
++                    "[GLFW] Wayland: The platform does not provide the window position\n");
  }
  
  void _glfwSetWindowPosWayland(_GLFWwindow* window, int xpos, int ypos)
--- 
-2.51.2
-
+ {
+     // A Wayland client can not set its position, so just warn
+ 
+-    _glfwInputError(GLFW_FEATURE_UNAVAILABLE,
+-                    "Wayland: The platform does not support setting the window position");
++    fprintf(stderr,
++                    "[GLFW] Wayland: The platform does not support setting the window position\n");
+ }
+ 
+ void _glfwGetWindowSizeWayland(_GLFWwindow* window, int* width, int* height)
