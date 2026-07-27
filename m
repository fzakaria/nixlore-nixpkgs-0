From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/tests/nixos-rebuild: share scaffolding between tests
Date: Mon, 27 Jul 2026 18:41:11 +0000
Message-ID: <546382.patch.b9144238c7f9@nixpkgs.nixlore.dev>
In-Reply-To: <546382@nixpkgs.nixlore.dev>
References: <546382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546382/commits/b9144238c7f9a1f5f509e4b397343686a4223443
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're about to introduce a third variant with the same copy-and-paste approach, so this is the right moment to unify.

Move the nixos-rebuild-specialisations and nixos-rebuild-store-path tests into nixos/tests/nixos-rebuild/, extracting their identical machine definition and configuration.nix boilerplate into a common.nix module with a mkConfigFile helper.

Also move nixos-rebuild-target-host there for co-location; being a two-node deploy test, it keeps its own scaffolding instead of importing common.nix.

Behavior of these tests does not change.
---
 nixos/tests/all-tests.nix                     |   6 +-
 nixos/tests/nixos-rebuild-specialisations.nix | 132 ------------
 nixos/tests/nixos-rebuild-store-path.nix      | 101 ---------
 nixos/tests/nixos-rebuild-target-host.nix     | 198 ------------------
 nixos/tests/nixos-rebuild/common.nix          |  65 ++++++
 nixos/tests/nixos-rebuild/specialisations.nix |  81 +++++++
 nixos/tests/nixos-rebuild/store-path.nix      |  51 +++++
 nixos/tests/nixos-rebuild/target-host.nix     | 198 ++++++++++++++++++
 8 files changed, 398 insertions(+), 434 deletions(-)
 delete mode 100644 nixos/tests/nixos-rebuild-specialisations.nix
 delete mode 100644 nixos/tests/nixos-rebuild-store-path.nix
 delete mode 100644 nixos/tests/nixos-rebuild-target-host.nix
 create mode 100644 nixos/tests/nixos-rebuild/common.nix
 create mode 100644 nixos/tests/nixos-rebuild/specialisations.nix
 create mode 100644 nixos/tests/nixos-rebuild/store-path.nix
 create mode 100644 nixos/tests/nixos-rebuild/target-host.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 58f8a3fe71a4..f07ccfa273f0 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1193,13 +1193,13 @@ in
     "x86_64-linux"
   ] ./nixos-rebuild-install-bootloader.nix { };
   nixos-rebuild-specialisations = runTestOn [ "x86_64-linux" ] {
-    imports = [ ./nixos-rebuild-specialisations.nix ];
+    imports = [ ./nixos-rebuild/specialisations.nix ];
   };
   nixos-rebuild-store-path = runTestOn [ "x86_64-linux" ] {
-    imports = [ ./nixos-rebuild-store-path.nix ];
+    imports = [ ./nixos-rebuild/store-path.nix ];
   };
   nixos-rebuild-target-host = runTest {
-    imports = [ ./nixos-rebuild-target-host.nix ];
+    imports = [ ./nixos-rebuild/target-host.nix ];
   };
   nixpkgs = pkgs.callPackage ../modules/misc/nixpkgs/test.nix { inherit evalMinimalConfig; };
   nixpkgs-config-allow-unfree =
