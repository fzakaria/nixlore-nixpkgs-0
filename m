From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/61] treewide: Remove nixos tests for scripted stage 1
Date: Mon, 12 Oct 2026 01:05:20 +0000
Message-ID: <573038.patch.7e8793b223e0@nixpkgs.nixlore.dev>
In-Reply-To: <573038@nixpkgs.nixlore.dev>
References: <573038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573038/commits/7e8793b223e0bf216f2a9564291b1003f94ab1bc
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release-combined.nix                    |  20 --
 nixos/tests/all-tests.nix                     |  58 +-----
 nixos/tests/boot-stage1.nix                   | 196 ------------------
 .../tests/common/auto-format-root-device.nix  |  34 ---
 nixos/tests/envfs.nix                         |   2 -
 nixos/tests/fsck.nix                          |  10 +-
 nixos/tests/hibernate.nix                     |   8 +-
 nixos/tests/initrd-luks-empty-passphrase.nix  |   8 +-
 .../tests/initrd-network-openvpn/default.nix  |  17 +-
 nixos/tests/initrd-network-ssh/default.nix    |  78 -------
 nixos/tests/initrd-network.nix                |  36 ----
 nixos/tests/installer.nix                     |  67 ++----
 nixos/tests/luks.nix                          | 105 ----------
 nixos/tests/predictable-interface-names.nix   |  39 ++--
 nixos/tests/systemd-initrd-swraid.nix         |   3 -
 nixos/tests/systemd-shutdown.nix              |   2 -
 nixos/tests/zfs.nix                           |  22 --
 pkgs/by-name/cl/clevis/package.nix            |   9 +-
 pkgs/by-name/en/envfs/package.nix             |   2 +-
 pkgs/by-name/st/stratisd/package.nix          |   2 +-
 pkgs/os-specific/linux/klibc/default.nix      |   5 -
 pkgs/os-specific/linux/systemd/default.nix    |   9 +-
 pkgs/tools/networking/openssh/common.nix      |   2 +-
 pkgs/tools/networking/openvpn/default.nix     |   2 +-
 24 files changed, 50 insertions(+), 686 deletions(-)
 delete mode 100644 nixos/tests/boot-stage1.nix
 delete mode 100644 nixos/tests/common/auto-format-root-device.nix
 delete mode 100644 nixos/tests/initrd-network-ssh/default.nix
 delete mode 100644 nixos/tests/initrd-network.nix
 delete mode 100644 nixos/tests/luks.nix

diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index c7051115a833..9b548b87fcdc 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -102,24 +102,6 @@ rec {
         (onFullSupported "nixos.tests.gnome")
         (onSystems [ "x86_64-linux" ] "nixos.tests.hibernate")
         (onFullSupported "nixos.tests.i3wm")
-        (onSystems [ "aarch64-linux" ] "nixos.tests.installer-systemd-stage-1.simpleUefiSystemdBoot")
-        (onSystems [ "x86_64-linux" ] "nixos.tests.installer-systemd-stage-1.btrfsSimple")
-        (onSystems [ "x86_64-linux" ] "nixos.tests.installer-systemd-stage-1.btrfsSubvolDefault")
-        (onSystems [ "x86_64-linux" ] "nixos.tests.installer-systemd-stage-1.btrfsSubvolEscape")
-        (onSystems [ "x86_64-linux" ] "nixos.tests.installer-systemd-stage-1.btrfsSubvols")
-        (onSystems [ "x86_64-linux" ] "nixos.tests.installer-systemd-stage-1.luksroot")
-        (onSystems [ "x86_64-linux" ] "nixos.tests.installer-systemd-stage-1.lvm")
-        (onSystems [ "x86_64-linux" ] "nixos.tests.installer-systemd-stage-1.separateBootZfs")
-        (onSystems [ "x86_64-linux" ] "nixos.tests.installer-systemd-stage-1.separateBootFat")
-        (onSystems [ "x86_64-linux" ] "nixos.tests.installer-systemd-stage-1.separateBoot")
-        (onSystems [ "x86_64-linux" ] "nixos.tests.installer-systemd-stage-1.simpleLabels")
-        (onSystems [ "x86_64-linux" ] "nixos.tests.installer-systemd-stage-1.simpleProvided")
-        (onSystems [ "x86_64-linux" ] "nixos.tests.installer-systemd-stage-1.simpleUefiSystemdBoot")
-        (onSystems [ "x86_64-linux" ] "nixos.tests.installer-systemd-stage-1.simple")
-        (onSystems [ "x86_64-linux" ] "nixos.tests.installer-systemd-stage-1.swraid")
-        (onSystems [ "x86_64-linux" ] "nixos.tests.installer-systemd-stage-1.zfsroot")
-        (onSystems [ "x86_64-linux" ] "nixos.tests.nixos-rebuild-specialisations")
-        # Scripted stage 1 installer tests, remove in 26.11
         (onSystems [ "aarch64-linux" ] "nixos.tests.installer.simpleUefiSystemdBoot")
         (onSystems [ "x86_64-linux" ] "nixos.tests.installer.btrfsSimple")
         (onSystems [ "x86_64-linux" ] "nixos.tests.installer.btrfsSubvolDefault")
@@ -184,8 +166,6 @@ rec {
         (onSystems [ "x86_64-linux" ] "nixos.tests.oci-containers.podman")
         (onFullSupported "nixos.tests.openssh")
         (onFullSupported "nixos.tests.systemd-initrd-networkd-ssh")
-        # Scripted stage 1 SSH test, remove in 26.11
-        (onFullSupported "nixos.tests.initrd-network-ssh")
         (onFullSupported "nixos.tests.pantheon")
         (onFullSupported "nixos.tests.php.fpm")
         (onFullSupported "nixos.tests.php.httpd")
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index b6796de82a56..b1e0791ca7bb 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -364,7 +364,6 @@ in
   bookorbit = runTest ./web-apps/bookorbit.nix;
   bookstack = runTest ./bookstack.nix;
   boot = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./boot.nix { };
-  boot-stage1 = runTest ./boot-stage1.nix;
   boot-stage2 = runTest ./boot-stage2.nix;
   bootspec = handleTestOn [ "x86_64-linux" ] ./bootspec.nix { };
   borgbackup = runTest ./borgbackup.nix;
@@ -604,14 +603,7 @@ in
   enlightenment = runTest ./enlightenment.nix;
   ente = runTest ./ente;
   env = runTest ./env.nix;
-  envfs = runTest {
-    imports = [ ./envfs.nix ];
-    _module.args.systemdStage1 = false;
-  };
-  envfs-systemd-stage-1 = runTest {
-    imports = [ ./envfs.nix ];
-    _module.args.systemdStage1 = true;
-  };
+  envfs = runTest ./envfs.nix;
   envoy = runTest {
     imports = [ ./envoy.nix ];
     _module.args.envoyPackage = pkgs.envoy;
@@ -721,14 +713,7 @@ in
   froide-govplan = runTest ./web-apps/froide-govplan.nix;
   frp = runTest ./frp.nix;
   frr = runTest ./frr.nix;
-  fsck = runTest {
-    imports = [ ./fsck.nix ];
-    _module.args.systemdStage1 = false;
-  };
-  fsck-systemd-stage-1 = runTest {
-    imports = [ ./fsck.nix ];
-    _module.args.systemdStage1 = true;
-  };
+  fsck = runTest ./fsck.nix;
   fscrypt = runTest ./fscrypt.nix;
   ft2-clone = runTest ./ft2-clone.nix;
   galene = discoverTests (import ./galene.nix { inherit runTest; });
@@ -860,12 +845,7 @@ in
   hedgedoc = runTest ./hedgedoc.nix;
   herbstluftwm = runTest ./herbstluftwm.nix;
   # This test happens to work on x86_64-linux but not on other platforms.
-  hibernate = handleTestOn [ "x86_64-linux" ] ./hibernate.nix {
-    systemdStage1 = false;
-  };
-  hibernate-systemd-stage-1 = handleTestOn [ "x86_64-linux" ] ./hibernate.nix {
-    systemdStage1 = true;
-  };
+  hibernate = handleTestOn [ "x86_64-linux" ] ./hibernate.nix { };
   hickory-dns = runTest ./hickory-dns.nix;
   hister = runTest ./hister.nix;
   hitch = runTest ./hitch;
@@ -911,22 +891,14 @@ in
   };
   influxdb = runTest ./influxdb.nix;
   influxdb2 = runTest ./influxdb2.nix;
-  initrd-luks-empty-passphrase = runTest {
-    imports = [ ./initrd-luks-empty-passphrase.nix ];
-    _module.args.systemdStage1 = false;
-  };
-  initrd-network-openvpn = handleTestOn [ "x86_64-linux" "i686-linux" ] ./initrd-network-openvpn {
-    systemdStage1 = false;
-  };
-  initrd-network-ssh = handleTest ./initrd-network-ssh { };
+  initrd-luks-empty-passphrase = runTest ./initrd-luks-empty-passphrase.nix;
+  initrd-network-openvpn = handleTestOn [ "x86_64-linux" "i686-linux" ] ./initrd-network-openvpn { };
   initrd-secrets = handleTest ./initrd-secrets.nix { };
   initrd-secrets-changing = handleTest ./initrd-secrets-changing.nix { };
-  initrdNetwork = runTest ./initrd-network.nix;
   input-remapper = runTest ./input-remapper.nix;
   inspircd = runTest ./inspircd.nix;
   installed-tests = recurseIntoAttrs (handleTest ./installed-tests { });
-  installer = handleTest ./installer.nix { systemdStage1 = false; };
-  installer-systemd-stage-1 = handleTest ./installer.nix { systemdStage1 = true; };
+  installer = handleTest ./installer.nix { };
   intune = runTest ./intune.nix;
   inventree = runTest ./inventree.nix;
   invidious = runTest ./invidious.nix;
@@ -1093,7 +1065,6 @@ in
   lomiri-system-settings = runTest ./lomiri-system-settings.nix;
   loops-server = runTest ./loops-server.nix;
   lorri = runTest ./lorri/default.nix;
-  luks = runTest ./luks.nix;
   luks-suspend = runTest ./luks-suspend.nix;
   lvm2 = import ./lvm2 { inherit pkgs runTest; };
   lxc = runTestOn [ "x86_64-linux" "aarch64-linux" ] ./lxc;
@@ -1848,10 +1819,6 @@ in
   systemd-initrd-bridge = runTest ./systemd-initrd-bridge.nix;
   systemd-initrd-btrfs-raid = runTest ./systemd-initrd-btrfs-raid.nix;
   systemd-initrd-credentials = runTest ./systemd-initrd-credentials.nix;
-  systemd-initrd-luks-empty-passphrase = runTest {
-    imports = [ ./initrd-luks-empty-passphrase.nix ];
-    _module.args.systemdStage1 = true;
-  };
   systemd-initrd-luks-fido2 = runTest ./systemd-initrd-luks-fido2.nix;
   systemd-initrd-luks-keyfile = runTest ./systemd-initrd-luks-keyfile.nix;
   systemd-initrd-luks-password = runTest ./systemd-initrd-luks-password.nix;
@@ -1859,16 +1826,8 @@ in
   systemd-initrd-luks-unl0kr = runTest ./systemd-initrd-luks-unl0kr.nix;
   systemd-initrd-modprobe = runTest ./systemd-initrd-modprobe.nix;
   systemd-initrd-networkd = import ./systemd-initrd-networkd.nix { inherit runTest; };
-  systemd-initrd-networkd-openvpn = handleTestOn [
-    "x86_64-linux"
-    "i686-linux"
-  ] ./initrd-network-openvpn { systemdStage1 = true; };
   systemd-initrd-networkd-ssh = runTest ./systemd-initrd-networkd-ssh.nix;
   systemd-initrd-non-nixos = runTest ./systemd-initrd-non-nixos.nix;
-  systemd-initrd-shutdown = runTest {
-    imports = [ ./systemd-shutdown.nix ];
-    _module.args.systemdStage1 = true;
-  };
   systemd-initrd-simple = runTest ./systemd-initrd-simple.nix;
   systemd-initrd-swraid = runTest ./systemd-initrd-swraid.nix;
   systemd-initrd-terminfo = runTest ./systemd-initrd-terminfo.nix;
@@ -1899,10 +1858,7 @@ in
   systemd-pstore = runTest ./systemd-pstore.nix;
   systemd-repart = handleTest ./systemd-repart.nix { };
   systemd-resolved = runTest ./systemd-resolved.nix;
-  systemd-shutdown = runTest {
-    imports = [ ./systemd-shutdown.nix ];
-    _module.args.systemdStage1 = false;
-  };
+  systemd-shutdown = runTest ./systemd-shutdown.nix;
   systemd-ssh-proxy = runTest ./systemd-ssh-proxy.nix;
   systemd-sysupdate = runTest ./systemd-sysupdate.nix;
   systemd-sysusers-immutable = runTest ./systemd-sysusers-immutable.nix;
diff --git a/nixos/tests/boot-stage1.nix b/nixos/tests/boot-stage1.nix
deleted file mode 100644
index 2fda8355086a..000000000000
--- a/nixos/tests/boot-stage1.nix
+++ /dev/null
@@ -1,196 +0,0 @@
-# Remove in 26.11. This test guards against problems with
-# stage-1-init.sh, which will be removed with scripted stage 1.
-
-{ pkgs, ... }:
-{
-  name = "boot-stage1";
-
-  nodes.machine =
-    {
-      config,
-      pkgs,
-      lib,
-      ...
-    }:
-    {
-      boot.initrd.systemd.enable = false;
-
-      boot.extraModulePackages =
-        let
-          compileKernelModule =
-            name: source:
-            pkgs.runCommandCC name
-              rec {
-                inherit source;
-                kdev = config.boot.kernelPackages.kernel.dev;
-                kver = config.boot.kernelPackages.kernel.modDirVersion;
-                ksrc = "${kdev}/lib/modules/${kver}/build";
-                hardeningDisable = [ "pic" ];
-                nativeBuildInputs = kdev.moduleBuildDependencies;
-              }
-              ''
-                echo "obj-m += $name.o" > Makefile
-                echo "$source" > "$name.c"
-                make -C "$ksrc" M=$(pwd) modules
-                install -vD "$name.ko" "$out/lib/modules/$kver/$name.ko"
-              '';
-
-          # This spawns a kthread which just waits until it gets a signal and
-          # terminates if that is the case. We want to make sure that nothing during
-          # the boot process kills any kthread by accident, like what happened in
-          # issue #15226.
-          kcanary = compileKernelModule "kcanary" ''
-            #include <linux/version.h>
-            #include <linux/init.h>
-            #include <linux/module.h>
-            #include <linux/kernel.h>
-            #include <linux/kthread.h>
-            #include <linux/sched.h>
-            #include <linux/signal.h>
-            #if LINUX_VERSION_CODE >= KERNEL_VERSION(4, 10, 0)
-            #include <linux/sched/signal.h>
-            #endif
-
-            MODULE_LICENSE("GPL");
-
-            struct task_struct *canaryTask;
-
-            static int kcanary(void *nothing)
-            {
-              allow_signal(SIGINT);
-              allow_signal(SIGTERM);
-              allow_signal(SIGKILL);
-              while (!kthread_should_stop()) {
-                set_current_state(TASK_INTERRUPTIBLE);
-                schedule_timeout_interruptible(msecs_to_jiffies(100));
-                if (signal_pending(current)) break;
-              }
-              return 0;
-            }
-
-            static int kcanaryInit(void)
-            {
-              kthread_run(&kcanary, NULL, "kcanary");
-              return 0;
-            }
-
-            static void kcanaryExit(void)
-            {
-              kthread_stop(canaryTask);
-            }
-
-            module_init(kcanaryInit);
-            module_exit(kcanaryExit);
-          '';
-
-        in
-        lib.singleton kcanary;
-
-      boot.initrd.kernelModules = [ "kcanary" ];
-
-      boot.initrd.extraUtilsCommands =
-        let
-          compile =
-            name: source:
-            pkgs.runCommandCC name { inherit source; } ''
-              mkdir -p "$out/bin"
-              echo "$source" | gcc -Wall -o "$out/bin/$name" -xc -
-            '';
-
-          daemonize =
-            name: source:
-            compile name ''
-              #include <stdio.h>
-              #include <unistd.h>
-
-              void runSource(void) {
-              ${source}
-              }
-
-              int main(void) {
-                if (fork() > 0) return 0;
-                setsid();
-                runSource();
-                return 1;
-              }
-            '';
-
-          mkCmdlineCanary =
-            {
-              name,
-              cmdline ? "",
-              source ? "",
-            }:
-            (daemonize name ''
-              char *argv[] = {"${cmdline}", NULL};
-              execvp("${name}-child", argv);
-            '')
-            // {
-              child = compile "${name}-child" ''
-                #include <stdio.h>
-                #include <unistd.h>
-
-                int main(void) {
-                  ${source}
-                  while (1) sleep(1);
-                  return 1;
-                }
-              '';
-            };
-
-          copyCanaries = lib.concatMapStrings (canary: ''
-            ${lib.optionalString (canary ? child) ''
-              copy_bin_and_libs "${canary.child}/bin/${canary.child.name}"
-            ''}
-            copy_bin_and_libs "${canary}/bin/${canary.name}"
-          '');
-
-        in
-        copyCanaries [
-          # Simple canary process which just sleeps forever and should be killed by
-          # stage 2.
-          (daemonize "canary1" "while (1) sleep(1);")
-
-          # We want this canary process to try mimicking a kthread using a cmdline
-          # with a zero length so we can make sure that the process is properly
-          # killed in stage 1.
-          (mkCmdlineCanary {
-            name = "canary2";
-            source = ''
-              FILE *f;
-              f = fopen("/run/canary2.pid", "w");
-              fprintf(f, "%d\n", getpid());
-              fclose(f);
-            '';
-          })
-
-          # This canary process mimics a storage daemon, which we do NOT want to be
-          # killed before going into stage 2. For more on root storage daemons, see:
-          # https://www.freedesktop.org/wiki/Software/systemd/RootStorageDaemons/
-          (mkCmdlineCanary {
-            name = "canary3";
-            cmdline = "@canary3";
-          })
-        ];
-
-      boot.initrd.postMountCommands = ''
-        canary1
-        canary2
-        canary3
-        # Make sure the pidfile of canary 2 is created so that we still can get
-        # its former pid after the killing spree starts next within stage 1.
-        while [ ! -s /run/canary2.pid ]; do sleep 0.1; done
-      '';
-    };
-
-  testScript = ''
-    machine.wait_for_unit("multi-user.target")
-    machine.succeed("test -s /run/canary2.pid")
-    machine.fail("pgrep -a canary1")
-    machine.fail("kill -0 $(< /run/canary2.pid)")
-    machine.succeed('pgrep -a -f "^@canary3$"')
-    machine.succeed('pgrep -a -f "^\\[kcanary\\]$"')
-  '';
-
-  meta.maintainers = with pkgs.lib.maintainers; [ aszlig ];
-}
diff --git a/nixos/tests/common/auto-format-root-device.nix b/nixos/tests/common/auto-format-root-device.nix
deleted file mode 100644
index 1fe0f680f5be..000000000000
--- a/nixos/tests/common/auto-format-root-device.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-# This is a test utility that automatically formats
-# `config.virtualisation.rootDevice` in the initrd.
-# Note that when you are using
-# `boot.initrd.systemd.enable = true`, you can use
-# `virtualisation.fileSystems."/".autoFormat = true;`
-# instead.
-
-{
-  lib,
-  config,
-  pkgs,
-  ...
-}:
-
-let
-  rootDevice = config.virtualisation.rootDevice;
-in
-{
-
-  boot.initrd.extraUtilsCommands = lib.mkIf (!config.boot.initrd.systemd.enable) ''
-    # We need mke2fs in the initrd.
-    copy_bin_and_libs ${pkgs.e2fsprogs}/bin/mke2fs
-  '';
-
-  boot.initrd.postDeviceCommands = lib.mkIf (!config.boot.initrd.systemd.enable) ''
-    # If the disk image appears to be empty, run mke2fs to
-    # initialise.
-    FSTYPE=$(blkid -o value -s TYPE ${rootDevice} || true)
-    PARTTYPE=$(blkid -o value -s PTTYPE ${rootDevice} || true)
-    if test -z "$FSTYPE" -a -z "$PARTTYPE"; then
-        mke2fs -t ext4 ${rootDevice}
-    fi
-  '';
-}
diff --git a/nixos/tests/envfs.nix b/nixos/tests/envfs.nix
index a209b2c8db2c..4d334770ae49 100644
--- a/nixos/tests/envfs.nix
+++ b/nixos/tests/envfs.nix
@@ -1,6 +1,5 @@
 {
   pkgs,
-  systemdStage1,
   ...
 }:
 
@@ -20,7 +19,6 @@ in
 
   nodes.machine = {
     services.envfs.enable = true;
-    boot.initrd.systemd.enable = systemdStage1;
   };
 
   testScript = ''
diff --git a/nixos/tests/fsck.nix b/nixos/tests/fsck.nix
index 35d63b7985a9..8f3bc293f6e9 100644
--- a/nixos/tests/fsck.nix
+++ b/nixos/tests/fsck.nix
@@ -1,7 +1,7 @@
-{ lib, systemdStage1, ... }:
+{ ... }:
 
 {
-  name = "fsck" + lib.optionalString systemdStage1 "-systemd-stage-1";
+  name = "fsck";
 
   nodes.machine = {
     virtualisation.emptyDiskImages = [ 1 ];
@@ -13,8 +13,6 @@
         autoFormat = true;
       };
     };
-
-    boot.initrd.systemd.enable = systemdStage1;
   };
 
   testScript =
