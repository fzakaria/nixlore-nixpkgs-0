From: "Yan Cao" <yc@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ups: update ups-killpower service to ConfigExample book
Date: Fri, 10 Oct 2025 03:37:23 +0000
Message-ID: <450541.patch.d091b3012f5f@nixpkgs.nixlore.dev>
In-Reply-To: <450541@nixpkgs.nixlore.dev>
References: <450541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450541/commits/d091b3012f5f674c2120608fa4e9f7826c4896b8
X-GitHub-Login: tie-ling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update wantedBy and before service config: ConfigExample book from NUT
project recommends executing the UPS killpower command before
unmounting filesystems.

Fix Permission Denied error by using '-u root' flag with upsdrvctl

Remove ups-killpower service from system-ups.slice.  The killpower
command will not be executed if this service is in the
system-ups.slice.

Use a more descriptive description.
---
 nixos/modules/services/monitoring/ups.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/monitoring/ups.nix b/nixos/modules/services/monitoring/ups.nix
index 28a573eeccfd..fab28c06bf08 100644
--- a/nixos/modules/services/monitoring/ups.nix
+++ b/nixos/modules/services/monitoring/ups.nix
@@ -668,10 +668,9 @@ in
 
     systemd.services.ups-killpower = lib.mkIf (cfg.upsmon.settings.POWERDOWNFLAG != null) {
       enable = cfg.upsd.enable;
-      description = "UPS Kill Power";
-      wantedBy = [ "shutdown.target" ];
-      after = [ "shutdown.target" ];
-      before = [ "final.target" ];
+      description = "Initiate delayed UPS shutdown";
+      wantedBy = [ "final.target" ];
+      before = [ "umount.target" ];
       unitConfig = {
         ConditionPathExists = cfg.upsmon.settings.POWERDOWNFLAG;
         DefaultDependencies = "no";
@@ -679,8 +678,11 @@ in
       environment = envVars;
       serviceConfig = {
         Type = "oneshot";
-        ExecStart = "${cfg.package}/bin/upsdrvctl shutdown";
-        Slice = "system-ups.slice";
+        ExecStart = "${cfg.package}/bin/upsdrvctl -u root shutdown";
+        # ups-killpower should not be in the system-ups slice.
+        # If it is in a slice, the shutdown command
+        # will not be executed as a Late Shutdown Service
+        # Slice = "";
       };
     };
 
