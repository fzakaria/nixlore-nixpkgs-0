From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] tiny-wii-backup-manager: use system compression libraries
Date: Wed, 11 Nov 2026 15:18:13 +0000
Message-ID: <586767.patch.8f38de44839f@nixpkgs.nixlore.dev>
In-Reply-To: <586767@nixpkgs.nixlore.dev>
References: <586767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586767/commits/8f38de44839ffc66ccc5b385759d26c371a6d6c8
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tiny-wii-backup-manager/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ti/tiny-wii-backup-manager/package.nix b/pkgs/by-name/ti/tiny-wii-backup-manager/package.nix
index 6bfb2a3a5f71..c73253dc348c 100644
--- a/pkgs/by-name/ti/tiny-wii-backup-manager/package.nix
+++ b/pkgs/by-name/ti/tiny-wii-backup-manager/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   aws-lc,
+  bzip2,
   libx11,
   libxcb,
   libxcursor,
@@ -15,7 +16,9 @@
   vulkan-loader,
   wayland,
   xdg-utils,
+  xz,
   zenity,
+  zlib,
   zstd,
 }:
 
@@ -40,7 +43,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     aws-lc
+    bzip2
     openssl
+    xz
+    zlib
     zstd
   ];
 
@@ -78,6 +84,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
       }
   '';
 
+  buildFeatures = [ "dist-flatpak" ];
+  buildNoDefaultFeatures = true;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
