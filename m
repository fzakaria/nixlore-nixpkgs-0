From: "Fabio Bittner" <fabio@bittner.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/v4l2-relayd: stop rate limiting expected restarts
Date: Sun, 27 Sep 2026 15:58:10 +0000
Message-ID: <567542.patch.4e71acfd8571@nixpkgs.nixlore.dev>
In-Reply-To: <567542@nixpkgs.nixlore.dev>
References: <567542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567542/commits/4e71acfd857102b3be4c05173e921b6652428548
X-GitHub-Login: fabiobittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

v4l2-relayd ends its pipeline whenever the last consumer of the loopback
device disconnects and relies on Restart=always to come back, so a
restart is routine rather than a failure. systemd's default allowance of
five starts per ten seconds does not fit that: a few consumers opening
and closing the device in quick succession exhaust it and leave the unit
failed.

    v4l2-relayd-ipu6.service: Start request repeated too quickly.
    v4l2-relayd-ipu6.service: Failed with result 'start-limit-hit'.

The camera is then gone until someone resets the unit by hand, and with
hardware.ipu6 that means gone for every application, since the module
also hides the raw nodes from WirePlumber. On a convertible, tilting the
screen was enough to trigger it.

Drop the rate limit and restart a little more slowly instead.
---
 nixos/modules/services/video/v4l2-relayd.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/video/v4l2-relayd.nix b/nixos/modules/services/video/v4l2-relayd.nix
index 53c051bdea77..c72a3cc2f52f 100644
--- a/nixos/modules/services/video/v4l2-relayd.nix
+++ b/nixos/modules/services/video/v4l2-relayd.nix
@@ -168,11 +168,15 @@ in
         serviceConfig = {
           Type = "simple";
           Restart = "always";
+          RestartSec = "1s";
           PrivateNetwork = true;
           PrivateTmp = true;
           LimitNPROC = 1;
         };
 
+        # the relay exits whenever its last consumer goes, so restarts are routine
+        startLimitIntervalSec = 0;
+
         environment = {
           GST_PLUGIN_PATH = makeSearchPathOutput "lib" "lib/gstreamer-1.0" (gst ++ instance.extraPackages);
           V4L2_DEVICE_FILE = "/run/v4l2-relayd-${instance.name}/device";
