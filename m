From: "mafien0" <mafien_0@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prismlauncher: add fontconfig to libraries
Date: Fri, 09 Oct 2026 21:22:40 +0000
Message-ID: <572251.patch.cdf41be9127d@nixpkgs.nixlore.dev>
In-Reply-To: <572251@nixpkgs.nixlore.dev>
References: <572251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572251/commits/cdf41be9127d3ad69307149500116dc8dec217af
X-GitHub-Login: mafien0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prismlauncher/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/pr/prismlauncher/package.nix b/pkgs/by-name/pr/prismlauncher/package.nix
index 3a4f6442374e..a43644aa9be6 100644
--- a/pkgs/by-name/pr/prismlauncher/package.nix
+++ b/pkgs/by-name/pr/prismlauncher/package.nix
@@ -27,6 +27,7 @@
   prismlauncher-unwrapped,
   stdenv,
   symlinkJoin,
+  fontconfig,
   udev,
   vulkan-loader,
   wayland,
@@ -110,6 +111,9 @@ symlinkJoin {
         libdecor
         libxkbcommon
 
+        # Some mods would crash if not present
+        fontconfig
+
         udev # oshi
 
         vulkan-loader # VulkanMod's lwjgl
