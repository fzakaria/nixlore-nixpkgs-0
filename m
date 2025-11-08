From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hyprpanel: replace swww to awww; add compat scripts for awww
Date: Sat, 08 Nov 2025 03:42:34 +0000
Message-ID: <459649.patch.6e0c91f39789@nixpkgs.nixlore.dev>
In-Reply-To: <459649@nixpkgs.nixlore.dev>
References: <459649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459649/commits/6e0c91f397895a29b8c9f9b027331fe6026b9827
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

swww has been renamed to awww
---
 pkgs/by-name/hy/hyprpanel/package.nix | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hyprpanel/package.nix b/pkgs/by-name/hy/hyprpanel/package.nix
index 9cbaf657ceb6..c3ccbcba5884 100644
--- a/pkgs/by-name/hy/hyprpanel/package.nix
+++ b/pkgs/by-name/hy/hyprpanel/package.nix
@@ -3,6 +3,7 @@
   config,
   ags,
   astal,
+  awww,
   bluez,
   bluez-tools,
   brightnessctl,
@@ -27,14 +28,25 @@
   python3,
   pywal16,
   stdenv,
-  swww,
   upower,
   wireplumber,
   wl-clipboard,
   writeShellScript,
+  writeShellScriptBin,
 
   enableCuda ? config.cudaSupport,
 }:
+
+let
+  # TODO: Remove once hyprpanel updates to use `awww`
+  swww-compat = writeShellScriptBin "swww" ''
+    exec awww "$@"
+  '';
+  swww-daemon-compat = writeShellScriptBin "swww-daemon" ''
+    exec awww-daemon "$@"
+  '';
+in
+
 ags.bundle {
   pname = "hyprpanel";
   version = "0-unstable-2026-01-07";
@@ -63,6 +75,7 @@ ags.bundle {
     astal.tray
     astal.wireplumber
 
+    awww
     bluez
     bluez-tools
     brightnessctl
@@ -80,7 +93,8 @@ ags.bundle {
     matugen
     networkmanager
     pywal16
-    swww
+    swww-compat
+    swww-daemon-compat
     upower
     wireplumber
     wl-clipboard