@@ -26,9 +24,7 @@
       machine.wait_for_unit("default.target")
 
       with subtest("root fs is fsckd"):
-          machine.succeed("journalctl -b | grep '${
-            if systemdStage1 then "fsck.*${baseNameOf rootDevice}.*clean" else "fsck.ext4.*${rootDevice}"
-          }'")
+          machine.succeed("journalctl -b | grep 'fsck.*${baseNameOf rootDevice}.*clean'")
 
       with subtest("mnt fs is fsckd"):
           machine.succeed("journalctl -b | grep 'fsck.*vdb.*clean'")
diff --git a/nixos/tests/hibernate.nix b/nixos/tests/hibernate.nix
index 7004516d03a8..174c3bc4568d 100644
--- a/nixos/tests/hibernate.nix
+++ b/nixos/tests/hibernate.nix
@@ -4,13 +4,12 @@
   system ? builtins.currentSystem,
   config ? { },
   pkgs ? import ../.. { inherit system config; },
-  systemdStage1,
 }:
 
 with import ../lib/testing-python.nix { inherit system pkgs; };
 
 makeTest {
-  name = "hibernate" + pkgs.lib.optionalString systemdStage1 "-systemd-stage-1";
+  name = "hibernate";
 
   nodes = {
     machine =
@@ -21,10 +20,6 @@ makeTest {
         ...
       }:
       {
-        imports = [
-          ./common/auto-format-root-device.nix
-        ];
-
         powerManagement.powerDownCommands = "systemctl --no-block stop backdoor.service";
         powerManagement.resumeCommands = "systemctl --no-block restart backdoor.service";
 
@@ -39,7 +34,6 @@ makeTest {
             options = [ "x-systemd.makefs" ];
           }
         ];
-        boot.initrd.systemd.enable = systemdStage1;
         virtualisation.useEFIBoot = true;
       };
   };