diff --git a/nixos/tests/nixos-rebuild-specialisations.nix b/nixos/tests/nixos-rebuild-specialisations.nix
deleted file mode 100644
index 96ae337c8c58..000000000000
--- a/nixos/tests/nixos-rebuild-specialisations.nix
+++ /dev/null
@@ -1,132 +0,0 @@
-{ hostPkgs, ... }:
-{
-  name = "nixos-rebuild-specialisations";
-
-  # TODO: remove overlay from  nixos/modules/profiles/installation-device.nix
-  #        make it a _small package instead, then remove pkgsReadOnly = false;.
-  node.pkgsReadOnly = false;
-
-  nodes = {
-    machine =
-      { lib, pkgs, ... }:
-      {
-        imports = [
-          ../modules/profiles/installation-device.nix
-          ../modules/profiles/base.nix
-        ];
-
-        nix.settings = {
-          substituters = lib.mkForce [ ];
-          hashed-mirrors = null;
-          connect-timeout = 1;
-        };
-
-        system.includeBuildDependencies = true;
-
-        system.extraDependencies = [
-          # Not part of the initial build apparently?
-          pkgs.grub2
-        ];
-
-        system.switch.enable = true;
-
-        virtualisation = {
-          cores = 2;
-          memorySize = 4096;
-        };
-      };
-  };
-
-  testScript =
-    let
-      configFile =
-        hostPkgs.writeText "configuration.nix" # nix
-          ''
-            { lib, pkgs, ... }: {
-              imports = [
-                ./hardware-configuration.nix
-                <nixpkgs/nixos/modules/testing/test-instrumentation.nix>
-              ];
-
-              boot.loader.grub = {
-                enable = true;
-                device = "/dev/vda";
-                forceInstall = true;
-              };
-
-              documentation.enable = false;
-
-              environment.systemPackages = [
-                (pkgs.writeShellScriptBin "parent" "")
-              ];
-
-              specialisation.foo = {
-                inheritParentConfig = true;
-
-                configuration = { ... }: {
-                  environment.systemPackages = [
-                    (pkgs.writeShellScriptBin "foo" "")
-                  ];
-                };
-              };
-
-              specialisation.bar = {
-                inheritParentConfig = true;
-
-                configuration = { ... }: {
-                  environment.systemPackages = [
-                    (pkgs.writeShellScriptBin "bar" "")
-                  ];
-                };
-              };
-            }
-          '';
-
-    in
-    # python
-    ''
-      machine.start()
-      machine.succeed("udevadm settle")
-      machine.wait_for_unit("multi-user.target")
-
-      machine.succeed("nixos-generate-config")
-      machine.copy_from_host(
-          "${configFile}",
-          "/etc/nixos/configuration.nix",
-      )
-
-      with subtest("Switch to the base system"):
-          machine.succeed("nixos-rebuild switch")
-          machine.succeed("parent")
-          machine.fail("foo")
-          machine.fail("bar")
-
-      with subtest("Switch from base system into a specialization"):
-          machine.succeed("nixos-rebuild switch --specialisation foo")
-          machine.succeed("parent")
-          machine.succeed("foo")
-          machine.fail("bar")
-
-      with subtest("Switch from specialization into another specialization"):
-          machine.succeed("nixos-rebuild switch -c bar")
-          machine.succeed("parent")
-          machine.fail("foo")
-          machine.succeed("bar")
-
-      with subtest("Switch from specialization into the base system"):
-          machine.succeed("nixos-rebuild switch")
-          machine.succeed("parent")
-          machine.fail("foo")
-          machine.fail("bar")
-
-      with subtest("Switch into specialization using `nixos-rebuild test`"):
-          machine.succeed("nixos-rebuild test --specialisation foo")
-          machine.succeed("parent")
-          machine.succeed("foo")
-          machine.fail("bar")
-
-      with subtest("Make sure nonsense command combinations are forbidden"):
-          machine.fail("nixos-rebuild boot --specialisation foo")
-          machine.fail("nixos-rebuild boot -c foo")
-    '';
-}
diff --git a/nixos/tests/nixos-rebuild-store-path.nix b/nixos/tests/nixos-rebuild-store-path.nix
deleted file mode 100644
index c451ff865744..000000000000
--- a/nixos/tests/nixos-rebuild-store-path.nix
+++ /dev/null
@@ -1,101 +0,0 @@
-{ hostPkgs, ... }:
-{
-  name = "nixos-rebuild-store-path";
-
-  # TODO: remove overlay from  nixos/modules/profiles/installation-device.nix
-  #        make it a _small package instead, then remove pkgsReadOnly = false;.
-  node.pkgsReadOnly = false;
-
-  nodes = {
-    machine =
-      { lib, pkgs, ... }:
-      {
-        imports = [
-          ../modules/profiles/installation-device.nix
-          ../modules/profiles/base.nix
-        ];
-
-        nix.settings = {
-          substituters = lib.mkForce [ ];
-          hashed-mirrors = null;
-          connect-timeout = 1;
-        };
-
-        system.includeBuildDependencies = true;
-
-        system.extraDependencies = [
-          # Not part of the initial build apparently?
-          pkgs.grub2
-        ];
-
-        system.switch.enable = true;
-
-        virtualisation = {
-          cores = 2;
-          memorySize = 4096;
-        };
-      };
-  };
-
-  testScript =
-    let
-      configFile =
-        hostname:
-        hostPkgs.writeText "configuration.nix" # nix
-          ''
-            { lib, pkgs, ... }: {
-              imports = [
-                ./hardware-configuration.nix
-                <nixpkgs/nixos/modules/testing/test-instrumentation.nix>
-              ];
-
-              boot.loader.grub = {
-                enable = true;
-                device = "/dev/vda";
-                forceInstall = true;
-              };
-
-              documentation.enable = false;
-
-              networking.hostName = "${hostname}";
-            }
-          '';
-
-    in
-    # python
-    ''
-      machine.start()
-      machine.succeed("udevadm settle")
-      machine.wait_for_unit("multi-user.target")
-
-      machine.succeed("nixos-generate-config")
-
-      with subtest("Build configuration without switching"):
-          machine.copy_from_host(
-              "${configFile "store-path-test"}",
-              "/etc/nixos/configuration.nix",
-          )
-          store_path = machine.succeed("nix-build '<nixpkgs/nixos>' -A system --no-out-link").strip()
-          machine.succeed(f"test -f {store_path}/nixos-version")
-
-      with subtest("Switch using --store-path"):
-          machine.succeed(f"nixos-rebuild switch --store-path {store_path}")
-          hostname = machine.succeed("cat /etc/hostname").strip()
-          assert hostname == "store-path-test", f"Expected hostname 'store-path-test', got '{hostname}'"
-
-      with subtest("Test using --store-path"):
-          machine.copy_from_host(
-              "${configFile "store-path-test-2"}",
-              "/etc/nixos/configuration.nix",
-          )
-          store_path_2 = machine.succeed("nix-build '<nixpkgs/nixos>' -A system --no-out-link").strip()
-          machine.succeed(f"nixos-rebuild test --store-path {store_path_2}")
-          hostname = machine.succeed("cat /etc/hostname").strip()
-          assert hostname == "store-path-test-2", f"Expected hostname 'store-path-test-2', got '{hostname}'"
-
-      with subtest("Ensure --store-path rejects invalid combinations"):
-          machine.fail(f"nixos-rebuild switch --store-path {store_path} --rollback")
-          machine.fail(f"nixos-rebuild switch --store-path {store_path} --flake .")
-          machine.fail(f"nixos-rebuild build --store-path {store_path}")
-    '';
-}
diff --git a/nixos/tests/nixos-rebuild-target-host.nix b/nixos/tests/nixos-rebuild-target-host.nix
deleted file mode 100644
index ae872a205a0e..000000000000
--- a/nixos/tests/nixos-rebuild-target-host.nix
+++ /dev/null
@@ -1,198 +0,0 @@
-{ hostPkgs, ... }:
-{
-  name = "nixos-rebuild-target-host";
-
-  # TODO: remove overlay from  nixos/modules/profiles/installation-device.nix
-  #        make it a _small package instead, then remove pkgsReadOnly = false;.
-  node.pkgsReadOnly = false;
-
-  nodes = {
-    deployer =
-      { lib, pkgs, ... }:
-      let
-        inherit (import ./ssh-keys.nix pkgs) snakeOilPrivateKey snakeOilPublicKey;
-      in
-      {
-        imports = [ ../modules/profiles/installation-device.nix ];
-
-        nix.settings = {
-          substituters = lib.mkForce [ ];
-          hashed-mirrors = null;
-          connect-timeout = 1;
-        };
-
-        system.includeBuildDependencies = true;
-        # Needed so the offline build of the target config succeeds.
-        system.extraDependencies = [ pkgs.polkit-stdin-agent ];
-
-        virtualisation = {
-          cores = 2;
-          memorySize = 3072;
-        };
-
-        system.build.privateKey = snakeOilPrivateKey;
-        system.build.publicKey = snakeOilPublicKey;
-        system.switch.enable = true;
-
-        services.getty.autologinUser = lib.mkForce "root";
-      };
-
-    target =
-      { nodes, lib, ... }:
-      let
-        targetConfig = {
-          documentation.enable = false;
-          services.openssh.enable = true;
-
-          users.users.root.openssh.authorizedKeys.keys = [ nodes.deployer.system.build.publicKey ];
-          users.users.alice.openssh.authorizedKeys.keys = [ nodes.deployer.system.build.publicKey ];
-          users.users.bob.openssh.authorizedKeys.keys = [ nodes.deployer.system.build.publicKey ];
-
-          users.users.alice.extraGroups = [ "wheel" ];
-          users.users.bob.extraGroups = [ "wheel" ];
-
-          # Needed for --elevate=run0. NixOS's default polkit admin rule is
-          # `unix-group:wheel`, so bob (in wheel) can authenticate with his
-          # own password via polkit-stdin-agent.
-          system.tools.nixos-rebuild.enableRun0Elevation = true;
-
-          # Disable sudo for root to ensure sudo isn't called without `--sudo`
-          security.sudo.extraRules = lib.mkForce [
-            {
-              groups = [ "wheel" ];
-              commands = [ { command = "ALL"; } ];
-            }
-            {
-              users = [ "alice" ];
-              commands = [
-                {
-                  command = "ALL";
-                  options = [ "NOPASSWD" ];
-                }
-              ];
-            }
-          ];
-
-          nix.settings.trusted-users = [ "@wheel" ];
-        };
-      in
-      {
-        imports = [ ./common/user-account.nix ];
-
-        config = lib.mkMerge [
-          targetConfig
-          {
-            system.build = {
-              inherit targetConfig;
-            };
-            system.switch.enable = true;
-
-            networking.hostName = "target";
-          }
-        ];
-      };
-  };
-
-  testScript =
-    { nodes, ... }:
-    let
-      sshConfig = builtins.toFile "ssh.conf" ''
-        UserKnownHostsFile=/dev/null
-        StrictHostKeyChecking=no
-      '';
-
-      targetConfigJSON = hostPkgs.writeText "target-configuration.json" (
-        builtins.toJSON nodes.target.system.build.targetConfig
-      );
-
-      targetNetworkJSON = hostPkgs.writeText "target-network.json" (
-        builtins.toJSON nodes.target.system.build.networkConfig
-      );
-
-      configFile =
-        hostname:
-        hostPkgs.writeText "configuration.nix" # nix
-          ''
-            { lib, modulesPath, ... }: {
-              imports = [
-                (modulesPath + "/virtualisation/qemu-vm.nix")
-                (modulesPath + "/testing/test-instrumentation.nix")
-                (modulesPath + "/../tests/common/user-account.nix")
-                (lib.modules.importJSON ./target-configuration.json)
-                (lib.modules.importJSON ./target-network.json)
-                ./hardware-configuration.nix
-              ];
-
-              boot.loader.grub = {
-                enable = true;
-                device = "/dev/vda";
-                forceInstall = true;
-              };
-
-              # this will be asserted
-              networking.hostName = "${hostname}";
-            }
-          '';
-    in
-    # python
-    ''
-      start_all()
-      target.wait_for_open_port(22)
-
-      deployer.wait_until_succeeds("ping -c1 target")
-      deployer.succeed("install -Dm 600 ${nodes.deployer.system.build.privateKey} ~root/.ssh/id_ecdsa")
-      deployer.succeed("install ${sshConfig} ~root/.ssh/config")
-
-      target.succeed("nixos-generate-config")
-      deployer.succeed("scp alice@target:/etc/nixos/hardware-configuration.nix /root/hardware-configuration.nix")
-
-      deployer.copy_from_host("${configFile "config-1-deployed"}", "/root/configuration-1.nix")
-      deployer.copy_from_host("${configFile "config-2-deployed"}", "/root/configuration-2.nix")
-      deployer.copy_from_host("${configFile "config-3-deployed"}", "/root/configuration-3.nix")
-      deployer.copy_from_host("${configFile "config-4-deployed"}", "/root/configuration-4.nix")
-      deployer.copy_from_host("${targetNetworkJSON}", "/root/target-network.json")
-      deployer.copy_from_host("${targetConfigJSON}", "/root/target-configuration.json")
-
-      # Ensure sudo is disabled for root
-      target.fail("sudo true")
-
-      # This test also ensures that sudo is not called without --sudo
-      with subtest("Deploy to root@target"):
-        deployer.succeed("nixos-rebuild switch -I nixos-config=/root/configuration-1.nix --target-host root@target &>/dev/console")
-        target_hostname = deployer.succeed("ssh alice@target cat /etc/hostname").rstrip()
-        assert target_hostname == "config-1-deployed", f"{target_hostname=}"
-
-      with subtest("Deploy to alice@target with passwordless sudo"):
-        deployer.succeed("nixos-rebuild switch -I nixos-config=/root/configuration-2.nix --target-host alice@target --sudo &>/dev/console")
-        target_hostname = deployer.succeed("ssh alice@target cat /etc/hostname").rstrip()
-        assert target_hostname == "config-2-deployed", f"{target_hostname=}"
-
-      with subtest("Deploy to bob@target with password-based sudo"):
-        deployer.wait_for_unit("multi-user.target")
-        deployer.send_chars("nixos-rebuild switch -I nixos-config=/root/configuration-3.nix --target-host bob@target --ask-sudo-password\n")
-        deployer.wait_until_tty_matches("1", "password for bob")
-        deployer.send_chars("${nodes.target.users.users.bob.password}\n")
-        deployer.wait_until_tty_matches("1", "Done. The new configuration is /nix/store/.*config-3-deployed")
-        target_hostname = deployer.succeed("ssh alice@target cat /etc/hostname").rstrip()
-        assert target_hostname == "config-3-deployed", f"{target_hostname=}"
-
-      with subtest("Deploy to bob@target with run0 and password"):
-        # polkit-stdin-agent registers an agent for systemd-run on the
-        # target and answers the PAM conversation with the password we
-        # supply locally. The agent is resolved on the target from
-        # <toplevel>/sw/bin (see Run0Elevator._remote_agent_argv).
-        deployer.send_chars("nixos-rebuild switch -I nixos-config=/root/configuration-4.nix --target-host bob@target --elevate=run0 --ask-elevate-password\n")
-        deployer.wait_until_tty_matches("1", "\\[run0\\] password for bob@target")
-        deployer.send_chars("${nodes.target.users.users.bob.password}\n")
-        deployer.wait_until_tty_matches("1", "Done. The new configuration is /nix/store/.*config-4-deployed")
-        target_hostname = deployer.succeed("ssh alice@target cat /etc/hostname").rstrip()
-        assert target_hostname == "config-4-deployed", f"{target_hostname=}"
-        # The target-arch agent is reachable at the stable sw/bin path.
-        target.succeed("test -x /run/current-system/sw/bin/polkit-stdin-agent")
-
-      with subtest("Deploy works with very long TMPDIR"):
-        tmp_dir = "/var/folder/veryveryveryveryverylongpathnamethatdoesnotworkwithcontrolpath"
-        deployer.succeed(f"mkdir -p {tmp_dir}")
-        deployer.succeed(f"TMPDIR={tmp_dir} nixos-rebuild switch -I nixos-config=/root/configuration-1.nix --target-host root@target &>/dev/console")
-    '';
-}
diff --git a/nixos/tests/nixos-rebuild/common.nix b/nixos/tests/nixos-rebuild/common.nix
new file mode 100644
index 000000000000..6f2adca821eb
--- /dev/null
+++ b/nixos/tests/nixos-rebuild/common.nix
@@ -0,0 +1,65 @@
+# Shared scaffolding for the nixos-rebuild VM tests: a self-contained
+# machine that can run `nixos-rebuild` offline against a configuration
+# derived from its own, plus a helper to write that configuration.
+{ hostPkgs, ... }:
+{
+  # TODO: remove overlay from  nixos/modules/profiles/installation-device.nix
+  #        make it a _small package instead, then remove pkgsReadOnly = false;.
+  node.pkgsReadOnly = false;
+
+  nodes = {
+    machine =
+      { lib, pkgs, ... }:
+      {
+        imports = [
+          ../../modules/profiles/installation-device.nix
+          ../../modules/profiles/base.nix
+        ];
+
+        nix.settings = {
+          substituters = lib.mkForce [ ];
+          hashed-mirrors = null;
+          connect-timeout = 1;
+        };
+
+        system.includeBuildDependencies = true;
+
+        system.extraDependencies = [
+          # Not part of the initial build apparently?
+          pkgs.grub2
+        ];
+
+        system.switch.enable = true;
+
+        virtualisation = {
+          cores = 2;
+          memorySize = 4096;
+        };
+      };
+  };
+
+  # Writes a configuration.nix for use inside the machine: `extraConfig` is
+  # spliced into a configuration matching the machine's own, so that
+  # `nixos-rebuild` can rebuild it without network access.
+  _module.args.mkConfigFile =
+    extraConfig:
+    hostPkgs.writeText "configuration.nix" # nix
+      ''
+        { lib, pkgs, ... }: {
+          imports = [
+            ./hardware-configuration.nix
+            <nixpkgs/nixos/modules/testing/test-instrumentation.nix>
+          ];
+
+          boot.loader.grub = {
+            enable = true;
+            device = "/dev/vda";
+            forceInstall = true;
+          };
+
+          documentation.enable = false;
+
+        ${extraConfig}
+        }
+      '';
+}
diff --git a/nixos/tests/nixos-rebuild/specialisations.nix b/nixos/tests/nixos-rebuild/specialisations.nix
new file mode 100644
index 000000000000..5bc67e8eec05
--- /dev/null
+++ b/nixos/tests/nixos-rebuild/specialisations.nix
@@ -0,0 +1,81 @@
+{ mkConfigFile, ... }:
+{
+  name = "nixos-rebuild-specialisations";
+
+  imports = [ ./common.nix ];
+
+  testScript =
+    let
+      configFile = mkConfigFile ''
+        environment.systemPackages = [
+          (pkgs.writeShellScriptBin "parent" "")
+        ];
+
+        specialisation.foo = {
+          inheritParentConfig = true;
+
+          configuration = { ... }: {
+            environment.systemPackages = [
+              (pkgs.writeShellScriptBin "foo" "")
+            ];
+          };
+        };
+
+        specialisation.bar = {
+          inheritParentConfig = true;
+
+          configuration = { ... }: {
+            environment.systemPackages = [
+              (pkgs.writeShellScriptBin "bar" "")
+            ];
+          };
+        };
+      '';
+    in
+    # python
+    ''
+      machine.start()
+      machine.succeed("udevadm settle")
+      machine.wait_for_unit("multi-user.target")
+
+      machine.succeed("nixos-generate-config")
+      machine.copy_from_host(
+          "${configFile}",
+          "/etc/nixos/configuration.nix",
+      )
+
+      with subtest("Switch to the base system"):
+          machine.succeed("nixos-rebuild switch")
+          machine.succeed("parent")
+          machine.fail("foo")
+          machine.fail("bar")
+
+      with subtest("Switch from base system into a specialization"):
+          machine.succeed("nixos-rebuild switch --specialisation foo")
+          machine.succeed("parent")
+          machine.succeed("foo")
+          machine.fail("bar")
+
+      with subtest("Switch from specialization into another specialization"):
+          machine.succeed("nixos-rebuild switch -c bar")
+          machine.succeed("parent")
+          machine.fail("foo")
+          machine.succeed("bar")
+
+      with subtest("Switch from specialization into the base system"):
+          machine.succeed("nixos-rebuild switch")
+          machine.succeed("parent")
+          machine.fail("foo")
+          machine.fail("bar")
+
+      with subtest("Switch into specialization using `nixos-rebuild test`"):
+          machine.succeed("nixos-rebuild test --specialisation foo")
+          machine.succeed("parent")
+          machine.succeed("foo")
+          machine.fail("bar")
+
+      with subtest("Make sure nonsense command combinations are forbidden"):
+          machine.fail("nixos-rebuild boot --specialisation foo")
+          machine.fail("nixos-rebuild boot -c foo")
+    '';
+}
diff --git a/nixos/tests/nixos-rebuild/store-path.nix b/nixos/tests/nixos-rebuild/store-path.nix
new file mode 100644
index 000000000000..8c0c448237ab
--- /dev/null
+++ b/nixos/tests/nixos-rebuild/store-path.nix
@@ -0,0 +1,51 @@
+{ mkConfigFile, ... }:
+{
+  name = "nixos-rebuild-store-path";
+
+  imports = [ ./common.nix ];
+
+  testScript =
+    let
+      configFile =
+        hostname:
+        mkConfigFile ''
+          networking.hostName = "${hostname}";
+        '';
+    in
+    # python
+    ''
+      machine.start()
+      machine.succeed("udevadm settle")
+      machine.wait_for_unit("multi-user.target")
+
+      machine.succeed("nixos-generate-config")
+
+      with subtest("Build configuration without switching"):
+          machine.copy_from_host(
+              "${configFile "store-path-test"}",
+              "/etc/nixos/configuration.nix",
+          )
+          store_path = machine.succeed("nix-build '<nixpkgs/nixos>' -A system --no-out-link").strip()
+          machine.succeed(f"test -f {store_path}/nixos-version")
+
+      with subtest("Switch using --store-path"):
+          machine.succeed(f"nixos-rebuild switch --store-path {store_path}")
+          hostname = machine.succeed("cat /etc/hostname").strip()
+          assert hostname == "store-path-test", f"Expected hostname 'store-path-test', got '{hostname}'"
+
+      with subtest("Test using --store-path"):
+          machine.copy_from_host(
+              "${configFile "store-path-test-2"}",
+              "/etc/nixos/configuration.nix",
+          )
+          store_path_2 = machine.succeed("nix-build '<nixpkgs/nixos>' -A system --no-out-link").strip()
+          machine.succeed(f"nixos-rebuild test --store-path {store_path_2}")
+          hostname = machine.succeed("cat /etc/hostname").strip()
+          assert hostname == "store-path-test-2", f"Expected hostname 'store-path-test-2', got '{hostname}'"
+
+      with subtest("Ensure --store-path rejects invalid combinations"):
+          machine.fail(f"nixos-rebuild switch --store-path {store_path} --rollback")
+          machine.fail(f"nixos-rebuild switch --store-path {store_path} --flake .")
+          machine.fail(f"nixos-rebuild build --store-path {store_path}")
+    '';
+}
diff --git a/nixos/tests/nixos-rebuild/target-host.nix b/nixos/tests/nixos-rebuild/target-host.nix
new file mode 100644
index 000000000000..c2e9e3951c39
--- /dev/null
+++ b/nixos/tests/nixos-rebuild/target-host.nix
@@ -0,0 +1,198 @@
+{ hostPkgs, ... }:
+{
+  name = "nixos-rebuild-target-host";
+
+  # TODO: remove overlay from  nixos/modules/profiles/installation-device.nix
+  #        make it a _small package instead, then remove pkgsReadOnly = false;.
+  node.pkgsReadOnly = false;
+
+  nodes = {
+    deployer =
+      { lib, pkgs, ... }:
+      let
+        inherit (import ../ssh-keys.nix pkgs) snakeOilPrivateKey snakeOilPublicKey;
+      in
+      {
+        imports = [ ../../modules/profiles/installation-device.nix ];
+
+        nix.settings = {
+          substituters = lib.mkForce [ ];
+          hashed-mirrors = null;
+          connect-timeout = 1;
+        };
+
+        system.includeBuildDependencies = true;
+        # Needed so the offline build of the target config succeeds.
+        system.extraDependencies = [ pkgs.polkit-stdin-agent ];
+
+        virtualisation = {
+          cores = 2;
+          memorySize = 3072;
+        };
+
+        system.build.privateKey = snakeOilPrivateKey;
+        system.build.publicKey = snakeOilPublicKey;
+        system.switch.enable = true;
+
+        services.getty.autologinUser = lib.mkForce "root";
+      };
+
+    target =
+      { nodes, lib, ... }:
+      let
+        targetConfig = {
+          documentation.enable = false;
+          services.openssh.enable = true;
+
+          users.users.root.openssh.authorizedKeys.keys = [ nodes.deployer.system.build.publicKey ];
+          users.users.alice.openssh.authorizedKeys.keys = [ nodes.deployer.system.build.publicKey ];
+          users.users.bob.openssh.authorizedKeys.keys = [ nodes.deployer.system.build.publicKey ];
+
+          users.users.alice.extraGroups = [ "wheel" ];
+          users.users.bob.extraGroups = [ "wheel" ];
+
+          # Needed for --elevate=run0. NixOS's default polkit admin rule is
+          # `unix-group:wheel`, so bob (in wheel) can authenticate with his
+          # own password via polkit-stdin-agent.
+          system.tools.nixos-rebuild.enableRun0Elevation = true;
+
+          # Disable sudo for root to ensure sudo isn't called without `--sudo`
+          security.sudo.extraRules = lib.mkForce [
+            {
+              groups = [ "wheel" ];
+              commands = [ { command = "ALL"; } ];
+            }
+            {
+              users = [ "alice" ];
+              commands = [
+                {
+                  command = "ALL";
+                  options = [ "NOPASSWD" ];
+                }
+              ];
+            }
+          ];
+
+          nix.settings.trusted-users = [ "@wheel" ];
+        };
+      in
+      {
+        imports = [ ../common/user-account.nix ];
+
+        config = lib.mkMerge [
+          targetConfig
+          {
+            system.build = {
+              inherit targetConfig;
+            };
+            system.switch.enable = true;
+
+            networking.hostName = "target";
+          }
+        ];
+      };
+  };
+
+  testScript =
+    { nodes, ... }:
+    let
+      sshConfig = builtins.toFile "ssh.conf" ''
+        UserKnownHostsFile=/dev/null
+        StrictHostKeyChecking=no
+      '';
+
+      targetConfigJSON = hostPkgs.writeText "target-configuration.json" (
+        builtins.toJSON nodes.target.system.build.targetConfig
+      );
+
+      targetNetworkJSON = hostPkgs.writeText "target-network.json" (
+        builtins.toJSON nodes.target.system.build.networkConfig
+      );
+
+      configFile =
+        hostname:
+        hostPkgs.writeText "configuration.nix" # nix
+          ''
+            { lib, modulesPath, ... }: {
+              imports = [
+                (modulesPath + "/virtualisation/qemu-vm.nix")
+                (modulesPath + "/testing/test-instrumentation.nix")
+                (modulesPath + "/../tests/common/user-account.nix")
+                (lib.modules.importJSON ./target-configuration.json)
+                (lib.modules.importJSON ./target-network.json)
+                ./hardware-configuration.nix
+              ];
+
+              boot.loader.grub = {
+                enable = true;
+                device = "/dev/vda";
+                forceInstall = true;
+              };
+
+              # this will be asserted
+              networking.hostName = "${hostname}";
+            }
+          '';
+    in
+    # python
+    ''
+      start_all()
+      target.wait_for_open_port(22)
+
+      deployer.wait_until_succeeds("ping -c1 target")
+      deployer.succeed("install -Dm 600 ${nodes.deployer.system.build.privateKey} ~root/.ssh/id_ecdsa")
+      deployer.succeed("install ${sshConfig} ~root/.ssh/config")
+
+      target.succeed("nixos-generate-config")
+      deployer.succeed("scp alice@target:/etc/nixos/hardware-configuration.nix /root/hardware-configuration.nix")
+
+      deployer.copy_from_host("${configFile "config-1-deployed"}", "/root/configuration-1.nix")
+      deployer.copy_from_host("${configFile "config-2-deployed"}", "/root/configuration-2.nix")
+      deployer.copy_from_host("${configFile "config-3-deployed"}", "/root/configuration-3.nix")
+      deployer.copy_from_host("${configFile "config-4-deployed"}", "/root/configuration-4.nix")
+      deployer.copy_from_host("${targetNetworkJSON}", "/root/target-network.json")
+      deployer.copy_from_host("${targetConfigJSON}", "/root/target-configuration.json")
+
+      # Ensure sudo is disabled for root
+      target.fail("sudo true")
+
+      # This test also ensures that sudo is not called without --sudo
+      with subtest("Deploy to root@target"):
+        deployer.succeed("nixos-rebuild switch -I nixos-config=/root/configuration-1.nix --target-host root@target &>/dev/console")
+        target_hostname = deployer.succeed("ssh alice@target cat /etc/hostname").rstrip()
+        assert target_hostname == "config-1-deployed", f"{target_hostname=}"
+
+      with subtest("Deploy to alice@target with passwordless sudo"):
+        deployer.succeed("nixos-rebuild switch -I nixos-config=/root/configuration-2.nix --target-host alice@target --sudo &>/dev/console")
+        target_hostname = deployer.succeed("ssh alice@target cat /etc/hostname").rstrip()
+        assert target_hostname == "config-2-deployed", f"{target_hostname=}"
+
+      with subtest("Deploy to bob@target with password-based sudo"):
+        deployer.wait_for_unit("multi-user.target")
+        deployer.send_chars("nixos-rebuild switch -I nixos-config=/root/configuration-3.nix --target-host bob@target --ask-sudo-password\n")
+        deployer.wait_until_tty_matches("1", "password for bob")
+        deployer.send_chars("${nodes.target.users.users.bob.password}\n")
+        deployer.wait_until_tty_matches("1", "Done. The new configuration is /nix/store/.*config-3-deployed")
+        target_hostname = deployer.succeed("ssh alice@target cat /etc/hostname").rstrip()
+        assert target_hostname == "config-3-deployed", f"{target_hostname=}"
+
+      with subtest("Deploy to bob@target with run0 and password"):
+        # polkit-stdin-agent registers an agent for systemd-run on the
+        # target and answers the PAM conversation with the password we
+        # supply locally. The agent is resolved on the target from
+        # <toplevel>/sw/bin (see Run0Elevator._remote_agent_argv).
+        deployer.send_chars("nixos-rebuild switch -I nixos-config=/root/configuration-4.nix --target-host bob@target --elevate=run0 --ask-elevate-password\n")
+        deployer.wait_until_tty_matches("1", "\\[run0\\] password for bob@target")
+        deployer.send_chars("${nodes.target.users.users.bob.password}\n")
+        deployer.wait_until_tty_matches("1", "Done. The new configuration is /nix/store/.*config-4-deployed")
+        target_hostname = deployer.succeed("ssh alice@target cat /etc/hostname").rstrip()
+        assert target_hostname == "config-4-deployed", f"{target_hostname=}"
+        # The target-arch agent is reachable at the stable sw/bin path.
+        target.succeed("test -x /run/current-system/sw/bin/polkit-stdin-agent")
+
+      with subtest("Deploy works with very long TMPDIR"):
+        tmp_dir = "/var/folder/veryveryveryveryverylongpathnamethatdoesnotworkwithcontrolpath"
+        deployer.succeed(f"mkdir -p {tmp_dir}")
+        deployer.succeed(f"TMPDIR={tmp_dir} nixos-rebuild switch -I nixos-config=/root/configuration-1.nix --target-host root@target &>/dev/console")
+    '';
+}
