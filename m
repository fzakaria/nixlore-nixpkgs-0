From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/crashdump: automatically dump dmesg on panics
Date: Tue, 07 Oct 2025 16:34:47 +0000
Message-ID: <449565.patch.8efacef640bd@nixpkgs.nixlore.dev>
In-Reply-To: <449565@nixpkgs.nixlore.dev>
References: <449565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449565/commits/8efacef640bd2d05e80bc16608b7ccd37992f97e
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 nixos/modules/misc/crashdump.nix | 158 +++++++++++++++++++++----------
 nixos/tests/all-tests.nix        |   1 +
 nixos/tests/crashdump.nix        |  28 ++++++
 3 files changed, 138 insertions(+), 49 deletions(-)
 create mode 100644 nixos/tests/crashdump.nix

diff --git a/nixos/modules/misc/crashdump.nix b/nixos/modules/misc/crashdump.nix
index 2582fde5246c..59577f767ea1 100644
--- a/nixos/modules/misc/crashdump.nix
+++ b/nixos/modules/misc/crashdump.nix
@@ -5,66 +5,126 @@
   ...
 }:
 let
-  crashdump = config.boot.crashDump;
-
-  kernelParams = lib.concatStringsSep " " crashdump.kernelParams;
-
+  cfg = config.boot.crashDump;
 in
-###### interface
 {
-  options = {
+  meta.maintainers = with lib.maintainers; [ Scrumplex ];
+
+  options.boot.crashDump = {
+    enable = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        If enabled, NixOS will set up a kernel that will
+        boot on crash, and leave the user in systemd rescue
+        to be able to save the crashed kernel dump at
+        /proc/vmcore.
+        It also activates the NMI watchdog.
+      '';
+    };
+
+    automatic = lib.mkEnableOption "automatic dumping of kernel logs after a panic";
+
+    reservedMemory = lib.mkOption {
+      default = "256M";
+      type = lib.types.str;
+      description = ''
+        The amount of memory reserved for the crashdump kernel.
+        If you choose a too high value, dmesg will mention
+        "crashkernel reservation failed".
+      '';
+    };
+
+    kernelParams = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [ ];
+      description = ''
+        Parameters that will be passed to the kernel kexec-ed on crash.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = cfg.automatic -> config.boot.initrd.systemd.enable;
+        message = "Automatic crash dumps are only supported on systemd-based initrd. Enable the option boot.initrd.systemd.enable";
+      }
+    ];
+
     boot = {
-      crashDump = {
-        enable = lib.mkOption {
-          type = lib.types.bool;
-          default = false;
-          description = ''
-            If enabled, NixOS will set up a kernel that will
-            boot on crash, and leave the user in systemd rescue
-            to be able to save the crashed kernel dump at
-            /proc/vmcore.
-            It also activates the NMI watchdog.
-          '';
-        };
-        reservedMemory = lib.mkOption {
-          default = "128M";
-          type = lib.types.str;
-          description = ''
-            The amount of memory reserved for the crashdump kernel.
-            If you choose a too high value, dmesg will mention
-            "crashkernel reservation failed".
-          '';
+      kernel.sysctl = {
+        "kernel.panic" = -1;
+        "kernel.panic_on_oops" = 1;
+        "kernel.hardlockup_panic" = 1;
+        "kernel.softlockup_panic" = 1;
+      };
+
+      initrd.systemd.services."dump-dmesg" = lib.mkIf cfg.automatic {
+        script = ''
+          if [ ! -f /proc/vmcore ]; then
+            echo "No /proc/vmcore. Bailing out" >&2
+            reboot -f
+            exit 0
+          fi
+
+          mkdir -p /sysroot/var/log/crashdump
+
+          timestamp=$(date "+%Y-%m-%d-%H-%M-%S")
+          boot_id=$(systemd-id128 boot-id)
+
+          ${lib.getExe pkgs.makedumpfile} --dump-dmesg /proc/vmcore "/sysroot/var/log/crashdump/dmesg-$timestamp-$boot_id.txt"
+          reboot -f
+        '';
+        unitConfig = {
+          RequiresMountsFor = "/sysroot";
         };
-        kernelParams = lib.mkOption {
-          type = lib.types.listOf lib.types.str;
-          default = [
-            "1"
-            "boot.shell_on_fail"
-          ];
-          description = ''
-            Parameters that will be passed to the kernel kexec-ed on crash.
-          '';
+        serviceConfig = {
+          Type = "oneshot";
+          RemainAfterExit = true;
         };
       };
-    };
-  };
 
-  ###### implementation
+      initrd.systemd.storePaths = lib.mkIf cfg.automatic [
+        (lib.getExe pkgs.makedumpfile)
+      ];
 
-  config = lib.mkIf crashdump.enable {
-    boot = {
-      postBootCommands = ''
-        echo "loading crashdump kernel...";
-        ${pkgs.kexec-tools}/sbin/kexec -p /run/current-system/kernel \
-        --initrd=/run/current-system/initrd \
-        --reset-vga --console-vga \
-        --command-line="init=$(readlink -f /run/current-system/init) irqpoll maxcpus=1 reset_devices ${kernelParams}"
-      '';
       kernelParams = [
-        "crashkernel=${crashdump.reservedMemory}"
+        "crashkernel=${cfg.reservedMemory}"
         "nmi_watchdog=panic"
-        "softlockup_panic=1"
       ];
     };
+
+    systemd.services."load-crashkernel" = {
+      script =
+        let
+          kernelParams = [
+            "init=$(readlink -f /run/current-system/init)"
+            "irqpoll"
+            "maxcpus=1"
+            "reset_devices"
+          ]
+          ++ lib.optionals cfg.automatic [
+            "rd.systemd.unit=dump-dmesg.service"
+          ]
+          ++ cfg.kernelParams;
+        in
+        ''
+          ${lib.getExe pkgs.kexec-tools} -p /run/current-system/kernel \
+            --initrd=/run/current-system/initrd \
+            --reset-vga --console-vga \
+            --command-line="${lib.concatStringsSep " " kernelParams}" # TODO: deal with escaping strings
+        '';
+      before = [
+        "shutdown.target"
+      ];
+      conflicts = [ "shutdown.target" ];
+      requiredBy = [ "sysinit.target" ];
+      unitConfig.ConditionKernelCommandLine = [ "crashkernel" ];
+      serviceConfig = {
+        Type = "oneshot";
+        RemainAfterExit = true;
+      };
+    };
   };
 }
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 0ad508dd87ec..db1327cc265d 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -437,6 +437,7 @@ in
   };
   coturn = runTest ./coturn.nix;
   couchdb = runTest ./couchdb.nix;
