From: "DarkOnion0" <darkonion0@clapot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] appflowy: 0.11.9 -> 0.14.11
Date: Sat, 31 Oct 2026 15:05:50 +0000
Message-ID: <581430.patch.11fb5ae79d0a@nixpkgs.nixlore.dev>
In-Reply-To: <581430@nixpkgs.nixlore.dev>
References: <581430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581430/commits/11fb5ae79d0a211650037902f39380a8c75287f7
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/appflowy/package.nix | 32 ++++++++++------------------
 1 file changed, 11 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/ap/appflowy/package.nix b/pkgs/by-name/ap/appflowy/package.nix
index fd19b3534667..778efdcae99d 100644
--- a/pkgs/by-name/ap/appflowy/package.nix
+++ b/pkgs/by-name/ap/appflowy/package.nix
@@ -9,17 +9,12 @@
   gtk3,
   xdg-user-dirs,
   keybinder3,
-  libnotify,
   gst_all_1,
-  libva,
-  libvdpau,
-  lcms2,
-  libarchive,
-  alsa-lib,
-  libpulseaudio,
   libgbm,
-  libxscrnsaver,
-  libxv,
+  lz4,
+  vulkan-loader,
+  libgcrypt,
+  librsvg,
 }:
 
 let
@@ -27,11 +22,11 @@ let
     {
       x86_64-linux = {
         urlSuffix = "linux-x86_64.tar.gz";
-        hash = "sha256-A8JUYzEMQH1sEKYrKZ84QZAgYbz0OvpHa3t9RIUVE9c=";
+        hash = "sha256-GzP4/7j+zFS2XByQI4jtbplFPz2d2xuy9zbMSfqF3f0=";
       };
       aarch64-darwin = {
         urlSuffix = "macos-universal.zip";
-        hash = "sha256-LSNvFL1ud/FkzNSGk17ZqN2debnqsjlVDHd4NBjTds0=";
+        hash = "sha256-zbIIOpzOiL3gmrCg0DpVtYnZMr12ZTNUZhnNMcWLj7g=";
       };
     }
     ."${stdenvNoCC.hostPlatform.system}"
@@ -39,7 +34,7 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "appflowy";
-  version = "0.11.9";
+  version = "0.14.11";
 
   src = fetchzip {
     url = "https://github.com/AppFlowy-IO/appflowy/releases/download/${finalAttrs.version}/AppFlowy-${finalAttrs.version}-${dist.urlSuffix}";
@@ -56,18 +51,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   buildInputs = lib.optionals stdenvNoCC.hostPlatform.isLinux [
     gtk3
     keybinder3
-    libnotify
     gst_all_1.gstreamer
     gst_all_1.gst-plugins-base
-    libva
-    libvdpau
-    lcms2
-    libarchive
-    alsa-lib
-    libpulseaudio
     libgbm
-    libxscrnsaver
-    libxv
+    lz4
+    vulkan-loader
+    libgcrypt
+    librsvg
   ];
 
   dontBuild = true;
