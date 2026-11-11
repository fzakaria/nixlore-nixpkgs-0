From: "Jacek Galowicz" <jacek@applicative.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bootvine: add nixos test
Date: Wed, 11 Nov 2026 14:20:13 +0000
Message-ID: <586741.patch.bc99d58177b5@nixpkgs.nixlore.dev>
In-Reply-To: <586741@nixpkgs.nixlore.dev>
References: <586741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586741/commits/bc99d58177b57cc71fca4a93f86c982f92411741
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix            |  1 +
 nixos/tests/bootvine.nix             | 90 ++++++++++++++++++++++++++++
 pkgs/by-name/bo/bootvine/package.nix |  6 +-
 3 files changed, 96 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/bootvine.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 5f9d855cc42f..5b275a9cdb6a 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -371,6 +371,7 @@ in
   boot = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./boot.nix { };
   boot-stage2 = runTest ./boot-stage2.nix;
   bootspec = handleTestOn [ "x86_64-linux" ] ./bootspec.nix { };
+  bootvine = runTest ./bootvine.nix;
   borgbackup = runTest ./borgbackup.nix;
   borgmatic = runTest ./borgmatic.nix;
   bpf = runTestOn [ "x86_64-linux" "aarch64-linux" ] ./bpf.nix;
diff --git a/nixos/tests/bootvine.nix b/nixos/tests/bootvine.nix
new file mode 100644
index 000000000000..4720546d0381
--- /dev/null
+++ b/nixos/tests/bootvine.nix
@@ -0,0 +1,90 @@
+{ lib, ... }:
+{
+  name = "bootvine";
+
+  meta.maintainers = with lib.maintainers; [
+    tfc
+    wvhulle
+  ];
+
+  nodes.machine = {
+    testing.initrdBackdoor = true;
+
+    # Hold the initrd and stage 2 up until test script can look at it
+    boot.initrd.systemd.services.hold-initrd = {
+      wantedBy = [ "initrd.target" ];
+      before = [ "initrd.target" ];
+      unitConfig.DefaultDependencies = false;
+      serviceConfig = {
+        Type = "oneshot";
+        ExecStart = "script 'until [ -e /run/release-initrd ]; do sleep 0.1; done'";
+      };
+    };
+    systemd.services = {
+      hold-stage2 = {
+        wantedBy = [ "multi-user.target" ];
+        serviceConfig = {
+          Type = "oneshot";
+          ExecStart = "script 'until [ -e /run/release-stage2 ]; do sleep 0.1; done'";
+        };
+      };
+      # test script needs its shell while stage 2 is held
+      backdoor.before = [ "hold-stage2.service" ];
+    };
+
+    services.bootvine = {
+      enable = true;
+      settings = {
+        colors.tree.running-marker = "light-yellow";
+        timing.keep-final-frame-for = "500ms";
+      };
+    };
+  };
+
+  testScript = /* python */ ''
+    def foreground_terminal():
+        return machine.succeed("cat /sys/class/tty/tty0/active").strip()
+
+    def config_file():
+        exec_start = machine.succeed("systemctl show -p ExecStart --value bootvine.service")
+        t.assertIn("--config", exec_start)
+        path = exec_start.split("--config ")[1].split()[0]
+        return machine.succeed(f"cat {path}")
+
+    machine.start()
+
+    with subtest("bootvine draws the boot tree in the initrd"):
+        machine.wait_for_unit("bootvine.service")
+        t.assertIn("light-yellow", config_file())
+        # The initrd has no grep, so compare in Python.
+        retry(lambda _: foreground_terminal() == "tty12", timeout_seconds=30)
+        retry(lambda _: "Initrd" in machine.succeed("cat /dev/vcs12"), timeout_seconds=30)
+        machine.screenshot("1-initrd")
+
+    machine.succeed("touch /run/release-initrd")
+    machine.switch_root()
+
+    with subtest("bootvine keeps drawing in stage 2"):
+        retry(lambda _: "hold-stage2" in machine.succeed("cat /dev/vcs12"), timeout_seconds=30)
+        t.assertEqual(foreground_terminal(), "tty12")
+        machine.screenshot("2-stage2")
+
+    machine.succeed("touch /run/release-stage2")
+
+    with subtest("bootvine hands the console over in stage 2"):
+        machine.wait_for_unit("multi-user.target")
+        t.assertIn("light-yellow", config_file())
+        machine.fail("test -e /etc/bootvine.toml")
+        machine.wait_until_fails("systemctl is-active bootvine.service", timeout=60)
+        journal = machine.succeed("journalctl -b -u bootvine -o cat")
+        t.assertIn("handing the console over", journal)
+        t.assertNotIn("ignoring", journal, "bootvine rejected its configuration")
+        t.assertNotEqual(foreground_terminal(), "tty12", "bootvine kept the console")
+        machine.wait_until_tty_matches("1", "login: ")
+        machine.screenshot("3-handed-over")
+
+    with subtest("bootvine is set up for shutdown"):
+        wants = machine.succeed("systemctl show -p Wants --value shutdown.target")
+        t.assertIn("bootvine-shutdown.service", wants)
+  '';
+}
diff --git a/pkgs/by-name/bo/bootvine/package.nix b/pkgs/by-name/bo/bootvine/package.nix
index 47593897534a..e21ace05e33c 100644
--- a/pkgs/by-name/bo/bootvine/package.nix
+++ b/pkgs/by-name/bo/bootvine/package.nix
@@ -7,6 +7,7 @@
   systemdLibs,
   nix-update-script,
   versionCheckHook,
+  nixosTests,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -41,7 +42,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.nixos = nixosTests.bootvine;
+  };
 
   meta = {
     changelog = "https://codeberg.org/wvhulle/bootvine/releases/tag/${finalAttrs.src.tag}";