+  crashdump = runTest ./crashdump.nix;
   cri-o = runTestOn [ "aarch64-linux" "x86_64-linux" ] ./cri-o.nix;
   croc = runTest ./croc.nix;
   cross-seed = runTest ./cross-seed.nix;
diff --git a/nixos/tests/crashdump.nix b/nixos/tests/crashdump.nix
new file mode 100644
index 000000000000..77c5c0119ec7
--- /dev/null
+++ b/nixos/tests/crashdump.nix
@@ -0,0 +1,28 @@
+{ pkgs, ... }:
+{
+  name = "crashdump";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ Scrumplex ];
+  };
+
+  nodes.machine =
+    { ... }:
+    {
+      boot.initrd.systemd.enable = true;
+      boot.kernel.sysctl."kernel.sysrq" = 1;
+      boot.crashDump = {
+        enable = true;
+        automatic = true;
+      };
+    };
+
+  testScript = ''
+    machine.start(allow_reboot=True)
+
+    machine.wait_for_unit("load-crashkernel.service")
+    machine.execute("echo c > /proc/sysrq-trigger", check_output=False, check_return=False)
+    machine.connected = False # We need to reconnect after the panic
+
+    machine.succeed("grep 'Kernel panic - not syncing: sysrq triggered crash' /var/log/crashdump/dmesg-*.txt")
+  '';
+}
