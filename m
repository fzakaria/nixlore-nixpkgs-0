From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/libreqos: init
Date: Thu, 06 Aug 2026 11:24:54 +0000
Message-ID: <549846.patch.74ea310f4fe6@nixpkgs.nixlore.dev>
In-Reply-To: <549846@nixpkgs.nixlore.dev>
References: <549846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549846/commits/74ea310f4fe6230f1620e98caa440f465e034ba0
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix            |   1 +
 nixos/tests/libreqos.nix             | 106 +++++++++++++++++++++++++++
 pkgs/by-name/li/libreqos/package.nix |   2 +
 3 files changed, 109 insertions(+)
 create mode 100644 nixos/tests/libreqos.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index a3a85aa344dc..08b8640200b7 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -971,6 +971,7 @@ in
   libinput = runTest ./libinput.nix;
   librechat = runTest ./librechat.nix;
   librenms = runTest ./librenms.nix;
+  libreqos = runTest ./libreqos.nix;
   libresprite = runTest ./libresprite.nix;
   libreswan = runTest ./libreswan.nix;
   libreswan-nat = runTest ./libreswan-nat.nix;
diff --git a/nixos/tests/libreqos.nix b/nixos/tests/libreqos.nix
new file mode 100644
index 000000000000..8cdf832d0351
--- /dev/null
+++ b/nixos/tests/libreqos.nix
@@ -0,0 +1,106 @@
+{ lib, ... }:
+
+{
+  name = "libreqos";
+
+  meta = {
+    maintainers = [ lib.maintainers.stepbrobd ];
+    teams = [ lib.teams.ngi ];
+  };
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      virtualisation.cores = 2;
+      virtualisation.memorySize = 4096;
+
+      environment.systemPackages = [ pkgs.curl ];
+
+      # needed for lqos node_id
+      networking.hostId = "deadbeef";
+
+      # LibreQoS will not track interfaces with <= 2 tx queues
+      systemd.services.lqos-test-iface = {
+        wantedBy = [ "multi-user.target" ];
+        before = [ "lqosd.service" ];
+        requiredBy = [ "lqosd.service" ];
+        path = [ pkgs.iproute2 ];
+        serviceConfig = {
+          Type = "oneshot";
+          RemainAfterExit = true;
+        };
+        script = ''
+          ip link add lqtest0 numtxqueues 2 numrxqueues 2 type veth peer name lqtest1 numtxqueues 2 numrxqueues 2
+          ip link set lqtest0 up
+          ip link set lqtest1 up
+        '';
+      };
+
+      services.libreqos = {
+        enable = true;
+        settings = {
+          bridge = {
+            use_xdp_bridge = false;
+            to_internet = "lqtest0";
+            to_network = "lqtest1";
+          };
+          queues = {
+            uplink_bandwidth_mbps = 100;
+            downlink_bandwidth_mbps = 100;
+            generated_pn_download_mbps = 100;
+            generated_pn_upload_mbps = 100;
+          };
+          tuning.stop_irq_balance = false;
+        };
+      };
+
+      systemd.tmpfiles.rules =
+        let
+          network = pkgs.writeText "network.json" (
+            builtins.toJSON {
+              Site_1 = {
+                downloadBandwidthMbps = 500;
+                uploadBandwidthMbps = 500;
+                type = "Site";
+                children.AP_A = {
+                  downloadBandwidthMbps = 200;
+                  uploadBandwidthMbps = 200;
+                  type = "AP";
+                };
+              };
+            }
+          );
+          dev = pkgs.writeText "ShapedDevices.csv" ''
+            Circuit ID,Circuit Name,Device ID,Device Name,Parent Node,MAC,IPv4,IPv6,Download Min Mbps,Upload Min Mbps,Download Max Mbps,Upload Max Mbps,Comment
+            1,Test Circuit,1,Test Device,AP_A,,100.64.0.2,,10,10,100,100,
+          '';
+        in
+        [
+          "d /var/lib/libreqos 0755 root root -"
+          "L+ /var/lib/libreqos/network.json - - - - ${network}"
+          "L+ /var/lib/libreqos/ShapedDevices.csv - - - - ${dev}"
+        ];
+    };
+
+  testScript = ''
+    machine.wait_for_unit("lqosd.service")
+    machine.wait_for_unit("lqos_scheduler.service")
+
+    # lqosd xpd programs to shaped ifaces
+    machine.wait_until_succeeds("ip link show lqtest0 | grep -q xdp")
+    machine.wait_until_succeeds("ip link show lqtest1 | grep -q xdp")
+
+    # scheduler first run should build and apply the queue tree
+    machine.wait_until_succeeds("test -s /var/lib/libreqos/state/shaping/queuingStructure.json")
+    machine.wait_until_succeeds("tc qdisc show dev lqtest0 | grep -q cake")
+    machine.wait_until_succeeds("tc qdisc show dev lqtest1 | grep -q cake")
+
+    # web UI
+    machine.wait_for_open_port(9123)
+    machine.succeed("curl -sSf http://127.0.0.1:9123/ -o /dev/null")
+
+    # check user management
+    machine.succeed("lqusers add --username admin --role admin --password s3cr3t")
+    machine.succeed("lqusers list | grep -q admin")
+  '';
+}
diff --git a/pkgs/by-name/li/libreqos/package.nix b/pkgs/by-name/li/libreqos/package.nix
index db9454c90460..212751243d31 100644
--- a/pkgs/by-name/li/libreqos/package.nix
+++ b/pkgs/by-name/li/libreqos/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   fetchpatch,
   nix-update-script,
+  nixosTests,
   # bpf
   llvmPackages,
   bpftools,
@@ -167,6 +168,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   passthru = {
     inherit pythonEnv;
+    tests = { inherit (nixosTests) libreqos; };
     updateScript = nix-update-script { };
   };
 
