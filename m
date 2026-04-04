From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ramoops: init
Date: Sat, 04 Apr 2026 14:03:24 +0000
Message-ID: <506633.patch.91ff13e2a538@nixpkgs.nixlore.dev>
In-Reply-To: <506633@nixpkgs.nixlore.dev>
References: <506633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506633/commits/91ff13e2a538e5d8663c023471af4e9d8b4ee854
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 nixos/modules/module-list.nix         |  1 +
 nixos/modules/system/boot/ramoops.nix | 47 +++++++++++++++++++++++++++
 nixos/tests/systemd-pstore.nix        | 14 +++++++-
 3 files changed, 61 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/system/boot/ramoops.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index ab0b67fe0fc3..e9da51869008 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1905,6 +1905,7 @@
   ./system/boot/nix-store-veritysetup.nix
   ./system/boot/plymouth-tpm2-totp.nix
   ./system/boot/plymouth.nix
+  ./system/boot/ramoops.nix
   ./system/boot/resolved.nix
   ./system/boot/shutdown.nix
   ./system/boot/stage-1.nix
diff --git a/nixos/modules/system/boot/ramoops.nix b/nixos/modules/system/boot/ramoops.nix
new file mode 100644
index 000000000000..a78e40490235
--- /dev/null
+++ b/nixos/modules/system/boot/ramoops.nix
@@ -0,0 +1,47 @@
+{
+  config,
+  lib,
+  ...
+}:
+
+let
+  cfg = config.boot.ramoops;
+
+  inherit (lib)
+    mkEnableOption
+    mkIf
+    mkOption
+    types
+    ;
+in
+{
+  options.boot.ramoops = {
+    enable = mkEnableOption "dumping kernel panics to RAM";
+
+    memorySize = mkOption {
+      description = ''
+        Size of reserved memory area for ramoops.
+      '';
+      default = "4M";
+      example = "8M";
+      type = types.str;
+    };
+  };
+
+  config = mkIf cfg.enable {
+    boot.initrd.kernelModules = [ "ramoops" ];
+    boot.kernelParams = [
+      # reserve_mem will not always return the same memory area, depending on hardware and kernel
+      # We should also allow static allocation in the future
+      "reserve_mem=${cfg.memorySize}:4096:oops"
+      "ramoops.mem_name=oops"
+    ];
+
+    boot.kernel.sysctl = {
+      "kernel.panic" = -1;
+      "kernel.panic_on_oops" = 1;
+      "kernel.hardlockup_panic" = 1;
+      "kernel.softlockup_panic" = 1;
+    };
+  };
+}
diff --git a/nixos/tests/systemd-pstore.nix b/nixos/tests/systemd-pstore.nix
index 7eeb7209e4a4..0e912c6e3630 100644
--- a/nixos/tests/systemd-pstore.nix
+++ b/nixos/tests/systemd-pstore.nix
@@ -1,14 +1,26 @@
 {
   name = "systemd-pstore";
 
-  nodes.machine = { };
+  nodes.machine = {
+    boot.ramoops.enable = true;
+    boot.kernel.sysctl."kernel.sysrq" = 1;
+  };
 
   testScript = ''
+    machine.start(allow_reboot=True)
+
     with subtest("pstore API fs is mounted"):
       machine.succeed("stat /sys/fs/pstore")
 
     with subtest("systemd-pstore.service doesn't run because nothing crashed"):
       output = machine.execute("systemctl status systemd-pstore.service", check_return=False)[1]
       t.assertIn("condition unmet", output)
+
+    machine.wait_for_unit("multi-user.target")
+    machine.execute("echo c > /proc/sysrq-trigger", check_output=False, check_return=False)
+    machine.connected = False # We need to reconnect after the panic
+
+    machine.wait_for_unit("systemd-pstore.service")
+    machine.succeed("grep -r 'Kernel panic - not syncing: sysrq triggered crash' /var/lib/systemd/pstore")
   '';
 }
