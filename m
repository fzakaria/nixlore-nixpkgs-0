From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.nixos-rebuild-install-bootloader: handleTest -> runTest
Date: Tue, 13 Jan 2026 21:58:58 +0000
Message-ID: <479837.patch.48f2c656f04b@nixpkgs.nixlore.dev>
In-Reply-To: <479837@nixpkgs.nixlore.dev>
References: <479837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479837/commits/48f2c656f04bef029d16e40cd90722756f76bb9b
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |   4 +-
 .../nixos-rebuild-install-bootloader.nix      | 138 +++++++++---------
 2 files changed, 70 insertions(+), 72 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index ddd09ceb28d2..8d968b03d4b8 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1095,9 +1095,9 @@ in
   };
   nixops = handleTest ./nixops/default.nix { };
   nixos-generate-config = runTest ./nixos-generate-config.nix;
-  nixos-rebuild-install-bootloader = handleTestOn [
+  nixos-rebuild-install-bootloader = runTestOn [
     "x86_64-linux"
-  ] ./nixos-rebuild-install-bootloader.nix { };
+  ] ./nixos-rebuild-install-bootloader.nix;
   nixos-rebuild-specialisations = runTestOn [ "x86_64-linux" ] {
     imports = [ ./nixos-rebuild-specialisations.nix ];
   };
diff --git a/nixos/tests/nixos-rebuild-install-bootloader.nix b/nixos/tests/nixos-rebuild-install-bootloader.nix
index 0641f9c64159..cb230171eccd 100644
--- a/nixos/tests/nixos-rebuild-install-bootloader.nix
+++ b/nixos/tests/nixos-rebuild-install-bootloader.nix
@@ -1,81 +1,79 @@
-import ./make-test-python.nix (
-  { pkgs, lib, ... }:
-  {
-    name = "nixos-rebuild-install-bootloader";
+{ hostPkgs, ... }:
+{
+  name = "nixos-rebuild-install-bootloader";
 
-    nodes = {
-      machine =
-        { lib, pkgs, ... }:
-        {
-          imports = [
-            ../modules/profiles/installation-device.nix
-            ../modules/profiles/base.nix
-          ];
+  nodes.machine =
+    { lib, ... }:
+    {
+      imports = [
+        ../modules/profiles/installation-device.nix
+        ../modules/profiles/base.nix
+      ];
 
-          nix.settings = {
-            substituters = lib.mkForce [ ];
-            hashed-mirrors = null;
-            connect-timeout = 1;
-          };
+      nix.settings = {
+        substituters = lib.mkForce [ ];
+        hashed-mirrors = null;
+        connect-timeout = 1;
+      };
 
-          system.includeBuildDependencies = true;
+      # nixos/modules/misc/nixpkgs/read-only.nix
+      nixpkgs.overlays = lib.mkForce [ ];
 
-          virtualisation = {
-            cores = 2;
-            memorySize = 2048;
-          };
+      system.includeBuildDependencies = true;
 
-          virtualisation.useBootLoader = true;
-        };
-    };
+      virtualisation = {
+        cores = 2;
+        memorySize = 2048;
+      };
 
-    testScript =
-      let
-        configFile =
-          pkgs.writeText "configuration.nix" # nix
-            ''
-              { lib, pkgs, ... }: {
-                imports = [
-                  ./hardware-configuration.nix
-                  <nixpkgs/nixos/modules/testing/test-instrumentation.nix>
-                ];
+      virtualisation.useBootLoader = true;
+    };
 
-                boot.loader.grub = {
-                  enable = true;
-                  device = "/dev/vda";
-                  forceInstall = true;
-                };
+  testScript =
+    let
+      configFile =
+        hostPkgs.writeText "configuration.nix" # nix
+          ''
+            { lib, pkgs, ... }: {
+              imports = [
+                ./hardware-configuration.nix
+                <nixpkgs/nixos/modules/testing/test-instrumentation.nix>
+              ];
 
-                documentation.enable = false;
-              }
-            '';
+              boot.loader.grub = {
+                enable = true;
+                device = "/dev/vda";
+                forceInstall = true;
+              };
 
-      in
-      # python
-      ''
-        machine.start()
-        machine.succeed("udevadm settle")
-        machine.wait_for_unit("multi-user.target")
+              documentation.enable = false;
+            }
+          '';
+    in
+    # python
+    ''
+      machine.start()
+      machine.succeed("udevadm settle")
+      machine.wait_for_unit("multi-user.target")
 
-        machine.succeed("nixos-generate-config")
-        machine.copy_from_host(
-            "${configFile}",
-            "/etc/nixos/configuration.nix",
-        )
-        machine.succeed("nixos-rebuild switch")
+      machine.succeed("nixos-generate-config")
+      machine.copy_from_host(
+          "${configFile}",
+          "/etc/nixos/configuration.nix",
+      )
+      machine.succeed("nixos-rebuild switch")
 
-        # Need to run `nixos-rebuild` twice because the first run will install
-        # GRUB anyway
-        with subtest("Switch system again and install bootloader"):
-            result = machine.succeed("nixos-rebuild switch --install-bootloader 2>&1")
-            # install-grub2.pl messages
-            assert "updating GRUB 2 menu..." in result
-            assert "installing the GRUB 2 boot loader on /dev/vda..." in result
-            # GRUB message
-            assert "Installation finished. No error reported." in result
-            # at this point we've tested regression #262724, but haven't tested the bootloader itself
-            # TODO: figure out how to how to tell the test driver to start the bootloader instead of
-            # booting into the kernel directly.
-      '';
-  }
-)
+      # Need to run `nixos-rebuild` twice because the first run will install
+      # GRUB anyway
+      with subtest("Switch system again and install bootloader"):
+          result = machine.succeed("nixos-rebuild switch --install-bootloader 2>&1")
+          # install-grub2.pl messages
+          assert "updating GRUB 2 menu..." in result
+          assert "installing the GRUB 2 boot loader on /dev/vda..." in result
+          # GRUB message
+          assert "Installation finished. No error reported." in result
+          # at this point we've tested regression #262724, but haven't tested the bootloader itself
+          # TODO: figure out how to how to tell the test driver to start the bootloader instead of
+          # booting into the kernel directly.
+    '';
+}
