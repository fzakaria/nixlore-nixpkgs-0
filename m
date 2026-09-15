From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/testing: run nspawn tests inside qemu on darwin
Date: Tue, 15 Sep 2026 02:22:18 +0000
Message-ID: <563416.patch.d6c82714075f@nixpkgs.nixlore.dev>
In-Reply-To: <563416@nixpkgs.nixlore.dev>
References: <563416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563416/commits/d6c82714075f5a3c84b74409cfe7bc05cb0a1dc7
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nested qemu is slow, so keeping it to homogenous (container only) tests,
which should cover the majority of nspawn tests.

To help visualize the intended encapsulation, a "screenshot" from `nom`:

                  ┌─ ↓ ✔ etc-aarch64-linux
               ┌─ ↓ ✔ nixos-system-machine-test-aarch64-linux
            ┌─ ↓ ✔ run-machine-nspawn-aarch64-linux
         ┌─ ↓ ✔ driverConfiguration.json-aarch64-linux
      ┌─ ↓ ✔ nixos-test-driver-timekpr-aarch64-linux
   ├─ ⏵ test-script
┌─ ⏸ nixos-test-driver-timekpr
⏸ vm-test-run-timekpr
---
 ...nning-nixos-tests-interactively.section.md |  4 +-
 .../running-nixos-tests.section.md            |  6 +-
 .../writing-nixos-tests.section.md            |  7 +++
 nixos/lib/testing/default.nix                 |  1 +
 nixos/lib/testing/meta.nix                    |  7 ++-
 nixos/lib/testing/nodes.nix                   |  1 +
 nixos/lib/testing/nspawn-in-qemu.nix          | 56 +++++++++++++++++++
 7 files changed, 77 insertions(+), 5 deletions(-)
 create mode 100644 nixos/lib/testing/nspawn-in-qemu.nix

diff --git a/nixos/doc/manual/development/running-nixos-tests-interactively.section.md b/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
index 78df8d3d77c7..0914214ce628 100644
--- a/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
+++ b/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
@@ -11,8 +11,8 @@ $ ./result/bin/nixos-test-driver
 ```
 
 ::: {.note}
-Tests using `systemd-nspawn` container machines require root privileges to run interactively,
-since the driver calls `systemd-nspawn` directly to start the containers:
+Tests using `systemd-nspawn` container machines can only run interactively on Linux.
+They require root privileges since the driver calls `systemd-nspawn` directly to start the containers:
 
 ```
 $ sudo ./result/bin/nixos-test-driver
