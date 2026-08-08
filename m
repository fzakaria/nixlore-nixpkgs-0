From: "Nikita Rudenko" <rudenkornk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/tests/networkmanager: extract wired hostapd service
Date: Sat, 08 Aug 2026 23:57:16 +0000
Message-ID: <550650.patch.dbf30de7ee17@nixpkgs.nixlore.dev>
In-Reply-To: <550650@nixpkgs.nixlore.dev>
References: <550650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550650/commits/dbf30de7ee17b18d3339f6ce7c0380bbb916530b
X-GitHub-Login: rudenkornk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/networking/router-eap.nix | 63 ++++++++++++++-------------
 1 file changed, 32 insertions(+), 31 deletions(-)

diff --git a/nixos/tests/networking/router-eap.nix b/nixos/tests/networking/router-eap.nix
index fac1e5b700f2..cd765af6d777 100644
--- a/nixos/tests/networking/router-eap.nix
+++ b/nixos/tests/networking/router-eap.nix
@@ -70,6 +70,37 @@ let
     };
   inherit (pkgs) lib;
   vlanIfs = lib.range 1 (lib.length config.virtualisation.vlans);
+  # The hostapd module is Wi-Fi focused, so retain a custom service for wired EAP tests.
+  wiredHostapdService =
+    let
+      hostapdConfig = builtins.toFile "hostapd.conf" ''
+        interface=eth1
+        driver=wired
+        logger_stdout=-1
+        logger_stdout_level=1
+        debug=2
+        dump_file=/tmp/hostapd.dump
+        ieee8021x=1
+        eap_reauth_period=3600
+        use_pae_group_addr=1
+        ##### RADIUS configuration ####################################################
+        own_ip_addr=127.0.0.1
+        nas_identifier=ap.example.com
+        auth_server_addr=127.0.0.1
+        auth_server_port=1812
+        auth_server_shared_secret=insecure
+      '';
+    in
+    {
+      description = "IEEE 802.11 Host Access-Point Daemon";
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        ExecStart = "${pkgs.hostapd}/bin/hostapd ${hostapdConfig}";
+        Restart = "always";
+        ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
+        RuntimeDirectory = "hostapd";
+      };
+    };
 in
 {
   virtualisation.vlans = [
@@ -112,35 +143,5 @@ in
     debug = true;
   };
 
-  # upstream nixpkgs hostapd is focused on Wifi
-  systemd.services.hostapd =
-    let
-      hostapdConfig = builtins.toFile "hostapd.conf" ''
-        interface=eth1
-        driver=wired
-        logger_stdout=-1
-        logger_stdout_level=1
-        debug=2
-        dump_file=/tmp/hostapd.dump
-        ieee8021x=1
-        eap_reauth_period=3600
-        use_pae_group_addr=1
-        ##### RADIUS configuration ####################################################
-        own_ip_addr=127.0.0.1
-        nas_identifier=ap.example.com
-        auth_server_addr=127.0.0.1
-        auth_server_port=1812
-        auth_server_shared_secret=insecure
-      '';
-    in
-    {
-      description = "IEEE 802.11 Host Access-Point Daemon";
-      wantedBy = [ "multi-user.target" ];
-      serviceConfig = {
-        ExecStart = "${pkgs.hostapd}/bin/hostapd ${hostapdConfig}";
-        Restart = "always";
-        ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
-        RuntimeDirectory = "hostapd";
-      };
-    };
+  systemd.services.hostapd = wiredHostapdService;
 }
