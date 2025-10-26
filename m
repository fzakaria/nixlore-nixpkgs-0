From: "Bryan Honof" <bryanhonof@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gst_all_1: convert to scope
Date: Sun, 26 Oct 2025 17:06:43 +0000
Message-ID: <455935.patch.ff163568177f@nixpkgs.nixlore.dev>
In-Reply-To: <455935@nixpkgs.nixlore.dev>
References: <455935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455935/commits/ff163568177f5e899bbb776a9569422a388817b6
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These packages make sense, at least to me, to live inside of a scope. That way
we can also extend the scope with other gst plugins without too much hassel.
---
 .../libraries/gstreamer/default.nix           | 61 +++++++++----------
 pkgs/top-level/all-packages.nix               |  6 +-
 2 files changed, 30 insertions(+), 37 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/default.nix b/pkgs/development/libraries/gstreamer/default.nix
index a33b23e18275..366e6d67d461 100644
--- a/pkgs/development/libraries/gstreamer/default.nix
+++ b/pkgs/development/libraries/gstreamer/default.nix
@@ -1,52 +1,49 @@
 {
   config,
   lib,
-  callPackage,
-  ipu6ep-camera-hal,
-  ipu6epmtl-camera-hal,
+  newScope,
   apple-sdk,
 }:
 
-let
-  apple-sdk_gstreamer = apple-sdk;
-in
-{
-  inherit apple-sdk_gstreamer;
+lib.makeScope newScope (
+  self:
+  let
+    inherit (self) callPackage;
+  in
+  {
+    apple-sdk_gstreamer = apple-sdk;
 
-  gstreamer = callPackage ./core { };
+    gstreamer = callPackage ./core { };
 
-  gstreamermm = callPackage ./gstreamermm { };
+    gstreamermm = callPackage ./gstreamermm { };
 
-  gst-plugins-base = callPackage ./base { };
+    gst-plugins-base = callPackage ./base { };
 
-  gst-plugins-good = callPackage ./good { };
+    gst-plugins-good = callPackage ./good { };
 
-  gst-plugins-bad = callPackage ./bad { };
+    gst-plugins-bad = callPackage ./bad { };
 
-  gst-plugins-ugly = callPackage ./ugly { };
+    gst-plugins-ugly = callPackage ./ugly { };
 
-  gst-plugins-rs = callPackage ./rs { };
+    gst-plugins-rs = callPackage ./rs { };
 
-  gst-rtsp-server = callPackage ./rtsp-server { };
+    gst-rtsp-server = callPackage ./rtsp-server { };
 
-  gst-libav = callPackage ./libav { };
+    gst-libav = callPackage ./libav { };
 
-  gst-devtools = callPackage ./devtools { };
+    gst-devtools = callPackage ./devtools { };
 
-  gst-editing-services = callPackage ./ges { };
+    gst-editing-services = callPackage ./ges { };
 
-  gst-vaapi = callPackage ./vaapi { };
+    gst-vaapi = callPackage ./vaapi { };
 
-  icamerasrc-ipu6 = callPackage ./icamerasrc { };
-  icamerasrc-ipu6ep = callPackage ./icamerasrc {
-    ipu6-camera-hal = ipu6ep-camera-hal;
-  };
-  icamerasrc-ipu6epmtl = callPackage ./icamerasrc {
-    ipu6-camera-hal = ipu6epmtl-camera-hal;
-  };
+    icamerasrc-ipu6 = callPackage ./icamerasrc { };
+    icamerasrc-ipu6ep = callPackage ./icamerasrc { };
+    icamerasrc-ipu6epmtl = callPackage ./icamerasrc { };
 
-  # note: gst-python is in ../../python-modules/gst-python - called under python3Packages
-}
-// lib.optionalAttrs config.allowAliases {
-  gst-plugins-viperfx = throw "'gst_all_1.gst-plugins-viperfx' was removed as it is broken and not maintained upstream"; # Added 2024-12-16
-}
+    # note: gst-python is in ../../python-modules/gst-python - called under python3Packages
+  }
+  // lib.optionalAttrs config.allowAliases {
+    gst-plugins-viperfx = throw "'gst_all_1.gst-plugins-viperfx' was removed as it is broken and not maintained upstream"; # Added 2024-12-16
+  }
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b7990bb24c46..4b60b26db7e4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7328,11 +7328,7 @@ with pkgs;
 
   gsettings-qt = libsForQt5.callPackage ../development/libraries/gsettings-qt { };
 
-  gst_all_1 = recurseIntoAttrs (
-    callPackage ../development/libraries/gstreamer {
-      callPackage = newScope gst_all_1;
-    }
-  );
+  gst_all_1 = recurseIntoAttrs (callPackage ../development/libraries/gstreamer { });
 
   gnutls = callPackage ../development/libraries/gnutls {
     util-linux = util-linuxMinimal; # break the cyclic dependency