diff --git a/nixos/doc/manual/development/running-nixos-tests.section.md b/nixos/doc/manual/development/running-nixos-tests.section.md
index 3b1093f20a2a..c35036f4b816 100644
--- a/nixos/doc/manual/development/running-nixos-tests.section.md
+++ b/nixos/doc/manual/development/running-nixos-tests.section.md
@@ -28,8 +28,12 @@ These features are autodetected locally, but `apple-virt` is only autodetected s
 Features of **remote builders** must additionally be configured manually on the client, e.g. on NixOS with [`nix.buildMachines.*.supportedFeatures`](https://search.nixos.org/options?show=nix.buildMachines.*.supportedFeatures&sort=alpha_asc&query=nix.buildMachines) or through general [Nix configuration](https://nixos.org/manual/nix/stable/advanced-topics/distributed-builds).
 
 If you run the tests on a **macOS** machine, you also need a "remote" builder for Linux; possibly a VM. [nix-darwin](https://daiderd.com/nix-darwin/) users may enable [`nix.linux-builder.enable`](https://daiderd.com/nix-darwin/manual/index.html#opt-nix.linux-builder.enable) to launch such a VM.
+On macOS, container-only tests run `systemd-nspawn` inside a Linux QEMU virtual machine.
+They require the `apple-virt` system feature but do not require the macOS builder to support `uid-range`.
+Tests that use both containers and QEMU virtual machine nodes are not supported on macOS.
+Supporting them would require nested QEMU virtual machines, which would be slow.
 
-NixOS tests using `systemd-nspawn` [`containers`](#test-opt-containers) require the Nix daemon to be
+On Linux, NixOS tests using `systemd-nspawn` [`containers`](#test-opt-containers) require the Nix daemon to be
 configured with the following settings:
 
 ```nix
diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
index a6c16f02077f..4e4e5c0e91aa 100644
--- a/nixos/doc/manual/development/writing-nixos-tests.section.md
+++ b/nixos/doc/manual/development/writing-nixos-tests.section.md
@@ -156,6 +156,13 @@ Some advantages of virtual machines over containers are:
   (Switching to a specialisation requires the creation of SUID/SGID wrappers, which is disallowed in `systemd-nspawn` within the Nix sandbox.)
 - Virtual machines allow the execution of `setuid` binaries.
 
+On Darwin, tests that define containers but no virtual machine nodes run the
+containers inside a Linux QEMU virtual machine. In this case, the containers
+share the kernel of that virtual machine, and [`nodeDefaults`](#test-opt-nodeDefaults)
+configures the virtual machine. Tests that define both containers and virtual
+machine nodes are not supported on Darwin. See the
+[system requirements](#sec-running-nixos-tests-requirements) for details.
+
 Refer to the sections on [QEMU virtual machines](#ssec-nixos-test-qemu-vms)
 and [systemd-nspawn containers](#ssec-nixos-test-nspawn-containers) below
 for more details on configuring each type of machine.
diff --git a/nixos/lib/testing/default.nix b/nixos/lib/testing/default.nix
index 45e82693d265..5191e47d31cd 100644
--- a/nixos/lib/testing/default.nix
+++ b/nixos/lib/testing/default.nix
@@ -27,6 +27,7 @@ let
     ./name.nix
     ./network.nix
     ./nodes.nix
+    ./nspawn-in-qemu.nix
     ./pkgs.nix
     ./run.nix
     ./testScript.nix
diff --git a/nixos/lib/testing/meta.nix b/nixos/lib/testing/meta.nix
index d179c9090dad..5e4fa691838d 100644
--- a/nixos/lib/testing/meta.nix
+++ b/nixos/lib/testing/meta.nix
@@ -76,9 +76,12 @@ in
             };
             platforms = mkOption {
               type = types.listOf types.raw;
-              default = lib.platforms.linux ++ lib.optionals (config.containers == { }) lib.platforms.darwin;
+              default =
+                lib.platforms.linux
+                ++ lib.optionals (config.containers == { } || config.nodes == { }) lib.platforms.darwin;
               defaultText = literalMD ''
-                `lib.platforms.linux ++ lib.platforms.darwin` when no containers are configured; otherwise `lib.platforms.linux`.
+                Linux is supported in all cases. Darwin is only supported for
+                tests that run solely VMs or solely containers.
               '';
               description = ''
                 Sets the [`meta.platforms`](https://nixos.org/manual/nixpkgs/stable/#var-meta-platforms) attribute on the [{option}`test`](#test-opt-test) derivation.
diff --git a/nixos/lib/testing/nodes.nix b/nixos/lib/testing/nodes.nix
index 6a90990b1829..e87ea3fe8893 100644
--- a/nixos/lib/testing/nodes.nix
+++ b/nixos/lib/testing/nodes.nix
@@ -220,6 +220,7 @@ in
     nodeDefaults = mkOption {
       description = ''
         NixOS configuration that is applied to all [{option}`nodes`](#test-opt-nodes).
+        For container-only tests on Darwin, it is applied to the virtual machine in which the containers run.
       '';
       type = types.deferredModule;
       default = { };
diff --git a/nixos/lib/testing/nspawn-in-qemu.nix b/nixos/lib/testing/nspawn-in-qemu.nix
new file mode 100644
index 000000000000..1875fde02014
--- /dev/null
+++ b/nixos/lib/testing/nspawn-in-qemu.nix
@@ -0,0 +1,56 @@
+{
+  config,
+  hostPkgs,
+  lib,
+  ...
+}:
+let
+  runInQemu = (
+    hostPkgs.stdenv.hostPlatform.isDarwin && (config.containers != { } && config.nodes == { })
+  );
+
+  wrappedTest = (import ./default.nix { inherit lib; }).runTest {
+    inherit hostPkgs;
+    inherit (config)
+      name
+      nodeDefaults
+      globalTimeout
+      ;
+
+    # Qemu tests grant 1GiB; allocate some more for nspawn infra and,
+    # potentially, multiple containers.
+    nodes.runner.virtualisation.memorySize = lib.mkDefault 2048;
+
+    meta = lib.removeAttrs config.meta [
+      "maintainersPosition"
+      "teamsPosition"
+    ];
+
+    testScript =
+      { nodes, ... }:
+      let
+        sharedDir = nodes.runner.virtualisation.sharedDirectories.shared.target;
+      in
+      ''
+        import shutil
+
+        runner.start()
+        runner.succeed(
+            "${lib.getExe config.driver} --output_directory ${lib.escapeShellArg sharedDir} 2>&1 "
+            "| tee /dev/console >/dev/null",
+            timeout=None,
+        )
+        shutil.copytree(runner.shared_dir, driver.out_dir, dirs_exist_ok=True)
+      '';
+
+    passthru.driverInteractive = lib.mkForce (
+      throw "Interactive nspawn tests are not supported on Darwin"
+    );
+  };
+in
+{
+  config = lib.mkIf runInQemu {
+    testDriverPkgs = hostPkgs.pkgsLinux;
+    test = lib.mkForce wrappedTest;
+  };
+}