diff --git a/nixos/tests/initrd-luks-empty-passphrase.nix b/nixos/tests/initrd-luks-empty-passphrase.nix
index 2153e2dfab55..3f4e76be595d 100644
--- a/nixos/tests/initrd-luks-empty-passphrase.nix
+++ b/nixos/tests/initrd-luks-empty-passphrase.nix
@@ -1,5 +1,4 @@
 {
-  systemdStage1,
   lib,
   pkgs,
   ...
@@ -29,10 +28,7 @@ in
       };
 
       boot.loader.systemd-boot.enable = true;
-      boot.initrd.systemd = {
-        enable = systemdStage1;
-        emergencyAccess = lib.mkIf systemdStage1 true;
-      };
+      boot.initrd.systemd.emergencyAccess = true;
       environment.systemPackages = with pkgs; [ cryptsetup ];
 
       specialisation.boot-luks-wrong-keyfile.configuration = {
@@ -41,7 +37,6 @@ in
             device = "/dev/vdb";
             keyFile = "/etc/cryptroot.key";
             tryEmptyPassphrase = true;
-            fallbackToPassword = !systemdStage1;
           };
         };
         virtualisation.rootDevice = "/dev/mapper/cryptroot";
@@ -54,7 +49,6 @@ in
             device = "/dev/vdb";
             keyFile = "/etc/cryptroot.key";
             tryEmptyPassphrase = true;
-            fallbackToPassword = !systemdStage1;
           };
         };
         virtualisation.rootDevice = "/dev/mapper/cryptroot";
diff --git a/nixos/tests/initrd-network-openvpn/default.nix b/nixos/tests/initrd-network-openvpn/default.nix
index 0e4edcb4f70c..61e1b2dae830 100644
--- a/nixos/tests/initrd-network-openvpn/default.nix
+++ b/nixos/tests/initrd-network-openvpn/default.nix
@@ -2,7 +2,6 @@
   system ? builtins.currentSystem,
   config ? { },
   pkgs ? import ../.. { inherit system config; },
