From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/48] nixos/networkd: optionalAttrs for networking.iproute2 config set
Date: Tue, 07 Apr 2026 21:43:58 +0000
Message-ID: <507740.patch.c8efabd331bb@nixpkgs.nixlore.dev>
In-Reply-To: <507740@nixpkgs.nixlore.dev>
References: <507740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507740/commits/c8efabd331bb48c4d823ee1e4d33895081fa6447
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

networkd.nix sets networking.iproute2 options, defined in
config/iproute2.nix. Wrap with optionalAttrs to omit when
iproute2.nix isn't loaded.
---
 nixos/modules/system/boot/networkd.nix | 93 ++++++++++++++------------
 1 file changed, 49 insertions(+), 44 deletions(-)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index 1890f659965e..1e94008981c0 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -1,7 +1,7 @@
 {
   config,
-  lib,
   options,
+  lib,
   utils,
   ...
 }:
@@ -4223,57 +4223,62 @@ let
 
       { environment.etc = unitFiles; }
 
-      (mkIf config.systemd.network.enable {
+      (
+        mkIf config.systemd.network.enable {
 
-        users.users.systemd-network.group = "systemd-network";
+          users.users.systemd-network.group = "systemd-network";
 
-        systemd.additionalUpstreamSystemUnits = [
-          "systemd-networkd-wait-online.service"
-          "systemd-networkd-wait-online@.service"
-          "systemd-networkd.service"
-          "systemd-networkd.socket"
-          "systemd-networkd-resolve-hook.socket"
-          "systemd-networkd-varlink-metrics.socket"
-          "systemd-networkd-varlink.socket"
-          "systemd-networkd-persistent-storage.service"
-        ];
+          systemd.additionalUpstreamSystemUnits = [
+            "systemd-networkd-wait-online.service"
+            "systemd-networkd-wait-online@.service"
+            "systemd-networkd.service"
+            "systemd-networkd.socket"
+            "systemd-networkd-resolve-hook.socket"
+            "systemd-networkd-varlink-metrics.socket"
+            "systemd-networkd-varlink.socket"
+            "systemd-networkd-persistent-storage.service"
+          ];
 
         systemd.sockets.systemd-networkd-varlink-metrics.wantedBy = [ "sockets.target" ];
 
-        environment.etc."systemd/networkd.conf" = renderConfig cfg.config;
-
-        systemd.services.systemd-networkd =
-          let
-            isReloadableUnitFileName = unitFileName: strings.hasSuffix ".network" unitFileName;
-            reloadableUnitFiles = attrsets.filterAttrs (k: v: isReloadableUnitFileName k) unitFiles;
-            nonReloadableUnitFiles = attrsets.filterAttrs (k: v: !isReloadableUnitFileName k) unitFiles;
-            unitFileSources = unitFiles: map (x: x.source) (attrValues unitFiles);
-          in
-          {
-            wantedBy = [ "multi-user.target" ];
-            reloadTriggers = unitFileSources reloadableUnitFiles;
-            restartTriggers = unitFileSources nonReloadableUnitFiles ++ [
-              config.environment.etc."systemd/networkd.conf".source
-            ];
-            aliases = [ "dbus-org.freedesktop.network1.service" ];
-            notSocketActivated = true;
-            stopIfChanged = false;
-          };
-
-        networking.iproute2 = mkIf (cfg.config.addRouteTablesToIPRoute2 && cfg.config.routeTables != { }) {
-          enable = mkDefault true;
-          rttablesExtraConfig = ''
+          environment.etc."systemd/networkd.conf" = renderConfig cfg.config;
 
-            # Extra tables defined in NixOS systemd.networkd.config.routeTables.
-            ${concatStringsSep "\n" (
-              mapAttrsToList (name: number: "${toString number} ${name}") cfg.config.routeTables
-            )}
-          '';
-        };
+          systemd.services.systemd-networkd =
+            let
+              isReloadableUnitFileName = unitFileName: strings.hasSuffix ".network" unitFileName;
+              reloadableUnitFiles = attrsets.filterAttrs (k: v: isReloadableUnitFileName k) unitFiles;
+              nonReloadableUnitFiles = attrsets.filterAttrs (k: v: !isReloadableUnitFileName k) unitFiles;
+              unitFileSources = unitFiles: map (x: x.source) (attrValues unitFiles);
+            in
+            {
+              wantedBy = [ "multi-user.target" ];
+              reloadTriggers = unitFileSources reloadableUnitFiles;
+              restartTriggers = unitFileSources nonReloadableUnitFiles ++ [
+                config.environment.etc."systemd/networkd.conf".source
+              ];
+              aliases = [ "dbus-org.freedesktop.network1.service" ];
+              notSocketActivated = true;
+              stopIfChanged = false;
+            };
 
-        services.resolved.enable = mkDefault true;
+        }
+        // lib.optionalAttrs (options ? networking.iproute2) {
+          networking.iproute2 = mkIf (cfg.config.addRouteTablesToIPRoute2 && cfg.config.routeTables != { }) {
+            enable = mkDefault true;
+            rttablesExtraConfig = ''
+
+              # Extra tables defined in NixOS systemd.networkd.config.routeTables.
+              ${concatStringsSep "\n" (
+                mapAttrsToList (name: number: "${toString number} ${name}") cfg.config.routeTables
+              )}
+            '';
+          };
+        }
+        // {
+          services.resolved.enable = mkDefault true;
 
-      })
+        }
+      )
     ];
 
   stage1Options = {
