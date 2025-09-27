From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixosTest.device-tree: init with systemd-boot and grub tests
Date: Sat, 27 Sep 2025 07:44:09 +0000
Message-ID: <446563.patch.7a0c81709079@nixpkgs.nixlore.dev>
In-Reply-To: <446563@nixpkgs.nixlore.dev>
References: <446563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446563/commits/7a0c81709079bd6b16fecdc52a023218d0abd540
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix   |  1 +
 nixos/tests/device-tree.nix | 80 +++++++++++++++++++++++++++++++++++++
 2 files changed, 81 insertions(+)
 create mode 100644 nixos/tests/device-tree.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 98cb57a02c3a..ad1baedeb0a3 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -440,6 +440,7 @@ in
   dendrite = runTest ./matrix/dendrite.nix;
   dep-scan = runTest ./dep-scan.nix;
   dependency-track = runTest ./dependency-track.nix;
+  device-tree = import ./device-tree.nix { inherit pkgs runTestOn; };
   devpi-server = runTest ./devpi-server.nix;
   dex-oidc = runTest ./dex-oidc.nix;
   dhparams = runTest ./dhparams.nix;
diff --git a/nixos/tests/device-tree.nix b/nixos/tests/device-tree.nix
new file mode 100644
index 000000000000..4e09ab19353e
--- /dev/null
+++ b/nixos/tests/device-tree.nix
@@ -0,0 +1,80 @@
+{
+  pkgs,
+  runTestOn,
+}:
+
+let
+  supportedSystems = [
+    "aarch64-linux"
+  ];
+  common =
+    {
+      config,
+      lib,
+      pkgs,
+      ...
+    }:
+    let
+      inherit (pkgs.stdenv.hostPlatform) qemuArch;
+    in
+    {
+      virtualisation.useBootLoader = true;
+      virtualisation.useEFIBoot = true;
+
+      hardware.deviceTree = {
+        name = "qemu-${qemuArch}-virt.dtb";
+        package = lib.mkForce (
+          pkgs.runCommand "qemu-dtb" { } ''
+            mkdir $out
+            ${pkgs.qemu}/bin/qemu-system-${qemuArch} \
+              -cpu max -machine virt,gic-version=max,accel=kvm:tcg,dumpdtb=$out/${config.hardware.deviceTree.name}
+          ''
+        );
+      };
+    };
+  testScript =
+    { nodes, ... }:
+    ''
+      machine.start()
+      machine.wait_for_unit("multi-user.target")
+
+      machine.succeed("grep 'linux,dummy-virt' /sys/firmware/devicetree/base/model")
+    '';
+in
+
+{
+  systemd-boot = runTestOn supportedSystems {
+    name = "device-tree-systemd-boot";
+    meta.maintainers = with pkgs.lib.maintainers; [
+      qbisi
+    ];
+
+    nodes.machine = {
+      imports = [ common ];
+
+      boot.loader.systemd-boot.enable = true;
+    };
+
+    inherit testScript;
+  };
+
+  grub = runTestOn supportedSystems {
+    name = "device-tree-grub";
+    meta.maintainers = with pkgs.lib.maintainers; [
+      qbisi
+    ];
+
+    nodes.machine = {
+      imports = [ common ];
+
+      boot.loader.grub = {
+        enable = true;
+        device = "nodev";
+        efiSupport = true;
+        efiInstallAsRemovable = true;
+      };
+    };
+
+    inherit testScript;
+  };
+}
