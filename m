From: "VykosMolt" <illjaesterhazy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/supplicant: cover renamed and explicitly assigned interfaces
Date: Sun, 06 Sep 2026 19:53:06 +0000
Message-ID: <560660.patch.3cbe0def345d@nixpkgs.nixlore.dev>
In-Reply-To: <560660@nixpkgs.nixlore.dev>
References: <560660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560660/commits/3cbe0def345d08c639cf2d9d9acce663256169dd
X-GitHub-Login: VykosMolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Exercise predictable interface names and named-interface precedence in the
existing VM test. Wait for inactive instances to recover after an
asynchronous udev trigger without assuming a start job is already queued.

Assisted-by: Codex (GPT-6)
---
 nixos/tests/supplicant.nix | 54 +++++++++++++++++++++++++++++++++++---
 1 file changed, 50 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/supplicant.nix b/nixos/tests/supplicant.nix
index 0cfe6ba488b9..b44d20c1a6ad 100644
--- a/nixos/tests/supplicant.nix
+++ b/nixos/tests/supplicant.nix
@@ -1,11 +1,31 @@
+{ lib, ... }:
+let
+  wired = {
+    driver = "wired";
+    extraConf = "ap_scan=0";
+  };
+in
 {
   name = "supplicant";
   meta.maintainers = [ ];
 
   nodes.machine = {
-    networking.supplicant.LAN = {
-      driver = "wired";
-      extraConf = "ap_scan=0";
+    networking.supplicant.LAN = wired;
+  };
+
+  nodes.predictable = {
+    networking.usePredictableInterfaceNames = lib.mkForce true;
+    # The test harness normally renames the NIC to eth1 and assigns its IP.
+    # Let systemd name it instead; the test uses the driver's serial console.
+    boot.initrd.services.udev.rules = lib.mkForce "";
+    networking.interfaces = lib.mkForce { };
+    networking.supplicant.LAN = wired;
+  };
+
+  nodes.explicit = {
+    networking.supplicant = {
+      eth1 = wired;
+      LAN = wired;
     };
   };
 
@@ -19,6 +39,32 @@
     # has to bring it back, or a rebuild would leave it stopped until a reboot.
     machine.succeed("systemctl stop supplicant-lan@eth1.service")
     machine.succeed("systemctl restart supplicant-udev-trigger.service")
-    machine.wait_for_unit("supplicant-lan@eth1.service")
+    # Triggering the uevent does not wait for systemd to queue the start job.
+    machine.wait_until_succeeds("systemctl is-active supplicant-lan@eth1.service")
+
+    # Renamed wired interfaces must still receive their own instance.
+    predictable.wait_for_unit("multi-user.target")
+    interfaces = predictable.succeed(
+        "find /sys/class/net -mindepth 1 -maxdepth 1 -name 'en*' -printf '%f\\n'"
+    ).split()
+    assert interfaces, "No predictably named wired interfaces found"
+    for interface in interfaces:
+        predictable.wait_for_unit(f"supplicant-lan@{interface}.service")
+        predictable.succeed(
+            f"udevadm info --query=property /sys/class/net/{interface}"
+            f" | grep '^SYSTEMD_WANTS=' | grep -F 'supplicant-lan@{interface}.service'"
+        )
+        predictable.succeed(f"systemctl stop supplicant-lan@{interface}.service")
+    predictable.succeed("systemctl restart supplicant-udev-trigger.service")
+    for interface in interfaces:
+        predictable.wait_until_succeeds(f"systemctl is-active supplicant-lan@{interface}.service")
+
+    # An explicit configuration takes precedence over the LAN catch-all.
+    explicit.wait_for_unit("multi-user.target")
+    explicit.wait_for_unit("supplicant-eth1.service")
+    explicit.succeed(
+        "udevadm info --query=property /sys/class/net/eth1 | grep -F SUPPLICANT_ASSIGNED"
+    )
+    explicit.fail("systemctl is-active supplicant-lan@eth1.service")
   '';
 }
