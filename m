From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/network-interfaces: add virtualGroup option
Date: Sat, 07 Nov 2026 00:54:15 +0000
Message-ID: <584225.patch.6663798ab529@nixpkgs.nixlore.dev>
In-Reply-To: <584225@nixpkgs.nixlore.dev>
References: <584225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584225/commits/6663798ab529e21a16f11fa2dbbf806758bd1e5c
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since Linux 7.3.3 a process needs CAP_NET_ADMIN to attach to a tun or
tap device with neither an owner nor a group. Setting a group lets a
service with a dynamic user attach through SupplementaryGroups=.
---
 .../modules/tasks/network-interfaces-scripted.nix  |  2 +-
 nixos/modules/tasks/network-interfaces-systemd.nix | 10 +++++++---
 nixos/modules/tasks/network-interfaces.nix         | 14 +++++++++++++-
 nixos/tests/networking/networkd-and-scripted.nix   | 14 +++++++++++++-
 4 files changed, 34 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
index 7b96e1efc025..4fe8754fb7fb 100644
--- a/nixos/modules/tasks/network-interfaces-scripted.nix
+++ b/nixos/modules/tasks/network-interfaces-scripted.nix
@@ -345,7 +345,7 @@ let
             script = ''
               ip tuntap add dev "${i.name}" mode "${i.virtualType}" ${
                 lib.optionalString (i.virtualOwner != null) ''user "${i.virtualOwner}"''
-              }
+              } ${lib.optionalString (i.virtualGroup != null) ''group "${i.virtualGroup}"''}
             '';
             postStop = ''
               ip link del dev ${i.name} || true
diff --git a/nixos/modules/tasks/network-interfaces-systemd.nix b/nixos/modules/tasks/network-interfaces-systemd.nix
index d6568b85512e..6b86fb704334 100644
--- a/nixos/modules/tasks/network-interfaces-systemd.nix
+++ b/nixos/modules/tasks/network-interfaces-systemd.nix
@@ -92,9 +92,13 @@ let
             Name = i.name;
             Kind = i.virtualType;
           };
-          "${i.virtualType}Config" = optionalAttrs (i.virtualOwner != null) {
-            User = i.virtualOwner;
-          };
+          "${i.virtualType}Config" =
+            optionalAttrs (i.virtualOwner != null) {
+              User = i.virtualOwner;
+            }
+            // optionalAttrs (i.virtualGroup != null) {
+              Group = i.virtualGroup;
+            };
         };
       };
       networks."40-${i.name}" = {
diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index 06b38deff6b6..7a22a45548f4 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -348,7 +348,19 @@ let
           type = types.nullOr types.str;
           description = ''
             In case of a virtual device, the user who owns it.
-            `null` will not set owner, allowing access to any user.
+            `null` will not set owner. If neither an owner nor a group is
+            set, Linux >= 7.3.3 only allows processes with `CAP_NET_ADMIN`
+            to attach to the device, older kernels allow any user.
+          '';
+        };
+
+        virtualGroup = mkOption {
+          default = null;
+          type = types.nullOr types.str;
+          description = ''
+            In case of a virtual device, the group that owns it.
+            `null` will not set a group. See
+            [](#opt-networking.interfaces._name_.virtualOwner).
           '';
         };
 
diff --git a/nixos/tests/networking/networkd-and-scripted.nix b/nixos/tests/networking/networkd-and-scripted.nix
index d620e9b230fb..2f8d27270db6 100644
--- a/nixos/tests/networking/networkd-and-scripted.nix
+++ b/nixos/tests/networking/networkd-and-scripted.nix
@@ -1143,12 +1143,18 @@ let
           virtualOwner = "root";
           mtu = 1343;
         };
+        networking.interfaces.tun1 = {
+          virtual = true;
+          virtualOwner = null;
+          virtualGroup = "root";
+        };
       };
 
       testScript = ''
         targetList = """
         tap0: tap persist
         tun0: tun persist user 0
+        tun1: tun persist group 0
         """.strip()
 
         with subtest("Wait for networking to come up"):
@@ -1173,9 +1179,13 @@ let
             machine.wait_until_succeeds("ip link show dev tun0 | grep 'mtu 1343'")
             assert "02:de:ad:be:ef:01" in machine.succeed("ip link show dev tap0")
         with subtest("Test virtualOwner are configured"):
-            for interface, expected_owner in [("tap0", "-1"), ("tun0", "0")]:
+            for interface, expected_owner in [("tap0", "-1"), ("tun0", "0"), ("tun1", "-1")]:
                 actual_owner = machine.succeed(f"cat /sys/class/net/{interface}/owner").strip()
                 assert expected_owner == actual_owner, f"{interface} owner: expect {expected_owner}, got {actual_owner}"
+        with subtest("Test virtualGroup are configured"):
+            for interface, expected_group in [("tap0", "-1"), ("tun0", "-1"), ("tun1", "0")]:
+                actual_group = machine.succeed(f"cat /sys/class/net/{interface}/group").strip()
+                assert expected_group == actual_group, f"{interface} group: expect {expected_group}, got {actual_group}"
       '' # network-addresses-* only exist in scripted networking
       + lib.optionalString (!networkd) ''
         with subtest("Test interfaces' addresses clean up"):
@@ -1195,6 +1205,8 @@ let
             machine.sleep(10)
             machine.succeed("systemctl stop tun0-netdev")
             machine.sleep(10)
+            machine.succeed("systemctl stop tun1-netdev")
+            machine.sleep(10)
             residue = machine.succeed("ip tuntap list")
             assert (
                 residue == ""