-  systemdStage1,
 }:
 
 import ../make-test-python.nix (
@@ -30,7 +29,6 @@ import ../make-test-python.nix (
         minimalboot =
           { ... }:
           {
-            boot.initrd.systemd.enable = systemdStage1;
             boot.initrd.network = {
               enable = true;
               openvpn = {
@@ -48,31 +46,22 @@ import ../make-test-python.nix (
             virtualisation.vlans = [ 1 ];
 
             boot.initrd = {
-              systemd.enable = systemdStage1;
               systemd.extraBin.nc = "${pkgs.busybox}/bin/nc";
               systemd.services.nc = {
                 requiredBy = [ "initrd.target" ];
                 after = [ "network.target" ];
                 serviceConfig = {
                   ExecStart = "/bin/nc -p 1234 -lke /bin/echo TESTVALUE";
+                  # This is a oneshot to keep the VM in the state
+                  # where only the initramfs is loaded. TODO: Use
+                  # initrdBackdoor for that.
                   Type = "oneshot";
                 };
               };
 
-              # This command does not fork to keep the VM in the state where
-              # only the initramfs is loaded
-              preLVMCommands = lib.mkIf (!systemdStage1) ''
-                /bin/nc -p 1234 -lke /bin/echo TESTVALUE
-              '';
-
               network = {
                 enable = true;
 
-                # Work around udhcpc only getting a lease on eth0
-                postCommands = lib.mkIf (!systemdStage1) ''
-                  /bin/ip addr add 192.168.1.2/24 dev eth1
-                '';
-
                 # Example configuration for OpenVPN
                 # This is the main reason for this test
                 openvpn = {
diff --git a/nixos/tests/initrd-network-ssh/default.nix b/nixos/tests/initrd-network-ssh/default.nix
deleted file mode 100644
index 60b888b69a86..000000000000
--- a/nixos/tests/initrd-network-ssh/default.nix
+++ /dev/null
@@ -1,78 +0,0 @@
-# This tests SSH in scripted stage 1. Remove in 26.11.
-
-import ../make-test-python.nix (
-  { lib, pkgs, ... }:
-
-  {
-    name = "initrd-network-ssh";
-    meta.maintainers = with lib.maintainers; [
-      emily
-    ];
-
-    nodes = {
-      server =
-        { config, ... }:
-        {
-          boot.kernelParams = [
-            "ip=${config.networking.primaryIPAddress}:::255.255.255.0::eth1:none"
-          ];
-          boot.initrd.systemd.enable = false;
-          boot.initrd.network = {
-            enable = true;
-            ssh = {
-              enable = true;
-              authorizedKeys = [ (lib.readFile ./id_ed25519.pub) ];
-              port = 22;
-              hostKeys = [ ./ssh_host_ed25519_key ];
-            };
-          };
-          boot.initrd.preLVMCommands = ''
-            while true; do
-              if [ -f fnord ]; then
-                poweroff
-              fi
-              sleep 1
-            done
-          '';
-        };
-
-      client =
-        { config, ... }:
-        {
-          environment.etc = {
-            knownHosts = {
-              text = lib.concatStrings [
-                "server,"
-                "${toString (lib.head (lib.splitString " " (toString (lib.elemAt (lib.splitString "\n" config.networking.extraHosts) 2))))} "
-                "${lib.readFile ./ssh_host_ed25519_key.pub}"
-              ];
-            };
-            sshKey = {
-              source = ./id_ed25519;
-              mode = "0600";
-            };
-          };
-        };
-    };
-
-    testScript = ''
-      start_all()
-      client.wait_for_unit("network.target")
-
-
-      def ssh_is_up(_) -> bool:
-          status, _ = client.execute("nc -z server 22")
-          return status == 0
-
-
-      with client.nested("waiting for SSH server to come up"):
-          retry(ssh_is_up)
-
-
-      client.succeed(
-          "ssh -i /etc/sshKey -o UserKnownHostsFile=/etc/knownHosts server 'touch /fnord'"
-      )
-      client.shutdown()
-    '';
-  }
-)
diff --git a/nixos/tests/initrd-network.nix b/nixos/tests/initrd-network.nix
deleted file mode 100644
index b43e62db0a52..000000000000
--- a/nixos/tests/initrd-network.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-# Tests networking in scripted stage 1. Remove in 26.11.
-
-{ pkgs, lib, ... }:
-{
-  name = "initrd-network";
-
-  meta.maintainers = [ ];
-
-  nodes.machine =
-    { ... }:
-    {
-      imports = [ ../modules/profiles/minimal.nix ];
-      boot.initrd.systemd.enable = false;
-      boot.initrd.network.enable = true;
-      boot.initrd.network.postCommands = ''
-        ip addr show
-        ip route show
-        ip addr | grep 10.0.2.15 || exit 1
-        ping -c1 10.0.2.2 || exit 1
-      '';
-      # Check if cleanup was done correctly
-      boot.initrd.postMountCommands = lib.mkAfter ''
-        ip addr show
-        ip route show
-        ip addr | grep 10.0.2.15 && exit 1
-        ping -c1 10.0.2.2 && exit 1
-      '';
-    };
-
-  testScript = ''
-    start_all()
-    machine.wait_for_unit("multi-user.target")
-    machine.succeed("ip addr show >&2")
-    machine.succeed("ip route show >&2")
-  '';
-}
diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index c3319c00dcc1..10295737dd15 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -2,7 +2,6 @@
   system ? builtins.currentSystem,
   config ? { },
   pkgs ? import ../.. { inherit system config; },
-  systemdStage1,
 }:
 
 with import ../lib/testing-python.nix { inherit system pkgs; };
@@ -43,8 +42,6 @@ let
         # To ensure that we can rebuild the grub configuration on the nixos-rebuild
         system.extraDependencies = with pkgs; [ stdenvNoCC hello ];
 
-        boot.initrd.systemd.enable = ${boolToString systemdStage1};
-
         ${optionalString (bootLoader == "grub") ''
           boot.loader.grub.extraConfig = "serial; terminal_output serial";
           ${
@@ -713,14 +710,9 @@ let
                 ../modules/profiles/installation-device.nix
                 ../modules/profiles/base.nix
                 extraInstallerConfig
-                ./common/auto-format-root-device.nix
               ];
 
-              # In systemdStage1, also automatically format the device backing the
-              # root filesystem.
-              virtualisation.fileSystems."/".autoFormat = systemdStage1;
-
-              boot.initrd.systemd.enable = systemdStage1;
+              virtualisation.fileSystems."/".autoFormat = true;
 
               # Use a small /dev/vdb as the root disk for the
               # installer. This ensures the target disk (/dev/vda) is
@@ -780,6 +772,8 @@ let
                   # add curl so that rather than seeing the test attempt to download
                   # curl's tarball, we see what it's trying to download
                   curl
+
+                  config.system.nixos-init.package
                 ]
                 ++ optionals (bootLoader == "grub") (
                   let
@@ -797,9 +791,7 @@ let
                 ++ optionals (bootLoader == "systemd-boot") [
                   pkgs.zstd.bin
                   pkgs.mypy
-                ]
-                ++ optionals clevisTest [ pkgs.klibc ]
-                ++ optional systemdStage1 config.system.nixos-init.package;
+                ];
 
               nix.settings = {
                 substituters = mkForce [ ];
@@ -875,23 +867,10 @@ let
             "mount LABEL=boot /mnt/boot",
         )
       '';
-      # The serial console is much more reliable than OCR, but
-      # scripted stage 1 doesn't forward logs / password prompts to
-      # it. (TODO: The test framework should use 'console=ttyS0'
-      # anyway, but currently it uses 'console=tty0' for the sake of
-      # the interactive driver)
-      enableOCR = !systemdStage1;
-      postBootCommands =
-        if systemdStage1 then
-          ''
-            target.wait_for_console_text("passphrase for")
-            target.send_console("supersecret\n")
-          ''
-        else
-          ''
-            target.wait_for_text("[Pp]assphrase for")
-            target.send_chars("supersecret\n")
-          '';
+      postBootCommands = ''
+        target.wait_for_console_text("passphrase for")
+        target.send_console("supersecret\n")
+      '';
     };
 
   # The (almost) simplest partitioning scheme: a swap partition and
@@ -1057,16 +1036,7 @@ let
         boot.initrd.clevis.devices."crypt-root".secretFile = "/etc/nixos/clevis-secret.jwe";
       '';
       postBootCommands = optionalString fallback ''
-        ${
-          if systemdStage1 then
-            ''
-              target.wait_for_text("Please enter")
-            ''
-          else
-            ''
-              target.wait_for_text("Passphrase for")
-            ''
-        }
+        target.wait_for_text("Please enter")
         target.send_chars("password\n")
       '';
     };
@@ -1168,16 +1138,7 @@ let
             networking.hostId = "00000000";
           '';
         postBootCommands = optionalString fallback ''
-          ${
-            if systemdStage1 then
-              ''
-                target.wait_for_text("Enter key for rpool${optionalString (!parentDataset) "/root"}")
-              ''
-            else
-              ''
-                target.wait_for_text("Key load error")
-              ''
-          }
+          target.wait_for_text("Enter key for rpool${optionalString (!parentDataset) "/root"}")
           target.send_chars("password\n")
         '';
       };
@@ -1414,7 +1375,7 @@ in
           "mount LABEL=boot /mnt/boot",
       )
     '';
-    extraConfig = optionalString systemdStage1 ''
+    extraConfig = ''
       boot.initrd.services.lvm.enable = true;
     '';
   };
@@ -1463,7 +1424,7 @@ in
         encrypted.enable = true;
         encrypted.blkDev = "/dev/vda3";
         encrypted.label = "crypt";
-        encrypted.keyFile = "/${if systemdStage1 then "sysroot" else "mnt-root"}/keyfile";
+        encrypted.keyFile = "/sysroot/keyfile";
       };
     '';
   };
@@ -1839,8 +1800,6 @@ in
       )
     '';
   };
