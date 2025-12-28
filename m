From: "uku" <hi@uku.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glfw3: add window position minecraft patch
Date: Sun, 28 Dec 2025 13:20:08 +0000
Message-ID: <474799.patch.466f2a253c04@nixpkgs.nixlore.dev>
In-Reply-To: <474799@nixpkgs.nixlore.dev>
References: <474799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474799/commits/466f2a253c04b7c7f098fedb2fbe16db730793be
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0a04b7a7e6cbc93b7a29a20e7381100ff10d63cf)
---
 pkgs/by-name/gl/glfw3/package.nix           |  2 +-
 pkgs/by-name/gl/glfw3/window-position.patch | 30 +++++++++++++++++++++
 2 files changed, 31 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/gl/glfw3/window-position.patch

diff --git a/pkgs/by-name/gl/glfw3/package.nix b/pkgs/by-name/gl/glfw3/package.nix
index 193095773f7d..66598b737222 100644
--- a/pkgs/by-name/gl/glfw3/package.nix
+++ b/pkgs/by-name/gl/glfw3/package.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation {
   };
 
   # Fix linkage issues on X11 (https://github.com/NixOS/nixpkgs/issues/142583)
-  patches = [ ./x11.patch ];
+  patches = [ ./x11.patch ] ++ (lib.optional withMinecraftPatch ./window-position.patch);
   prePatch = lib.optionalString withMinecraftPatch ''
     patches+=(${minecraftPatches}/patches/*.patch)
   '';
diff --git a/pkgs/by-name/gl/glfw3/window-position.patch b/pkgs/by-name/gl/glfw3/window-position.patch
new file mode 100644
index 000000000000..7f57b856af93
--- /dev/null
+++ b/pkgs/by-name/gl/glfw3/window-position.patch
@@ -0,0 +1,30 @@
+From 807d9b0efe86e85a54cd2daf7da2ba1591b39f14 Mon Sep 17 00:00:00 2001
+From: uku <hi@uku.moe>
+Date: Sat, 27 Dec 2025 19:25:42 +0100
+Subject: [PATCH] fix: dismiss warning about window position being unavailable
+
+In addition to the other glfw patches, this one is required on certain
+compositors such as niri and waywall to be able to launch Minecraft at
+all.
+---
+ src/wl_window.c | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/src/wl_window.c b/src/wl_window.c
+index ad39b2e0..38f86a17 100644
+--- a/src/wl_window.c
++++ b/src/wl_window.c
+@@ -2293,8 +2293,8 @@ void _glfwGetWindowPosWayland(_GLFWwindow* window, int* xpos, int* ypos)
+     // A Wayland client is not aware of its position, so just warn and leave it
+     // as (0, 0)
+ 
+-    _glfwInputError(GLFW_FEATURE_UNAVAILABLE,
+-                    "Wayland: The platform does not provide the window position");
++    fprintf(stderr,
++            "[GLFW] Wayland: The platform does not provide the window position\n");
+ }
+ 
+ void _glfwSetWindowPosWayland(_GLFWwindow* window, int xpos, int ypos)
+-- 
+2.51.2
+
