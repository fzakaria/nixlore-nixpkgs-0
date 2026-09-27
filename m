From: "Fabio Bittner" <fabio@bittner.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/v4l2-relayd: create the loopback device with enough buffers
Date: Sun, 27 Sep 2026 15:58:09 +0000
Message-ID: <567542.patch.14c9cb7e4f10@nixpkgs.nixlore.dev>
In-Reply-To: <567542@nixpkgs.nixlore.dev>
References: <567542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567542/commits/14c9cb7e4f1010c85e909ed7014811d27c99b363
X-GitHub-Login: fabiobittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

v4l2loopback allocates two buffers by default, which is not enough for
GStreamer to keep writing while a consumer holds one. The sink runs out,
fails to allocate, and ends the pipeline:

    v4l2bufferpool <v4l2sink:pool0:sink> failed to allocate buffer
    basesrc <appsrc> error: Internal data stream error.
    V4L2_RELAYD output_pipeline_bus_call: Internal data stream error.

v4l2-relayd exits and gets restarted, so on an IPU6 laptop the sensor
powers off and on again every few seconds, camera indicator light and
all. Pass a buffer count when creating the device and make it
configurable per instance.

Tested on a ThinkPad X1 Yoga Gen 8 (OV2740 behind IPU6, ipu6ep): with
eight buffers an active relay runs for minutes where it used to die
within seconds.

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 nixos/modules/hardware/video/webcam/ipu6.nix |  4 +++-
 nixos/modules/services/video/v4l2-relayd.nix | 11 ++++++++++-
 2 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/hardware/video/webcam/ipu6.nix b/nixos/modules/hardware/video/webcam/ipu6.nix
index d00c1a6e0952..93f187e4e57b 100644
--- a/nixos/modules/hardware/video/webcam/ipu6.nix
+++ b/nixos/modules/hardware/video/webcam/ipu6.nix
@@ -118,7 +118,9 @@ in
       preStart = mkForce ''
         mkdir -p "$(dirname "$V4L2_DEVICE_FILE")"
         ${config.boot.kernelPackages.v4l2loopback.bin}/bin/v4l2loopback-ctl \
-          add --name "Intel MIPI Camera" --exclusive-caps=1 ${toString cfg.videoDeviceNumber} || [ $? -eq 17 ]
+          add --name "Intel MIPI Camera" --exclusive-caps=1 \
+          --buffers ${toString config.services.v4l2-relayd.instances.ipu6.bufferCount} \
+          ${toString cfg.videoDeviceNumber} || [ $? -eq 17 ]
         echo /dev/video${toString cfg.videoDeviceNumber} > "$V4L2_DEVICE_FILE"
       '';
       postStop = mkForce ''
diff --git a/nixos/modules/services/video/v4l2-relayd.nix b/nixos/modules/services/video/v4l2-relayd.nix
index 654c4a0aa272..53c051bdea77 100644
--- a/nixos/modules/services/video/v4l2-relayd.nix
+++ b/nixos/modules/services/video/v4l2-relayd.nix
@@ -52,6 +52,15 @@ let
           '';
         };
 
+        bufferCount = mkOption {
+          type = types.ints.positive;
+          default = 8;
+          description = ''
+            How many buffers to allocate for the v4l2loopback device.
+            The program default of 2 is not enough for consuming GStreamer.
+          '';
+        };
+
         cardLabel = mkOption {
           type = types.str;
           description = ''
@@ -195,7 +204,7 @@ in
 
         preStart = ''
           mkdir -p $(dirname $V4L2_DEVICE_FILE)
-          ${kernelPackages.v4l2loopback.bin}/bin/v4l2loopback-ctl add -x 1 -n "${instance.cardLabel}" > $V4L2_DEVICE_FILE
+          ${kernelPackages.v4l2loopback.bin}/bin/v4l2loopback-ctl add -x 1 -b ${toString instance.bufferCount} -n "${instance.cardLabel}" > $V4L2_DEVICE_FILE
         '';
 
         postStop = ''
