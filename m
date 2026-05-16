From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/speedify: drop
Date: Sat, 16 May 2026 14:16:24 +0000
Message-ID: <520939.patch.406ac1f4665c@nixpkgs.nixlore.dev>
In-Reply-To: <520939@nixpkgs.nixlore.dev>
References: <520939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520939/commits/406ac1f4665c71fbf7351691b6385433916ae215
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2511.section.md   |  2 +-
 nixos/modules/module-list.nix                 |  1 -
 nixos/modules/rename.nix                      |  3 +
 .../modules/services/networking/speedify.nix  | 59 -------------------
 4 files changed, 4 insertions(+), 61 deletions(-)
 delete mode 100644 nixos/modules/services/networking/speedify.nix

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index d84ab817d727..fe197f65d038 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -167,7 +167,7 @@
 
 - [SuiteNumérique Meet](https://github.com/suitenumerique/meet), an open source alternative to Google Meet and Zoom powered by LiveKit. It features HD video calls, screen sharing, and chat features. Available as [services.lasuite-meet](#opt-services.lasuite-meet.enable).
 
-- [Speedify](https://speedify.com/), a proprietary VPN which allows combining multiple internet connections (Wi-Fi, 4G, 5G, Ethernet, Starlink, Satellite, and more) to improve the stability, speed, and security of online experiences. Available as [services.speedify](#opt-services.speedify.enable).
+- [Speedify](https://speedify.com/), a proprietary VPN which allows combining multiple internet connections (Wi-Fi, 4G, 5G, Ethernet, Starlink, Satellite, and more) to improve the stability, speed, and security of online experiences. Available as `opt-services.speedify.enable`.
 
 - [Spoolman](https://github.com/Donkie/Spoolman), a inventory management system for Filament spools. Available as [services.spoolman](#opt-services.spoolman.enable).
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 718fb29d4d8d..8ba1ae633f3b 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1397,7 +1397,6 @@
   ./services/networking/soju.nix
   ./services/networking/solanum.nix
   ./services/networking/spacecookie.nix
-  ./services/networking/speedify.nix
   ./services/networking/spiped.nix
   ./services/networking/squid.nix
   ./services/networking/ssh/sshd.nix
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index a66a9bd5b929..92c03540b883 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -343,6 +343,9 @@ in
     (mkRemovedOptionModule [ "services" "sourcehut" ] ''
       The sourcehut packages and the corresponding module have been removed due to being broken and unmaintained.
     '')
+    (mkRemovedOptionModule [ "services" "speedify" ] ''
+      The speedify package and the corresponding module have been removed due to being broken and unmaintained.
+    '')
     (mkRemovedOptionModule [ "services" "tvheadend" ]
       "The tvheadend package and the corresponding module have been removed as nobody was willing to maintain them and they were stuck on an unmaintained version that required FFmpeg 4; please see https://github.com/NixOS/nixpkgs/pull/332259 if you are interested in maintaining a newer version."
     )
diff --git a/nixos/modules/services/networking/speedify.nix b/nixos/modules/services/networking/speedify.nix
deleted file mode 100644
index a1291d4ad732..000000000000
--- a/nixos/modules/services/networking/speedify.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-let
-  cfg = config.services.speedify;
-in
-{
-  options.services.speedify = {
-    enable = lib.mkOption {
-      type = lib.types.bool;
-      default = false;
-      description = ''
-        This option enables Speedify daemon.
-        This sets {option}`networking.firewall.checkReversePath` to "loose", which might be undesirable for security.
-      '';
-    };
-
-    package = lib.mkPackageOption pkgs "speedify" { };
-  };
-
-  config = lib.mkIf cfg.enable {
-    boot.kernelModules = [ "tun" ];
-
-    networking.firewall.checkReversePath = "loose";
-
-    systemd.services.speedify = {
-      description = "Speedify Service";
-      wantedBy = [ "multi-user.target" ];
-      wants = [
-        "network.target"
-        "network-online.target"
-      ];
-      after = [
-        "network-online.target"
-      ]
-      ++ lib.optional config.networking.networkmanager.enable "NetworkManager.service";
-      path = [
-        pkgs.procps
-        pkgs.nettools
-      ];
-      serviceConfig = {
-        ExecStart = "${cfg.package}/share/speedify/SpeedifyStartup.sh";
-        ExecStop = "${cfg.package}/share/speedify/SpeedifyShutdown.sh";
-        Restart = "on-failure";
-        RestartSec = 5;
-        TimeoutStartSec = 30;
-        TimeoutStopSec = 30;
-        Type = "forking";
-      };
-    };
-  };
-
-  meta.maintainers = with lib.maintainers; [
-    zahrun
-  ];
-}
