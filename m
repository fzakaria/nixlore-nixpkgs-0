From: "khartahk" <khartahk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/netdata: add setting openFirewall
Date: Tue, 25 Nov 2025 16:46:50 +0000
Message-ID: <464984.patch.48f5eed15a43@nixpkgs.nixlore.dev>
In-Reply-To: <464984@nixpkgs.nixlore.dev>
References: <464984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464984/commits/48f5eed15a43bebe952ab108c9c023532cde206b
X-GitHub-Login: khartahk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable access to web ui when firewall is enabled.
---
 nixos/modules/services/monitoring/netdata.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
index 6c53a3bb8315..721050225fc2 100644
--- a/nixos/modules/services/monitoring/netdata.nix
+++ b/nixos/modules/services/monitoring/netdata.nix
@@ -229,6 +229,14 @@ in
         '';
       };
 
+      openFirewall = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Open firewall port 19999 for netdata web interface.
+        '';
+      };
+
       deadlineBeforeStopSec = lib.mkOption {
         type = lib.types.int;
         default = 120;
@@ -269,6 +277,8 @@ in
     environment.etc."netdata/netdata.conf".source = configFile;
     environment.etc."netdata/conf.d".source = configDirectory;
 
+    networking.firewall.allowedTCPPorts = lib.optional cfg.openFirewall 19999;
+
     systemd.tmpfiles.settings = lib.mkIf cfg.package.withNdsudo {
       "95-netdata-ndsudo" = {
         "/var/lib/netdata/ndsudo" = {
