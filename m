From: "Jennifer Graul" <jgraul@relaix.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/netbox: remove obsolete housekeeping systemd-timer
Date: Tue, 03 Nov 2026 13:46:51 +0000
Message-ID: <582689.patch.2d3af58380be@nixpkgs.nixlore.dev>
In-Reply-To: <582689@nixpkgs.nixlore.dev>
References: <582689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582689/commits/2d3af58380be6d79c414487690d905440d709bd0
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The housekeeping systemd unit got removed in #563496. This commit also
removes the systemd timer for it.
---
 nixos/modules/services/web-apps/netbox.nix | 19 -------------------
 1 file changed, 19 deletions(-)

diff --git a/nixos/modules/services/web-apps/netbox.nix b/nixos/modules/services/web-apps/netbox.nix
index 22ff64c36f5a..90c47fecbc2a 100644
--- a/nixos/modules/services/web-apps/netbox.nix
+++ b/nixos/modules/services/web-apps/netbox.nix
@@ -744,25 +744,6 @@ in
             };
           };
 
-        systemd.timers.netbox-housekeeping = {
-          description = "Run NetBox housekeeping job";
-          documentation = [ "https://netboxlabs.com/docs/netbox/" ];
-
-          wantedBy = [ "multi-user.target" ];
-
-          after = [
-            "network-online.target"
-            "netbox.service"
-          ];
-          wants = [ "network-online.target" ];
-
-          timerConfig = {
-            OnCalendar = "daily";
-            AccuracySec = "1h";
-            Persistent = true;
-          };
-        };
-
         users.users.netbox = {
           home = "${cfg.dataDir}";
           isSystemUser = true;
