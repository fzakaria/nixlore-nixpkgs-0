From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/v4l2-relayd: fix shellcheck warnings
Date: Tue, 15 Sep 2026 21:47:33 +0000
Message-ID: <563721.patch.cfdae759b730@nixpkgs.nixlore.dev>
In-Reply-To: <563721@nixpkgs.nixlore.dev>
References: <563721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563721/commits/cfdae759b730289100bbc0028e8956a6b7a26a87
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/video/v4l2-relayd.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/video/v4l2-relayd.nix b/nixos/modules/services/video/v4l2-relayd.nix
index c72a3cc2f52f..a0aeb6c424b8 100644
--- a/nixos/modules/services/video/v4l2-relayd.nix
+++ b/nixos/modules/services/video/v4l2-relayd.nix
@@ -200,20 +200,20 @@ in
               "video/x-raw,format=${instance.output.format}"
               "queue"
             ]
-            ++ [ "v4l2sink name=v4l2sink device=$(cat $V4L2_DEVICE_FILE)" ];
+            ++ [ "v4l2sink name=v4l2sink device=$(cat \"$V4L2_DEVICE_FILE\")" ];
           in
           ''
             exec ${pkgs.v4l2-relayd}/bin/v4l2-relayd -i "${instance.input.pipeline}" -o "${concatStringsSep " ! " outputPipeline}"
           '';
 
         preStart = ''
-          mkdir -p $(dirname $V4L2_DEVICE_FILE)
-          ${kernelPackages.v4l2loopback.bin}/bin/v4l2loopback-ctl add -x 1 -b ${toString instance.bufferCount} -n "${instance.cardLabel}" > $V4L2_DEVICE_FILE
+          mkdir -p "$(dirname "$V4L2_DEVICE_FILE")"
+          ${kernelPackages.v4l2loopback.bin}/bin/v4l2loopback-ctl add -x 1 -b ${toString instance.bufferCount} -n "${instance.cardLabel}" > "$V4L2_DEVICE_FILE"
         '';
 
         postStop = ''
-          ${kernelPackages.v4l2loopback.bin}/bin/v4l2loopback-ctl delete $(cat $V4L2_DEVICE_FILE)
-          rm -rf $(dirname $V4L2_DEVICE_FILE)
+          ${kernelPackages.v4l2loopback.bin}/bin/v4l2loopback-ctl delete "$(cat "$V4L2_DEVICE_FILE")"
+          rm -rf "$(dirname "$V4L2_DEVICE_FILE")"
         '';
       };
 
