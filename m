From: "uku" <hi@uku.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prismlauncher: add wayland to libraries
Date: Sat, 18 Jul 2026 21:22:06 +0000
Message-ID: <543324.patch.eb48fc7a0771@nixpkgs.nixlore.dev>
In-Reply-To: <543324@nixpkgs.nixlore.dev>
References: <543324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543324/commits/eb48fc7a0771ae5bfeb9a0477ff48c6d9db95d07
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Modern Minecraft (26.1+) supports Wayland out of the box, but requires
libwayland-client.so to be in the library path.

(cherry picked from commit 10508dabe4d9b7e053b4093bff427eef5613bc6c)
---
 pkgs/by-name/pr/prismlauncher/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pr/prismlauncher/package.nix b/pkgs/by-name/pr/prismlauncher/package.nix
index 785832d4e178..751a34c520e5 100644
--- a/pkgs/by-name/pr/prismlauncher/package.nix
+++ b/pkgs/by-name/pr/prismlauncher/package.nix
@@ -27,6 +27,7 @@
   symlinkJoin,
   udev,
   vulkan-loader,
+  wayland,
   wrapGAppsHook3,
   xrandr,
 
@@ -103,6 +104,7 @@ symlinkJoin {
         libxext
         libxrandr
         libxxf86vm
+        wayland
 
         udev # oshi
 