-}
-// {
   clevisBcachefs = mkClevisBcachefsTest { };
   clevisBcachefsFallback = mkClevisBcachefsTest { fallback = true; };
   clevisLuks = mkClevisLuksTest { };
@@ -1852,8 +1811,6 @@ in
     parentDataset = true;
     fallback = true;
   };
-}
-// optionalAttrs systemdStage1 {
   clevisLuksAskpass = mkClevisLuksAskpassTest { };
   clevisLuksAskpassFallback = mkClevisLuksAskpassTest { fallback = true; };
 
diff --git a/nixos/tests/luks.nix b/nixos/tests/luks.nix
deleted file mode 100644
index 08f465c006d1..000000000000
--- a/nixos/tests/luks.nix
+++ /dev/null
@@ -1,105 +0,0 @@
-# Tests LUKS specifically with scripted stage 1. Remove in 26.11.
-
-{ lib, ... }:
-{
-  name = "luks";
-
-  nodes.machine =
-    { pkgs, ... }:
-    {
-
-      boot.initrd.systemd.enable = false;
-
-      # Use systemd-boot
-      virtualisation = {
-        emptyDiskImages = [
-          512
-          512
-        ];
-        useBootLoader = true;
-        useEFIBoot = true;
-        # To boot off the encrypted disk, we need to have a init script which comes from the Nix store
-        mountHostNixStore = true;
-      };
-      boot.loader.systemd-boot.enable = true;
-
-      boot.kernelParams = lib.mkOverride 5 [ "console=tty1" ];
-
-      environment.systemPackages = with pkgs; [ cryptsetup ];
-
-      specialisation = rec {
-        boot-luks.configuration = {
-          boot.initrd.luks.devices = lib.mkVMOverride {
-            # We have two disks and only type one password - key reuse is in place
-            cryptroot.device = "/dev/vdb";
-            cryptroot2.device = "/dev/vdc";
-          };
-          virtualisation.rootDevice = "/dev/mapper/cryptroot";
-        };
-        boot-luks-custom-keymap.configuration = lib.mkMerge [
-          boot-luks.configuration
-          {
-            console.keyMap = "neo";
-          }
-        ];
-      };
-    };
-
-  enableOCR = true;
-
-  testScript =
-    { nodes, ... }:
-    let
-      toplevel = nodes.machine.system.build.toplevel;
-      boot-luks = nodes.machine.specialisation.boot-luks.configuration.system.build.toplevel;
-      boot-luks-custom-keymap =
-        nodes.machine.specialisation.boot-luks-custom-keymap.configuration.system.build.toplevel;
-    in
-    # python
-    ''
-      # Create encrypted volume
-      machine.wait_for_unit("multi-user.target")
-      machine.succeed("echo -n supersecret | cryptsetup luksFormat -q --iter-time=1 /dev/vdb -")
-      machine.succeed("echo -n supersecret | cryptsetup luksOpen -q /dev/vdb cryptroot")
-      machine.succeed("mkfs.ext4 /dev/mapper/cryptroot")
-
-      machine.succeed("echo -n supersecret | cryptsetup luksFormat -q --iter-time=1 /dev/vdc -")
-      machine.succeed("echo -n supersecret | cryptsetup luksOpen -q /dev/vdc cryptroot2")
-      machine.succeed("mkfs.ext4 /dev/mapper/cryptroot2")
-
-      # Boot from the encrypted disk
-      machine.succeed("${boot-luks}/bin/switch-to-configuration boot")
-      machine.succeed("sync")
-      machine.crash()
-
-      # Boot and decrypt the disk
-      machine.start()
-      machine.wait_for_text("Passphrase for")
-      machine.send_chars("supersecret\n")
-      machine.wait_for_unit("multi-user.target")
-
-      assert "/dev/mapper/cryptroot on / type ext4" in machine.succeed("mount")
-
-      # The new root is empty, so it has no /nix/var/nix/profiles. Without a
-      # system profile, systemd-boot-builder finds zero generations and
-      # bails. So we manually create the one profile link that we need.
-      machine.succeed(
-          "mkdir -p /nix/var/nix/profiles",
-          "ln -sfn ${toplevel} /nix/var/nix/profiles/system-1-link",
-          "ln -sfn system-1-link /nix/var/nix/profiles/system",
-      )
-
-      # Boot from the encrypted disk with custom keymap
-      machine.succeed("${boot-luks-custom-keymap}/bin/switch-to-configuration boot")
-      machine.succeed("sync")
-      machine.crash()
-
-      # Boot and decrypt the disk
-      machine.start()
-      machine.wait_for_text("Passphrase for")
-      machine.send_chars("havfkhfrkfl\n")
-      machine.wait_for_unit("multi-user.target")
-
-      assert "/dev/mapper/cryptroot on / type ext4" in machine.succeed("mount")
-    '';
-}
diff --git a/nixos/tests/predictable-interface-names.nix b/nixos/tests/predictable-interface-names.nix
index f1f0f80fea0e..2aaa9915b49e 100644
--- a/nixos/tests/predictable-interface-names.nix
+++ b/nixos/tests/predictable-interface-names.nix
@@ -15,10 +15,6 @@ let
       true
       false
     ];
