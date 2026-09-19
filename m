From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/56] darwin.linux-builder-vz: test boot paths survive gc and reboot
Date: Sat, 19 Sep 2026 18:28:23 +0000
Message-ID: <565007.patch.954ee9629d86@nixpkgs.nixlore.dev>
In-Reply-To: <565007@nixpkgs.nixlore.dev>
References: <565007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565007/commits/954ee9629d86ebcee884e3603c2552470df56f0d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a qemu based nixos test that attempts to cover configuration
resembling real linux-builder-vz disk layout. The test validates that
store path referred in kernel cmdline survive gc as well as reboot.
(It was actually broken for this builder before recent fixes.)

Assisted-by: Codex, gpt-5.6-sol medium
---
 nixos/tests/all-tests.nix                 |  1 +
 nixos/tests/linux-builder-vz-store-gc.nix | 65 +++++++++++++++++++++++
 pkgs/top-level/darwin-packages.nix        |  9 +++-
 3 files changed, 74 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/linux-builder-vz-store-gc.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index a6d423faeb2e..90ad6f082e36 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -982,6 +982,7 @@ in
   linkding = runTest ./web-apps/linkding.nix;
   linkding-postgres = runTest ./web-apps/linkding-postgres.nix;
   linkwarden = runTest ./web-apps/linkwarden.nix;
+  linux-builder-vz-store-gc = runTest ./linux-builder-vz-store-gc.nix;
   listmonk = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./listmonk.nix { };
   litellm = runTest ./litellm.nix;
   litestream = runTest ./litestream.nix;
diff --git a/nixos/tests/linux-builder-vz-store-gc.nix b/nixos/tests/linux-builder-vz-store-gc.nix
new file mode 100644
index 000000000000..93bf0c078ca9
--- /dev/null
+++ b/nixos/tests/linux-builder-vz-store-gc.nix
@@ -0,0 +1,65 @@
+{ lib, ... }:
+
+{
+  # Strictly speaking, this is not a precise test for VZ builder, but we don't
+  # have vzvm backend for nixos tests, so we use qemu here, with config that
+  # matches linux-builder-vz disk layout.
+  name = "linux-builder-vz-store-gc";
+
+  nodes.machine = {
+    virtualisation = {
+      # Match the vz-vm drive order: the read-only store image is /dev/vda,
+      # followed by the writable data disk at /dev/vdb.
+      diskImage = null;
+      useNixStoreImage = true;
+      writableStore = true;
+      writableStoreUseTmpfs = false;
+      emptyDiskImages = [ 1024 ];
+
+      fileSystems = import ../modules/virtualisation/vz-vm-file-systems.nix {
+        inherit lib;
+        diskImage = "./nixos.qcow2";
+        sharedDirectories = { };
+        writableStoreUseTmpfs = false;
+      };
+    };
+  };
+
+  testScript = ''
+    machine.start(allow_reboot=True)
+    machine.wait_for_unit("multi-user.target")
+
+    def kernel_param(name):
+        return machine.succeed(
+            f"grep -oE '(^| ){name}=[^ ]+' /proc/cmdline | cut -d= -f2-"
+        ).strip()
+
+    reg_info = kernel_param("regInfo")
+    init = kernel_param("init")
+
+    def boot_path_status():
+        return {
+            "regInfo": machine.execute(f"test -f {reg_info}")[0] == 0,
+            "init": machine.execute(f"test -x {init}")[0] == 0,
+        }
+
+    assert all(boot_path_status().values())
+
+    with subtest("garbage collection before reboot"):
+        machine.succeed("nix-collect-garbage")
+        before_reboot = boot_path_status()
+
+    machine.reboot()
+    machine.wait_for_unit("multi-user.target")
+
+    with subtest("garbage collection after reboot"):
+        machine.succeed("nix-collect-garbage")
+        after_reboot = boot_path_status()
+
+    results = {
+        "before reboot": before_reboot,
+        "after reboot": after_reboot,
+    }
+    assert all(all(paths.values()) for paths in results.values()), results
+  '';
+}
diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
index 6d6a5988c224..aea017d6fe2a 100644
--- a/pkgs/top-level/darwin-packages.nix
+++ b/pkgs/top-level/darwin-packages.nix
@@ -10,6 +10,7 @@ in
   libc,
   llvmPackages,
   makeScopeWithSplicing',
+  nixosTests,
   pkgs,
   preLibcHeaders,
   stdenv,
@@ -202,7 +203,13 @@ makeScopeWithSplicing' {
             system = null;
           };
         in
-        nixos.config.system.build.macos-builder-installer
+        nixos.config.system.build.macos-builder-installer.overrideAttrs (oldAttrs: {
+          passthru = oldAttrs.passthru // {
+            tests = (oldAttrs.passthru.tests or { }) // {
+              store-gc = nixosTests.linux-builder-vz-store-gc;
+            };
+          };
+        })
       ) { modules = [ ]; };
     }
   );
