From: "Maevi" <me@maevi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/vpp: init
Date: Thu, 13 Nov 2025 06:10:44 +0000
Message-ID: <461159.patch.fcb3f95ae565@nixpkgs.nixlore.dev>
In-Reply-To: <461159@nixpkgs.nixlore.dev>
References: <461159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461159/commits/fcb3f95ae565bbc6896fb4a72b38abbbd707ba38
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix       |   1 +
 nixos/tests/vpp.nix             | 117 ++++++++++++++++++++++++++++++++
 pkgs/by-name/vp/vpp/package.nix |   5 ++
 3 files changed, 123 insertions(+)
 create mode 100644 nixos/tests/vpp.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 2df5ebf5b149..ab689e5b600f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -2025,6 +2025,7 @@ in
   virtualbox = handleTestOn [ "x86_64-linux" ] ./virtualbox.nix { };
   vm-variant = handleTest ./vm-variant.nix { };
   vnstat = runTest ./vnstat.nix;
+  vpp = runTest ./vpp.nix;
   vscode-remote-ssh = handleTestOn [ "x86_64-linux" ] ./vscode-remote-ssh.nix { };
   vscodium = import ./vscodium.nix { inherit runTest; };
   vsftpd = runTest ./vsftpd.nix;
diff --git a/nixos/tests/vpp.nix b/nixos/tests/vpp.nix
new file mode 100644
index 000000000000..2ac565b27939
--- /dev/null
+++ b/nixos/tests/vpp.nix
@@ -0,0 +1,117 @@
+# This test runs FD.io's VPP and tests routing between two virtual networks.
+# Topology is similar to the `nat` test, with a client on one network, a server
+# on another, and a VPP-powered router inbetween connecting the two.
+
+{ pkgs, lib, ... }:
+{
+  name = "vpp";
+
+  meta.maintainers = with lib.maintainers; [ maevii ];
+
+  nodes = {
+    client =
+      { ... }:
+      {
+        virtualisation.vlans = [ 1 ];
+        networking.interfaces = lib.mkForce {
+          eth1.ipv6.addresses = [
+            {
+              address = "fd01::2";
+              prefixLength = 64;
+            }
+          ];
+        };
+        networking.defaultGateway6 = "fd01::1";
+        networking.useDHCP = false;
+      };
+    server =
+      { ... }:
+      {
+        virtualisation.vlans = [ 2 ];
+        networking.interfaces = lib.mkForce {
+          eth1.ipv6.addresses = [
+            {
+              address = "fd02::2";
+              prefixLength = 64;
+            }
+          ];
+        };
+        networking.defaultGateway6 = "fd02::1";
+        networking.useDHCP = false;
+
+        services.nginx.enable = true;
+        services.nginx.statusPage = true;
+
+        networking.firewall.allowedTCPPorts = [ 80 ];
+      };
+    router =
+      { config, ... }:
+      {
+        virtualisation.vlans = [
+          1
+          2
+        ];
+
+        # disable netdevs so VPP can take over them
+        networking.useDHCP = false;
+        networking.interfaces = lib.mkForce { };
+
+        # install & enable igb_uio driver
+        boot.extraModulePackages = [ config.boot.kernelPackages.dpdk-kmods ];
+        boot.kernelModules = [ "igb_uio" ];
+
+        virtualisation.memorySize = 4096;
+
+        services.vpp = {
+          enable = true;
+          hugepages.enable = true;
+
+          settings = {
+            plugins = {
+              plugin.default.disable = true;
+              plugin."dpdk_plugin.so".enable = true;
+            };
+
+            dpdk.dev."0000:00:09.0".name = "vlan1";
+            dpdk.dev."0000:00:0a.0".name = "vlan2";
+          };
+
+          startupConfig = ''
+            set int state vlan1 up
+            set int state vlan2 up
+            set int ip addr vlan1 fd01::1/64
+            set int ip addr vlan2 fd02::1/64
+          '';
+        };
+      };
+  };
+
+  testScript = ''
+    start_all()
+
+    # wait for router
+    router.wait_for_unit("vpp.service")
+
+    # make sure VPP initialized correctly
+    # wait_until_succeeds is necessary since startupConfig executes *after* the service starts
+    router.wait_until_succeeds("vppctl show int addr | grep -A1 vlan1 | grep -q fd01::1/64")
+    router.succeed("vppctl show int addr | grep -A1 vlan2 | grep -q fd02::1/64")
+
+    # wait for server
+    server.wait_for_unit("nginx.service")
+
+    # wait for client, make sure it can connect to the server through the router
+    client.wait_for_unit("network.target")
+    client.succeed("curl --fail --connect-timeout 5 http://[fd02::2]")
+
+    # disable interfaces in VPP, make sure server isn't reachable
+    router.succeed("vppctl set int state vlan1 down")
+    router.succeed("vppctl set int state vlan2 down")
+    client.fail("curl --fail --connect-timeout 5 http://[fd02::2]")
+
+    # restart VPP, make sure it restores its config & server becomes reachable again
+    router.succeed("systemctl restart vpp")
+    router.wait_for_unit("vpp.service")
+    client.succeed("curl --fail --connect-timeout 5 http://[fd02::2]")
+  '';
+}
diff --git a/pkgs/by-name/vp/vpp/package.nix b/pkgs/by-name/vp/vpp/package.nix
index 4ce186d8d3ed..07bd916f95ea 100644
--- a/pkgs/by-name/vp/vpp/package.nix
+++ b/pkgs/by-name/vp/vpp/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   nix-update-script,
+  nixosTests,
   writeText,
 
   cmake,
@@ -126,6 +127,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.updateScript = nix-update-script { };
 
+  passthru.tests = {
+    inherit (nixosTests) vpp;
+  };
+
   meta = {
     description = "Fast, scalable layer 2-4 multi-platform network stack running in user space";
     homepage = "https://s3-docs.fd.io/vpp/${finalAttrs.version}/";
