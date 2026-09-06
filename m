From: "VykosMolt" <illjaesterhazy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/supplicant: order handoffs from catch-all instances
Date: Sun, 06 Sep 2026 19:53:07 +0000
Message-ID: <560660.patch.ea9e543dbaf5@nixpkgs.nixlore.dev>
In-Reply-To: <560660@nixpkgs.nixlore.dev>
References: <560660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560660/commits/ea9e543dbaf56f4a9b51c9425bbe83b30c8f304f
X-GitHub-Login: VykosMolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stop matching WLAN and LAN instances before starting a named interface
assignment. Updating udev Wants alone leaves an existing catch-all running,
and a shared control socket requires the old process to stop before its
replacement starts.

Extend the existing VM test with live handoffs in both directions, shared
control socket readiness, active-interface enablement, and replay without
restarting an instance that is still needed.

Assisted-by: Codex (GPT-6)
---
 .../services/networking/supplicant.nix        | 16 ++++++++-
 nixos/tests/supplicant.nix                    | 35 +++++++++++++++++++
 2 files changed, 50 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/supplicant.nix b/nixos/modules/services/networking/supplicant.nix
index cdfa057fa8e1..7100e4d0f1f2 100644
--- a/nixos/modules/services/networking/supplicant.nix
+++ b/nixos/modules/services/networking/supplicant.nix
@@ -43,6 +43,18 @@ let
         )
         ++ optional (suppl.bridge != "") (subsystemDevice suppl.bridge);
 
+      fallbackUnits = optionals (iface != "WLAN" && iface != "LAN" && iface != "DBUS") (
+        concatMap (
+          interface:
+          map (fallback: "${serviceName fallback}${utils.escapeSystemdPath interface}.service") (
+            filter (fallback: hasAttr fallback cfg) [
+              "WLAN"
+              "LAN"
+            ]
+          )
+        ) (splitString " " iface)
+      );
+
       ifaceArg = concatStringsSep " -N " (map (i: "-i${i}") (splitString " " iface));
       driverArg = optionalString (suppl.driver != null) "-D${suppl.driver}";
       bridgeArg = optionalString (suppl.bridge != "") "-b${suppl.bridge}";
@@ -67,7 +79,9 @@ let
       wantedBy = optionals (iface != "WLAN" && iface != "LAN") ([ "multi-user.target" ] ++ deps);
       wants = [ "network.target" ];
       bindsTo = deps;
-      after = deps;
+      # Stop the catch-all for each interface before a named supplicant starts.
+      conflicts = fallbackUnits;
+      after = deps ++ fallbackUnits;
       before = [ "network.target" ];
 
       path = [ pkgs.coreutils ];
diff --git a/nixos/tests/supplicant.nix b/nixos/tests/supplicant.nix
index b44d20c1a6ad..ad6fade4ae1b 100644
--- a/nixos/tests/supplicant.nix
+++ b/nixos/tests/supplicant.nix
@@ -3,6 +3,7 @@ let
   wired = {
     driver = "wired";
     extraConf = "ap_scan=0";
+    userControlled.enable = true;
   };
 in
 {
@@ -11,6 +12,12 @@ in
 
   nodes.machine = {
     networking.supplicant.LAN = wired;
+    # The patched supplicant uses client sockets to check an existing control socket.
+    systemd.tmpfiles.rules = [ "d /run/wpa_supplicant/client 0700 root root -" ];
+    specialisation = {
+      explicit.configuration.networking.supplicant.eth1 = wired;
+      withoutSupplicant.configuration.networking.supplicant = lib.mkForce { };
+    };
   };
 
   nodes.predictable = {
@@ -41,6 +48,34 @@ in
     machine.succeed("systemctl restart supplicant-udev-trigger.service")
     # Triggering the uevent does not wait for systemd to queue the start job.
     machine.wait_until_succeeds("systemctl is-active supplicant-lan@eth1.service")
+    machine.wait_until_succeeds("wpa_cli -s /tmp -p /run/wpa_supplicant -i eth1 ping | grep -Fx PONG")
+
+    # A new explicit assignment must retire the already running catch-all,
+    # even though its template remains configured for the other interfaces.
+    machine.succeed("/run/booted-system/specialisation/explicit/bin/switch-to-configuration test")
+    machine.wait_for_unit("supplicant-eth1.service")
+    machine.wait_until_succeeds("test $(systemctl is-active supplicant-lan@eth1.service) = inactive")
+    machine.wait_until_succeeds("wpa_cli -s /tmp -p /run/wpa_supplicant -i eth1 ping | grep -Fx PONG")
+    machine.succeed("udevadm info --query=property /sys/class/net/eth1 | grep '^SYSTEMD_WANTS=' | grep -F 'supplicant-eth1.service'")
+
+    # Removing the explicit assignment restores the catch-all instance.
+    machine.succeed("/run/booted-system/bin/switch-to-configuration test")
+    machine.wait_until_succeeds("systemctl is-active supplicant-lan@eth1.service")
+    machine.fail("systemctl is-active supplicant-eth1.service")
+    machine.wait_until_succeeds("wpa_cli -s /tmp -p /run/wpa_supplicant -i eth1 ping | grep -Fx PONG")
+
+    # Replaying unchanged rules must keep a still-needed instance running.
+    main_pid = machine.succeed("systemctl show --property=MainPID --value supplicant-lan@eth1.service")
+    machine.succeed("systemctl restart supplicant-udev-trigger.service", "udevadm settle")
+    machine.wait_until_succeeds("systemctl is-active supplicant-lan@eth1.service")
+    assert main_pid == machine.succeed("systemctl show --property=MainPID --value supplicant-lan@eth1.service")
+
+    # Enabling the catch-all after boot must also start it for an active NIC.
+    machine.succeed("/run/booted-system/specialisation/withoutSupplicant/bin/switch-to-configuration test")
+    machine.fail("systemctl is-active supplicant-lan@eth1.service")
+    machine.wait_for_unit("sys-subsystem-net-devices-eth1.device")
+    machine.succeed("/run/booted-system/bin/switch-to-configuration test")
+    machine.wait_until_succeeds("systemctl is-active supplicant-lan@eth1.service")
 
     # Renamed wired interfaces must still receive their own instance.
     predictable.wait_for_unit("multi-user.target")
