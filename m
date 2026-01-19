From: "Christoph Honal" <christoph.honal@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] icamerasrc: fix platform-specific ipu6-camera-hal variants
Date: Mon, 19 Jan 2026 23:54:38 +0000
Message-ID: <481796.patch.2e3715a6520c@nixpkgs.nixlore.dev>
In-Reply-To: <481796@nixpkgs.nixlore.dev>
References: <481796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481796/commits/2e3715a6520c4c7f643d0708a32ed81e4dc279c4
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The icamerasrc-ipu6ep and icamerasrc-ipu6epmtl packages were not using their platform-specific camera-hal variants, causing them to use the default ipu6 (Tiger Lake) HAL instead of the correct ipu6ep (Alder Lake/Raptor Lake) or ipu6epmtl (Meteor Lake) HAL.
---
 pkgs/development/libraries/gstreamer/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/default.nix b/pkgs/development/libraries/gstreamer/default.nix
index 366e6d67d461..b41e8192aaa4 100644
--- a/pkgs/development/libraries/gstreamer/default.nix
+++ b/pkgs/development/libraries/gstreamer/default.nix
@@ -3,6 +3,8 @@
   lib,
   newScope,
   apple-sdk,
+  ipu6ep-camera-hal,
+  ipu6epmtl-camera-hal,
 }:
 
 lib.makeScope newScope (
@@ -38,8 +40,12 @@ lib.makeScope newScope (
     gst-vaapi = callPackage ./vaapi { };
 
     icamerasrc-ipu6 = callPackage ./icamerasrc { };
-    icamerasrc-ipu6ep = callPackage ./icamerasrc { };
-    icamerasrc-ipu6epmtl = callPackage ./icamerasrc { };
+    icamerasrc-ipu6ep = callPackage ./icamerasrc {
+      ipu6-camera-hal = ipu6ep-camera-hal;
+    };
+    icamerasrc-ipu6epmtl = callPackage ./icamerasrc {
+      ipu6-camera-hal = ipu6epmtl-camera-hal;
+    };
 
     # note: gst-python is in ../../python-modules/gst-python - called under python3Packages
   }
