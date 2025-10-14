From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] wluma: replace v4l-utils with libv4l
Date: Tue, 14 Oct 2025 17:56:35 +0000
Message-ID: <452012.patch.3ac54b78ef0a@nixpkgs.nixlore.dev>
In-Reply-To: <452012@nixpkgs.nixlore.dev>
References: <452012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452012/commits/3ac54b78ef0accc7361bbcb8bde69cbea80d6fcf
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this project only depends on the v4l libraries, not the utilities
---
 pkgs/by-name/wl/wluma/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wl/wluma/package.nix b/pkgs/by-name/wl/wluma/package.nix
index da30bf7e0b3a..5eccc37b687c 100644
--- a/pkgs/by-name/wl/wluma/package.nix
+++ b/pkgs/by-name/wl/wluma/package.nix
@@ -9,7 +9,7 @@
   wayland,
   pkg-config,
   udev,
-  v4l-utils,
+  libv4l,
   dbus,
   nix-update-script,
 }:
@@ -45,7 +45,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     udev
-    v4l-utils
+    libv4l
     vulkan-loader
     dbus
   ];
