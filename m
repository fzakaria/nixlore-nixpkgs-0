From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests: add dhcp test for ifstate
Date: Fri, 03 Oct 2025 15:36:27 +0000
Message-ID: <448268.patch.945c77985fbb@nixpkgs.nixlore.dev>
In-Reply-To: <448268@nixpkgs.nixlore.dev>
References: <448268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448268/commits/945c77985fbbf297c2f48c8d677065f4f7af5d57
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/ifstate/default.nix |  1 +
 nixos/tests/ifstate/dhcp.nix    | 82 +++++++++++++++++++++++++++++++++
 2 files changed, 83 insertions(+)
 create mode 100644 nixos/tests/ifstate/dhcp.nix

diff --git a/nixos/tests/ifstate/default.nix b/nixos/tests/ifstate/default.nix
index db6985f15064..5df2458b1c4f 100644
--- a/nixos/tests/ifstate/default.nix
+++ b/nixos/tests/ifstate/default.nix
@@ -7,4 +7,5 @@
   partial-broken-config = runTest ./partial-broken-config.nix;
   ping = runTest ./ping.nix;
   wireguard = runTest ./wireguard.nix;
+  dhcp = runTest ./dhcp.nix;
 }
diff --git a/nixos/tests/ifstate/dhcp.nix b/nixos/tests/ifstate/dhcp.nix
new file mode 100644
index 000000000000..3d8459a94801
--- /dev/null
+++ b/nixos/tests/ifstate/dhcp.nix
@@ -0,0 +1,82 @@
+{
+  name = "ifstate-dhcp";
+
+  defaults = {
+    imports = [ ../../modules/profiles/minimal.nix ];
+
+    virtualisation.interfaces.eth1.vlan = 1;
+  };
+
+  nodes = {
+    router =
+      { lib, ... }:
+      {
+        networking.interfaces.eth1 = {
+          ipv4.addresses = lib.mkForce [
+            {
+              address = "192.0.2.1";
+              prefixLength = 24;
+            }
+          ];
+          ipv6.addresses = lib.mkForce [ ];
+        };
+        services.kea.dhcp4 = {
+          enable = true;
+          settings = {
+            interfaces-config.interfaces = [ "eth1" ];
+            subnet4 = [
+              {
+                id = 1;
+                subnet = "192.0.2.0/24";
+                pools = [
+                  {
+                    pool = "192.0.2.100-192.0.2.199";
+                  }
+                ];
+                option-data = [
+                  {
+                    name = "routers";
+                    data = "192.0.2.1";
+                  }
+                ];
+              }
+            ];
+          };
+        };
+      };
+    client =
+      { lib, pkgs, ... }:
+      {
+        networking.ifstate = {
+          enable = true;
+          settings = {
+            parameters.hooks.dhcp.script = pkgs.writeScript "ifstate-udhcp-wrapper-script.sh" ''
+              ${lib.getExe' pkgs.busybox "udhcpc"} --quit --now -i $IFS_IFNAME -b --script ${pkgs.busybox}/default.script
+            '';
+            interfaces.eth1 = {
+              addresses = [ ];
+              hooks = [
+                {
+                  name = "dhcp";
+                }
+              ];
+              link = {
+                state = "up";
+                kind = "physical";
+              };
+            };
+          };
+        };
+      };
+  };
+
+  testScript = # python
+    ''
+      start_all()
+
+      router.wait_for_unit("default.target")
+      client.wait_for_unit("default.target")
+
+      client.wait_until_succeeds("ping -c 1 192.0.2.1")
+    '';
+}
