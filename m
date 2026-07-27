From: "bokicoder" <1556588440@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/psd: refactor
Date: Mon, 27 Jul 2026 17:21:11 +0000
Message-ID: <546369.patch.8326d64a480f@nixpkgs.nixlore.dev>
In-Reply-To: <546369@nixpkgs.nixlore.dev>
References: <546369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546369/commits/8326d64a480ffad4ad656db77e8cc0018dc97fd2
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/desktops/profile-sync-daemon.nix | 68 +++----------------
 1 file changed, 10 insertions(+), 58 deletions(-)

diff --git a/nixos/modules/services/desktops/profile-sync-daemon.nix b/nixos/modules/services/desktops/profile-sync-daemon.nix
index 4dccffc6debe..b0d611408f89 100644
--- a/nixos/modules/services/desktops/profile-sync-daemon.nix
+++ b/nixos/modules/services/desktops/profile-sync-daemon.nix
@@ -31,66 +31,18 @@ in
   };
 
   config = lib.mkIf cfg.enable {
-    systemd = {
-      user = {
-        services = {
-          psd = {
-            enable = true;
-            description = "Profile Sync daemon";
-            wants = [ "psd-resync.service" ];
-            wantedBy = [ "default.target" ];
-            path = with pkgs; [
-              rsync
-              kmod
-              gawk
-              net-tools
-              util-linux
-              profile-sync-daemon
-            ];
-            unitConfig = {
-              RequiresMountsFor = [ "/home/" ];
-            };
-            serviceConfig = {
-              Type = "oneshot";
-              RemainAfterExit = "yes";
-              ExecStart = "${pkgs.profile-sync-daemon}/bin/profile-sync-daemon sync";
-              ExecStop = "${pkgs.profile-sync-daemon}/bin/profile-sync-daemon unsync";
-            };
-          };
+    environment.systemPackages = [ pkgs.profile-sync-daemon ];
 
-          psd-resync = {
-            enable = true;
-            description = "Timed profile resync";
-            after = [ "psd.service" ];
-            wants = [ "psd-resync.timer" ];
-            partOf = [ "psd.service" ];
-            wantedBy = [ "default.target" ];
-            path = with pkgs; [
-              rsync
-              kmod
-              gawk
-              net-tools
-              util-linux
-              profile-sync-daemon
-            ];
-            serviceConfig = {
-              Type = "oneshot";
-              ExecStart = "${pkgs.profile-sync-daemon}/bin/profile-sync-daemon resync";
-            };
-          };
-        };
+    systemd.packages = [ pkgs.profile-sync-daemon ];
 
-        timers.psd-resync = {
-          description = "Timer for profile sync daemon - ${cfg.resyncTimer}";
-          partOf = [
-            "psd-resync.service"
-            "psd.service"
-          ];
-
-          timerConfig = {
-            OnUnitActiveSec = "${cfg.resyncTimer}";
-          };
-        };
+    systemd.user = {
+      services.psd = {
+        wantedBy = [ "default.target" ];
+        enableDefaultPath = false;
+      };
+      timers.psd-resync.timerConfig = {
+        OnCalendar = "";
+        OnUnitActiveSec = cfg.resyncTimer;
       };
     };
   };