-    systemdStage1 = [
-      true
-      false
-    ];
   };
 in
 pkgs.lib.listToAttrs (
@@ -26,20 +22,17 @@ pkgs.lib.listToAttrs (
     {
       predictable,
       withNetworkd,
-      systemdStage1,
     }:
     {
       name =
         pkgs.lib.optionalString (!predictable) "un"
         + "predictable"
-        + pkgs.lib.optionalString withNetworkd "Networkd"
-        + pkgs.lib.optionalString systemdStage1 "SystemdStage1";
+        + pkgs.lib.optionalString withNetworkd "Networkd";
       value = makeTest {
         name =
           pkgs.lib.optionalString (!predictable) "un"
           + "predictableInterfaceNames"
-          + pkgs.lib.optionalString withNetworkd "-with-networkd"
-          + pkgs.lib.optionalString systemdStage1 "-systemd-stage-1";
+          + pkgs.lib.optionalString withNetworkd "-with-networkd";
         meta = { };
 
         nodes.machine =
@@ -66,23 +59,17 @@ pkgs.lib.listToAttrs (
             networking.dhcpcd.enable = !withNetworkd;
             networking.useDHCP = !withNetworkd;
 
-            # Check if predictable interface names are working in stage-1
-            boot.initrd.postDeviceCommands = lib.mkIf (!systemdStage1) script;
-
-            boot.initrd.systemd = lib.mkMerge [
-              { enable = systemdStage1; }
-              (lib.mkIf systemdStage1 {
-                initrdBin = [ pkgs.iproute2 ];
-                services.systemd-udev-settle.wantedBy = [ "initrd.target" ];
-                services.check-interfaces = {
-                  requiredBy = [ "initrd.target" ];
-                  after = [ "systemd-udev-settle.service" ];
-                  serviceConfig.Type = "oneshot";
-                  path = [ pkgs.iproute2 ];
-                  inherit script;
-                };
-              })
-            ];
+            boot.initrd.systemd = {
+              initrdBin = [ pkgs.iproute2 ];
+              services.systemd-udev-settle.wantedBy = [ "initrd.target" ];
+              services.check-interfaces = {
+                requiredBy = [ "initrd.target" ];
+                after = [ "systemd-udev-settle.service" ];
+                serviceConfig.Type = "oneshot";
+                path = [ pkgs.iproute2 ];
+                inherit script;
+              };
+            };
           };
 
         testScript = ''
diff --git a/nixos/tests/systemd-initrd-swraid.nix b/nixos/tests/systemd-initrd-swraid.nix
index 1778927a9cad..ff411315c3fa 100644
--- a/nixos/tests/systemd-initrd-swraid.nix
+++ b/nixos/tests/systemd-initrd-swraid.nix
@@ -33,9 +33,6 @@
       };
 
       specialisation.boot-swraid.configuration.virtualisation.rootDevice = "/dev/disk/by-label/testraid";
-      # This protects against a regression. We do not have to switch to it.
-      # It's sufficient to trigger its evaluation.
-      specialisation.build-old-initrd.configuration.boot.initrd.systemd.enable = lib.mkForce false;
     };
 
   testScript =
diff --git a/nixos/tests/systemd-shutdown.nix b/nixos/tests/systemd-shutdown.nix
index 76870b2e8562..ba19be86c92f 100644
--- a/nixos/tests/systemd-shutdown.nix
+++ b/nixos/tests/systemd-shutdown.nix
@@ -1,5 +1,4 @@
 {
-  systemdStage1,
   lib,
   pkgs,
   ...
@@ -23,7 +22,6 @@ in
           echo "${msg}" > /dev/kmsg
         fi
       '';
-    boot.initrd.systemd.enable = systemdStage1;
   };
 
   testScript = ''
diff --git a/nixos/tests/zfs.nix b/nixos/tests/zfs.nix
index 6c7672ae5dba..9b4f4b8cbdc6 100644
--- a/nixos/tests/zfs.nix
+++ b/nixos/tests/zfs.nix
@@ -10,7 +10,6 @@ let
   makeZfsTest =
     {
       kernelPackages,
-      enableSystemdStage1 ? false,
       zfsPackage,
       extraTest ? "",
     }:
@@ -43,7 +42,6 @@ let
           boot.kernelPackages = kernelPackages;
           boot.zfs.package = zfsPackage;
           boot.supportedFilesystems = [ "zfs" ];
-          boot.initrd.systemd.enable = enableSystemdStage1;
 
           environment.systemPackages = [ pkgs.parted ];
 
@@ -225,34 +223,14 @@ in
     kernelPackages = pkgs.linuxPackages;
   };
 
-  unstableWithSystemdStage1 = makeZfsTest {
-    zfsPackage = pkgs.zfs_unstable;
-    kernelPackages = pkgs.linuxPackages;
-    enableSystemdStage1 = true;
-  };
-
   installerBoot =
     (import ./installer.nix {
       inherit system;
-      systemdStage1 = false;
     }).separateBootZfs;
 
   installer =
     (import ./installer.nix {
       inherit system;
-      systemdStage1 = false;
-    }).zfsroot;
-
-  installerBootWithSystemdStage1 =
-    (import ./installer.nix {
-      inherit system;
-      systemdStage1 = true;
-    }).separateBootZfs;
-
-  installerWithSystemdStage1 =
-    (import ./installer.nix {
-      inherit system;
-      systemdStage1 = true;
     }).zfsroot;
 
   expand-partitions = runTest {
diff --git a/pkgs/by-name/cl/clevis/package.nix b/pkgs/by-name/cl/clevis/package.nix
index a89337e03f5b..e28fc0a20e78 100644
--- a/pkgs/by-name/cl/clevis/package.nix
+++ b/pkgs/by-name/cl/clevis/package.nix
@@ -131,14 +131,9 @@ stdenv.mkDerivation (finalAttrs: {
       clevisLuksFallback
       clevisZfs
       clevisZfsFallback
+      clevisLuksAskpass
+      clevisLuksAskpassFallback
       ;
-    clevisLuksSystemdStage1 = nixosTests.installer-systemd-stage-1.clevisLuks;
-    clevisLuksFallbackSystemdStage1 = nixosTests.installer-systemd-stage-1.clevisLuksFallback;
-    clevisLuksAskpassSystemdStage1 = nixosTests.installer-systemd-stage-1.clevisLuksAskpass;
-    clevisLuksAskpassFallbackSystemdStage1 =
-      nixosTests.installer-systemd-stage-1.clevisLuksAskpassFallback;
-    clevisZfsSystemdStage1 = nixosTests.installer-systemd-stage-1.clevisZfs;
-    clevisZfsFallbackSystemdStage1 = nixosTests.installer-systemd-stage-1.clevisZfsFallback;
   };
 
   meta = {
diff --git a/pkgs/by-name/en/envfs/package.nix b/pkgs/by-name/en/envfs/package.nix
index 823c183868e6..292debf2dcde 100644
--- a/pkgs/by-name/en/envfs/package.nix
+++ b/pkgs/by-name/en/envfs/package.nix
@@ -25,7 +25,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   passthru = {
     tests = {
-      inherit (nixosTests) envfs envfs-systemd-stage-1;
+      inherit (nixosTests) envfs;
     };
 
     updateScript = nix-update-script { };
diff --git a/pkgs/by-name/st/stratisd/package.nix b/pkgs/by-name/st/stratisd/package.nix
index afe225bcdc7d..b20fe113a750 100644
--- a/pkgs/by-name/st/stratisd/package.nix
+++ b/pkgs/by-name/st/stratisd/package.nix
@@ -127,7 +127,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru.tests = nixosTests.stratis // {
-    inherit (nixosTests.installer-systemd-stage-1) stratisRoot;
+    inherit (nixosTests.installer) stratisRoot;
   };
 
   meta = {
diff --git a/pkgs/os-specific/linux/klibc/default.nix b/pkgs/os-specific/linux/klibc/default.nix
index 06a9f677f6ee..c86aa38a21ed 100644
--- a/pkgs/os-specific/linux/klibc/default.nix
+++ b/pkgs/os-specific/linux/klibc/default.nix
@@ -59,11 +59,6 @@ stdenv.mkDerivation rec {
     done
   '';
 
-  passthru.tests = {
-    # uses klibc's ipconfig
-    inherit (nixosTests) initrd-network-ssh;
-  };
-
   meta = {
     description = "Minimalistic libc subset for initramfs usage";
     mainProgram = "klcc";
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 1ef4cd7e9412..fc9c49518642 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -807,8 +807,8 @@ stdenv.mkDerivation (finalAttrs: {
       // {
         inherit (nixosTests)
           simple-vm
-          fsck-systemd-stage-1
-          hibernate-systemd-stage-1
+          fsck
+          hibernate
           switchTest
           switchTest-basics
           switchTest-units
@@ -825,16 +825,15 @@ stdenv.mkDerivation (finalAttrs: {
           systemd-initrd-btrfs-raid
           systemd-initrd-luks-fido2
           systemd-initrd-luks-keyfile
-          systemd-initrd-luks-empty-passphrase
+          initrd-luks-empty-passphrase
           systemd-initrd-luks-password
           systemd-initrd-luks-tpm2
           systemd-initrd-modprobe
-          systemd-initrd-shutdown
           systemd-initrd-simple
           systemd-initrd-swraid
           # systemd-initrd-vconsole # broken on master
           systemd-initrd-networkd-ssh
-          systemd-initrd-networkd-openvpn
+          initrd-network-openvpn
           systemd-initrd-vlan
           systemd-journal
           systemd-journal-gateway
diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index 674cc17ea202..0870ca60bd81 100644
--- a/pkgs/tools/networking/openssh/common.nix
+++ b/pkgs/tools/networking/openssh/common.nix
@@ -269,7 +269,7 @@ stdenv.mkDerivation (finalAttrs: {
       {
         borgbackup-integration = withThisSsh nixosTests.borgbackup;
         nixosTest = withThisSsh nixosTests.openssh;
-        initrd-network-openssh = withThisSsh nixosTests.initrd-network-ssh;
+        initrd-network-openssh = withThisSsh nixosTests.systemd-initrd-networkd-ssh;
         openssh = finalAttrs.finalPackage.overrideAttrs (previousAttrs: {
           pname = previousAttrs.pname + "-test";
           doCheck = true;
diff --git a/pkgs/tools/networking/openvpn/default.nix b/pkgs/tools/networking/openvpn/default.nix
index 1af1e105e2cd..f188f79be11f 100644
--- a/pkgs/tools/networking/openvpn/default.nix
+++ b/pkgs/tools/networking/openvpn/default.nix
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   passthru.tests = {
-    inherit (nixosTests) initrd-network-openvpn systemd-initrd-networkd-openvpn;
+    inherit (nixosTests) initrd-network-openvpn;
   };
 
   meta = {
