From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nixos/*: remove references to gst_all_1
Date: Mon, 16 Nov 2026 03:03:00 +0000
Message-ID: <588864.patch.7b9da55c00e8@nixpkgs.nixlore.dev>
In-Reply-To: <588864@nixpkgs.nixlore.dev>
References: <588864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588864/commits/7b9da55c00e8c9679212a97e86e3496b3b2295b3
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/video/webcam/ipu6.nix              | 7 +++----
 nixos/modules/hardware/video/webcam/ipu7.nix              | 5 ++---
 nixos/modules/services/video/v4l2-relayd.nix              | 2 +-
 nixos/modules/services/web-apps/mediagoblin.nix           | 5 ++---
 .../services/x11/desktop-managers/enlightenment.nix       | 8 ++++----
 5 files changed, 12 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/hardware/video/webcam/ipu6.nix b/nixos/modules/hardware/video/webcam/ipu6.nix
index 93f187e4e57b..d7304f4094e5 100644
--- a/nixos/modules/hardware/video/webcam/ipu6.nix
+++ b/nixos/modules/hardware/video/webcam/ipu6.nix
@@ -97,11 +97,10 @@ in
       cardLabel = mkDefault "Intel MIPI Camera";
 
       extraPackages =
-        with pkgs.gst_all_1;
         [ ]
-        ++ optional (cfg.platform == "ipu6") icamerasrc-ipu6
-        ++ optional (cfg.platform == "ipu6ep") icamerasrc-ipu6ep
-        ++ optional (cfg.platform == "ipu6epmtl") icamerasrc-ipu6epmtl;
+        ++ optional (cfg.platform == "ipu6") pkgs.icamerasrc-ipu6
+        ++ optional (cfg.platform == "ipu6ep") pkgs.icamerasrc-ipu6ep
+        ++ optional (cfg.platform == "ipu6epmtl") pkgs.icamerasrc-ipu6epmtl;
 
       input = {
         pipeline = "icamerasrc";
diff --git a/nixos/modules/hardware/video/webcam/ipu7.nix b/nixos/modules/hardware/video/webcam/ipu7.nix
index f3d5136bb3b5..7e32af9a82bf 100644
--- a/nixos/modules/hardware/video/webcam/ipu7.nix
+++ b/nixos/modules/hardware/video/webcam/ipu7.nix
@@ -68,9 +68,8 @@ in
       cardLabel = mkDefault "Intel MIPI Camera";
 
       extraPackages =
-        with pkgs.gst_all_1;
-        optional (cfg.platform == "ipu7x") icamerasrc-ipu7x
-        ++ optional (cfg.platform == "ipu75xa") icamerasrc-ipu75xa;
+        optional (cfg.platform == "ipu7x") pkgs.icamerasrc-ipu7x
+        ++ optional (cfg.platform == "ipu75xa") pkgs.icamerasrc-ipu75xa;
 
       input = {
         pipeline = "icamerasrc";
diff --git a/nixos/modules/services/video/v4l2-relayd.nix b/nixos/modules/services/video/v4l2-relayd.nix
index c72a3cc2f52f..7b86f4b37b97 100644
--- a/nixos/modules/services/video/v4l2-relayd.nix
+++ b/nixos/modules/services/video/v4l2-relayd.nix
@@ -29,7 +29,7 @@ let
   kernelPackages = config.boot.kernelPackages;
 
   gst = (
-    with pkgs.gst_all_1;
+    with pkgs;
     [
       gst-plugins-bad
       gst-plugins-base
diff --git a/nixos/modules/services/web-apps/mediagoblin.nix b/nixos/modules/services/web-apps/mediagoblin.nix
index 934afe082dae..623201d63597 100644
--- a/nixos/modules/services/web-apps/mediagoblin.nix
+++ b/nixos/modules/services/web-apps/mediagoblin.nix
@@ -32,11 +32,10 @@ let
         (cfg.settings.mediagoblin.plugins ? "mediagoblin.media_types.audio")
         || (cfg.settings.mediagoblin.plugins ? "mediagoblin.media_types.video");
     in
-    with pkgs.gst_all_1;
     [
       pkgs.glib
-      gst-plugins-base
-      gstreamer
+      pkgs.gst-plugins-base
+      pkgs.gstreamer
     ]
     # audio and video share most dependencies, so we can just take audio
     ++ lib.optionals needsGst cfg.package.optional-dependencies.audio;
diff --git a/nixos/modules/services/x11/desktop-managers/enlightenment.nix b/nixos/modules/services/x11/desktop-managers/enlightenment.nix
index df132f95e95c..3c9d640ac19f 100644
--- a/nixos/modules/services/x11/desktop-managers/enlightenment.nix
+++ b/nixos/modules/services/x11/desktop-managers/enlightenment.nix
@@ -15,10 +15,10 @@ let
   cfg = xcfg.desktopManager.enlightenment;
 
   GST_PLUGIN_PATH = lib.makeSearchPathOutput "lib" "lib/gstreamer-1.0" [
-    pkgs.gst_all_1.gst-plugins-base
-    pkgs.gst_all_1.gst-plugins-good
-    pkgs.gst_all_1.gst-plugins-bad
-    pkgs.gst_all_1.gst-libav
+    pkgs.gst-plugins-base
+    pkgs.gst-plugins-good
+    pkgs.gst-plugins-bad
+    pkgs.gst-libav
   ];
 
 in
