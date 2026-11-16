From: "LRFLEW" <LRFLEW@aol.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ups: update systemd service dependencies
Date: Mon, 16 Nov 2026 03:58:04 +0000
Message-ID: <588879.patch.ba8b8daaef37@nixpkgs.nixlore.dev>
In-Reply-To: <588879@nixpkgs.nixlore.dev>
References: <588879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588879/commits/ba8b8daaef377441f7611dae5d92502afb6f3003
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/ups.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/monitoring/ups.nix b/nixos/modules/services/monitoring/ups.nix
index 6995c9fe03d9..adc75ab7b3c9 100644
--- a/nixos/modules/services/monitoring/ups.nix
+++ b/nixos/modules/services/monitoring/ups.nix
@@ -603,7 +603,12 @@ in
       {
         enable = cfg.upsmon.enable;
         description = "Uninterruptible Power Supplies (Monitor)";
-        after = [ "network.target" ];
+        after = [
+          "local-fs.target"
+          "network.target"
+          "upsd.service"
+        ];
+        wants = [ "upsd.service" ];
         wantedBy = [ "multi-user.target" ];
         serviceConfig = {
           Type = "forking";
@@ -627,9 +632,13 @@ in
         enable = cfg.upsd.enable;
         description = "Uninterruptible Power Supplies (Daemon)";
         after = [
+          "local-fs.target"
           "network.target"
-          "upsmon.service"
+          "upsdrv.service"
         ];
+        wants = [ "upsdrv.service" ];
+        requires = [ "network.target" ];
+        before = [ "upsmon.service" ];
         wantedBy = [ "multi-user.target" ];
         serviceConfig = {
           Type = "forking";
@@ -651,7 +660,7 @@ in
     systemd.services.upsdrv = {
       enable = cfg.upsd.enable;
       description = "Uninterruptible Power Supplies (Register all UPS)";
-      after = [ "upsd.service" ];
+      after = [ "local-fs.target" ];
       wantedBy = [ "multi-user.target" ];
       serviceConfig = {
         Type = "oneshot";
