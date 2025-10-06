From: "Ali Rizvi" <contact@frontear.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/networkmanager: commonify mac address module options
Date: Mon, 06 Oct 2025 19:59:50 +0000
Message-ID: <449238.patch.785500748231@nixpkgs.nixlore.dev>
In-Reply-To: <449238@nixpkgs.nixlore.dev>
References: <449238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449238/commits/78550074823171ca9b3eced2695717fe673f6085
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/networkmanager/default.nix     | 64 +--------------
 .../networking/networkmanager/mac-address.nix | 81 +++++++++++++++++++
 2 files changed, 83 insertions(+), 62 deletions(-)
 create mode 100644 nixos/modules/services/networking/networkmanager/mac-address.nix

diff --git a/nixos/modules/services/networking/networkmanager/default.nix b/nixos/modules/services/networking/networkmanager/default.nix
index 12218362adcc..c00255df7cf3 100644
--- a/nixos/modules/services/networking/networkmanager/default.nix
+++ b/nixos/modules/services/networking/networkmanager/default.nix
@@ -28,7 +28,6 @@ let
     };
     connection = cfg.connectionConfig;
     device = {
-      "wifi.scan-rand-mac-address" = cfg.wifi.scanRandMacAddress;
       "wifi.backend" = cfg.wifi.backend;
     };
   } cfg.settings;
@@ -77,52 +76,6 @@ let
     pre-down = "pre-down.d/";
   };
 
-  macAddressOptWifi = lib.mkOption {
-    type = lib.types.either lib.types.str (
-      lib.types.enum [
-        "permanent"
-        "preserve"
-        "random"
-        "stable"
-        "stable-ssid"
-      ]
-    );
-    default = "preserve";
-    example = "00:11:22:33:44:55";
-    description = ''
-      Set the MAC address of the interface.
-
-      - `"XX:XX:XX:XX:XX:XX"`: MAC address of the interface
-      - `"permanent"`: Use the permanent MAC address of the device
-      - `"preserve"`: Don’t change the MAC address of the device upon activation
-      - `"random"`: Generate a randomized value upon each connect
-      - `"stable"`: Generate a stable, hashed MAC address
-      - `"stable-ssid"`: Generate a stable MAC addressed based on Wi-Fi network
-    '';
-  };
-
-  macAddressOptEth = lib.mkOption {
-    type = lib.types.either lib.types.str (
-      lib.types.enum [
-        "permanent"
-        "preserve"
-        "random"
-        "stable"
-      ]
-    );
-    default = "preserve";
-    example = "00:11:22:33:44:55";
-    description = ''
-      Set the MAC address of the interface.
-
-      - `"XX:XX:XX:XX:XX:XX"`: MAC address of the interface
-      - `"permanent"`: Use the permanent MAC address of the device
-      - `"preserve"`: Don’t change the MAC address of the device upon activation
-      - `"random"`: Generate a randomized value upon each connect
-      - `"stable"`: Generate a stable, hashed MAC address
-    '';
-  };
-
   concatPluginAttrs = attr: lib.concatMap (plugin: plugin.${attr} or [ ]) cfg.plugins;
   pluginRuntimeDeps = concatPluginAttrs "networkManagerRuntimeDeps";
   pluginDbusDeps = concatPluginAttrs "networkManagerDbusDeps";
@@ -140,6 +93,8 @@ in
 {
   imports = [
     ./backwards-compat.nix
+
+    ./mac-address.nix
   ];
 
   meta = {
@@ -303,11 +258,7 @@ in
         '';
       };
 
-      ethernet.macAddress = macAddressOptEth;
-
       wifi = {
-        macAddress = macAddressOptWifi;
-
         backend = lib.mkOption {
           type = lib.types.enum [
             "wpa_supplicant"
@@ -327,15 +278,6 @@ in
             Whether to enable Wi-Fi power saving.
           '';
         };
-
-        scanRandMacAddress = lib.mkOption {
-          type = lib.types.bool;
-          default = true;
-          description = ''
-            Whether to enable MAC address randomization of a Wi-Fi device
-            during scanning.
-          '';
-        };
       };
 
       dns = lib.mkOption {
@@ -625,8 +567,6 @@ in
         modemmanager.enable = lib.mkDefault true;
 
         networkmanager.connectionConfig = {
-          "ethernet.cloned-mac-address" = cfg.ethernet.macAddress;
-          "wifi.cloned-mac-address" = cfg.wifi.macAddress;
           "wifi.powersave" = lib.mkIf (cfg.wifi.powersave != null) (if cfg.wifi.powersave then 3 else 2);
         };
       }
diff --git a/nixos/modules/services/networking/networkmanager/mac-address.nix b/nixos/modules/services/networking/networkmanager/mac-address.nix
new file mode 100644
index 000000000000..63753311efc2
--- /dev/null
+++ b/nixos/modules/services/networking/networkmanager/mac-address.nix
@@ -0,0 +1,81 @@
+{
+  config,
+  lib,
+  ...
+}:
+let
+  cfg = config.networking.networkmanager;
+
+  mkMacAddressOption =
+    {
+      forWifi ? false,
+    }:
+    lib.mkOption {
+      default = "preserve";
+      example = "00:11:22:33:44:55";
+
+      description = ''
+        Set the MAC address of the interface.
+
+        - `"XX:XX:XX:XX:XX:XX"`: MAC address of the interface
+        - `"permanent"`: Use the permanent MAC address of the device
+        - `"preserve"`: Don't change the MAC address of the device upon activation
+        - `"random"`: Generate a randomized value upon each connect
+        - `"stable"`: Generate a stable, hashed MAC address
+      ''
+      ++ lib.optionals forWifi ''
+        - `"stable-ssid"`: Generate a stable MAC addressed based on Wi-Fi network
+      '';
+
+      type = lib.types.either lib.types.str (
+        lib.types.enum [
+          "permanent"
+          "preserve"
+          "random"
+          "stable"
+        ]
+        ++ lib.optionals forWifi [
+          "stable-ssid"
+        ]
+      );
+
+    };
+in
+{
+  options = {
+    networking.networkmanager = {
+      ethernet.macAddress = mkMacAddressOption {
+        forWifi = false;
+      };
+
+      wifi = {
+        macAddress = mkMacAddressOption {
+          forWifi = true;
+        };
+
+        scanRandMacAddress = lib.mkOption {
+          default = true;
+          description = ''
+            Whether to enable MAC address randomization of a Wi-Fi device
+            during scanning.
+          '';
+
+          type = lib.types.bool;
+        };
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    networking.networkmanager = {
+      connectionConfig = {
+        "ethernet.cloned-mac-address" = cfg.ethernet.macAddress;
+        "wifi.cloned-mac-address" = cfg.wifi.macAddress;
+      };
+
+      settings = {
+        device."wifi.scan-rand-mac-address" = cfg.wifi.scanRandMacAddress;
+      };
+    };
+  };
+}
