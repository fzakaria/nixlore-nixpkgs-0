From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests: add nixos-rebuild-version-suffix
Date: Fri, 30 Oct 2026 12:51:11 +0000
Message-ID: <580966.patch.fba39e0aea9c@nixpkgs.nixlore.dev>
In-Reply-To: <580966@nixpkgs.nixlore.dev>
References: <580966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580966/commits/fba39e0aea9c9d5c58235ad8f9dd70c5adc2d3ca
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: GPT-6.2 Sol
---
 nixos/tests/all-tests.nix                    |  3 +
 nixos/tests/nixos-rebuild-version-suffix.nix | 94 ++++++++++++++++++++
 pkgs/by-name/ni/nixos-rebuild-ng/package.nix |  1 +
 3 files changed, 98 insertions(+)
 create mode 100644 nixos/tests/nixos-rebuild-version-suffix.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index bc3348b0be30..c81f19a413d1 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1302,6 +1302,9 @@ in
   nixos-rebuild-target-host-interrupted = runTest {
     imports = [ ./nixos-rebuild-target-host-interrupted.nix ];
   };
+  nixos-rebuild-version-suffix = runTestOn [ "x86_64-linux" ] {
+    imports = [ ./nixos-rebuild-version-suffix.nix ];
+  };
   nixpkgs = pkgs.callPackage ../modules/misc/nixpkgs/test.nix { inherit evalMinimalConfig; };
   nixpkgs-config-allow-unfree =
     pkgs.callPackage ../modules/misc/nixpkgs/test-nixpkgs-config-allow-unfree.nix
diff --git a/nixos/tests/nixos-rebuild-version-suffix.nix b/nixos/tests/nixos-rebuild-version-suffix.nix
new file mode 100644
index 000000000000..80d237006d3d
--- /dev/null
+++ b/nixos/tests/nixos-rebuild-version-suffix.nix
@@ -0,0 +1,94 @@
+{ hostPkgs, ... }:
+{
+  name = "nixos-rebuild-version-suffix";
+
+  # The installation-device profile uses an overlay.
+  node.pkgsReadOnly = false;
+
+  nodes.machine =
+    { lib, pkgs, ... }:
+    {
+      imports = [
+        ../modules/profiles/installation-device.nix
+        ../modules/profiles/base.nix
+      ];
+
+      nix.enable = true;
+      nix.settings = {
+        substituters = lib.mkForce [ ];
+        hashed-mirrors = null;
+        connect-timeout = 1;
+      };
+
+      environment.systemPackages = [ pkgs.gitMinimal ];
+      system.includeBuildDependencies = true;
+      system.extraDependencies = [ pkgs.grub2 ];
+      system.switch.enable = true;
+
+      virtualisation = {
+        cores = 2;
+        memorySize = 4096;
+        diskSize = 8192;
+      };
+    };
+
+  testScript =
+    let
+      configFile = hostPkgs.writeText "configuration.nix" ''
+        { pkgs, ... }: {
+          imports = [
+            ./hardware-configuration.nix
+            <nixpkgs/nixos/modules/testing/test-instrumentation.nix>
+          ];
+
+          boot.loader.grub = {
+            enable = true;
+            device = "/dev/vda";
+          };
+
+          documentation.enable = false;
+          environment.systemPackages = [ pkgs.gitMinimal ];
+        }
+      '';
+      systemFile = hostPkgs.writeText "system.nix" ''
+        { nixosVersionSuffix ? null }:
+        {
+          machine = import /root/nixpkgs/nixos { inherit nixosVersionSuffix; };
+        }
+      '';
+    in
+    # python
+    ''
+      import json
+
+      machine.start()
+      machine.wait_for_unit("multi-user.target")
+      machine.succeed("udevadm settle")
+      machine.succeed("nixos-generate-config")
+      machine.copy_from_host("${configFile}", "/etc/nixos/configuration.nix")
+      machine.copy_from_host("${systemFile}", "/root/system.nix")
+
+      machine.succeed('cp -r "$(readlink -f "$(nix-instantiate --find-file nixpkgs)")" /root/nixpkgs')
+      machine.succeed("chmod -R u+w /root/nixpkgs")
+      machine.succeed("rm -f /root/nixpkgs/.version-suffix")
+      machine.succeed("git -C /root/nixpkgs init")
+      # Only track a fixture, so Git does not need to index the entire source tree.
+      machine.succeed("echo clean > /root/nixpkgs/version-test")
+      machine.succeed("git -C /root/nixpkgs add version-test")
+      machine.succeed("git -C /root/nixpkgs -c user.name=test -c user.email=test@example.org commit -m initial")
+      revision = machine.succeed("git -C /root/nixpkgs rev-parse --short HEAD").strip()
+
+      with subtest("Use the Git revision as the version suffix"):
+          machine.succeed("nixos-rebuild test --no-flake --no-reexec -I nixpkgs=/root/nixpkgs")
+          version = json.loads(machine.succeed("nixos-version --json"))
+          assert version["nixosVersion"].endswith(f".git.{revision}"), version
+          machine.succeed("test ! -e /root/nixpkgs/.version-suffix")
+
+      with subtest("Use the dirty Git checkout selected by --file and --attr"):
+          machine.succeed("echo dirty > /root/nixpkgs/version-test")
+          machine.succeed("nixos-rebuild test --no-flake --no-reexec --file /root/system.nix --attr machine")
+          version = json.loads(machine.succeed("nixos-version --json"))
+          assert version["nixosVersion"].endswith(f".git.{revision}M"), version
+          machine.succeed("test ! -e /root/nixpkgs/.version-suffix")
+    '';
+}
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
index 7bae1d7422f6..5b904392c23c 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
@@ -86,6 +86,7 @@ python3Packages.buildPythonApplication rec {
           nixos-rebuild-specialisations
           nixos-rebuild-store-path
           nixos-rebuild-target-host
+          nixos-rebuild-version-suffix
           ;
         repl = callPackage ./tests/repl.nix { };
         # NOTE: this is a passthru test rather than a build-time test because we
