From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.qemu-vm-networking-options: init
Date: Tue, 06 Oct 2026 13:59:56 +0000
Message-ID: <570890.patch.765808c15d87@nixpkgs.nixlore.dev>
In-Reply-To: <570890@nixpkgs.nixlore.dev>
References: <570890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570890/commits/765808c15d87ddc47981d2b79c534548bb2780ff
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                  |  1 +
 nixos/tests/qemu-vm-networking-options.nix | 26 ++++++++++++++++++++++
 2 files changed, 27 insertions(+)
 create mode 100644 nixos/tests/qemu-vm-networking-options.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index c14e4b206fea..967c39645de4 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1575,6 +1575,7 @@ in
   qboot = runTestOn [ "x86_64-linux" "i686-linux" ] ./qboot.nix;
   qemu-firmware = runTestOn [ "x86_64-linux" ] ./qemu-firmware.nix;
   qemu-vm-external-disk-image = runTest ./qemu-vm-external-disk-image.nix;
+  qemu-vm-networking-options = runTest ./qemu-vm-networking-options.nix;
   qemu-vm-restrictnetwork = handleTest ./qemu-vm-restrictnetwork.nix { };
   qemu-vm-shared-directories = runTest ./qemu-vm-shared-directories.nix;
   qemu-vm-store = runTest ./qemu-vm-store.nix;
diff --git a/nixos/tests/qemu-vm-networking-options.nix b/nixos/tests/qemu-vm-networking-options.nix
new file mode 100644
index 000000000000..ee3e2c773db6
--- /dev/null
+++ b/nixos/tests/qemu-vm-networking-options.nix
@@ -0,0 +1,26 @@
+{ lib, ... }:
+{
+  name = "qemu-vm-networking-options";
+  meta.maintainers = [ lib.maintainers.marie ];
+
+  nodes = {
+    none =
+      { pkgs, ... }:
+      {
+        virtualisation = {
+          qemu.networkingOptions = [ "-nic none" ];
+          interfaces = { };
+          vlans = [ ];
+        };
+        environment.systemPackages = [ pkgs.iproute2 ];
+      };
+  };
+
+  testScript = ''
+    import json
+
+    none.start()
+    links = json.loads(none.succeed("ip --json link"))
+    t.assertEqual(len(links), 1, f"Machine has more than one network interface: {links}")
+  '';
+}
