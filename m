From: "Giacomo Di Clerico" <giacomodiclerico@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/iwd: do not start at boot when used as NetworkManager backend
Date: Wed, 16 Sep 2026 15:48:56 +0000
Message-ID: <563952.patch.d13ebcc2a563@nixpkgs.nixlore.dev>
In-Reply-To: <563952@nixpkgs.nixlore.dev>
References: <563952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563952/commits/d13ebcc2a56323500655b08b1088a64f88bd7819
X-GitHub-Login: MishowHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When NetworkManager is configured with `wifi.backend = "iwd"`, it initiates
communication with iwd on-demand via D-Bus activation (`net.connman.iwd`).

Eagerly starting `iwd.service` at boot (`wantedBy = [ "multi-user.target" ]`)
races with the kernel and udev creating the wireless interface (`wlan0`).
Because the NixOS module enables `DriverQuirks.DefaultInterface = "?*"` in this
mode, iwd attempts to bind an interface immediately, logs:
  "No default interface for wiphy 0"
and never retries when udev finishes creating the interface moments later.

Fix this by omitting `multi-user.target` from `wantedBy` when NetworkManager
is enabled with `wifi.backend = "iwd"`, leaving iwd to be started on-demand by
NetworkManager via D-Bus activation once the wireless device exists.

Closes #551427
---
 nixos/modules/services/networking/iwd.nix | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/networking/iwd.nix b/nixos/modules/services/networking/iwd.nix
index 6da0c2ae424c..83cf6e3e1862 100644
--- a/nixos/modules/services/networking/iwd.nix
+++ b/nixos/modules/services/networking/iwd.nix
@@ -11,19 +11,19 @@ let
     mkPackageOption
     mkIf
     mkOption
-    recursiveUpdate
     optionalAttrs
+    recursiveUpdate
     ;
 
   cfg = config.networking.wireless.iwd;
   ini = pkgs.formats.ini { };
-  defaults =
-    with config.networking.networkmanager;
-    optionalAttrs (enable && (wifi.backend == "iwd")) {
-      # without DefaultInterface, sometimes wlan0 simply goes AWOL with NetworkManager
-      # https://iwd.wiki.kernel.org/interface_lifecycle#interface_management_in_iwd
-      DriverQuirks.DefaultInterface = "?*";
-    };
+  isNetworkManagerBackend =
+    config.networking.networkmanager.enable && config.networking.networkmanager.wifi.backend == "iwd";
+  defaults = optionalAttrs isNetworkManagerBackend {
+    # without DefaultInterface, sometimes wlan0 simply goes AWOL with NetworkManager
+    # https://iwd.wiki.kernel.org/interface_lifecycle#interface_management_in_iwd
+    DriverQuirks.DefaultInterface = "?*";
+  };
   configFile = ini.generate "main.conf" (recursiveUpdate defaults cfg.settings);
 
 in
@@ -85,7 +85,11 @@ in
 
     systemd.services.iwd = {
       path = [ config.networking.resolvconf.package ];
-      wantedBy = [ "multi-user.target" ];
+      # When NetworkManager is used with the iwd backend, iwd is started on-demand
+      # via D-Bus activation by NetworkManager. Starting iwd eagerly at boot causes
+      # a race condition with udev interface initialization when DefaultInterface
+      # quirk is active.
+      wantedBy = mkIf (!isNetworkManagerBackend) [ "multi-user.target" ];
       restartTriggers = [ configFile ];
       serviceConfig.ReadWritePaths = "-/etc/resolv.conf";
     };
