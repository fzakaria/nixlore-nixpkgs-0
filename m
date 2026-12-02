From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdadm: resolve modprobe through its store path
Date: Wed, 02 Dec 2026 18:29:56 +0000
Message-ID: <596744.patch.421d3c548d6a@nixpkgs.nixlore.dev>
In-Reply-To: <596744@nixpkgs.nixlore.dev>
References: <596744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596744/commits/421d3c548d6af62010a121591a1546a4208c14b7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream moved module loading before array creation and made a failed
modprobe fatal:

https://github.com/md-raid-utilities/mdadm/commit/b74f7ad5aff2b0517ade68d3e4f45348099b6374

When md_mod is not already loaded, udev cannot assemble an array because
modprobe is not in PATH.

(This commit was included in mdadm 4.6.)

Added a regression NixOS test that assembles a non-boot array in stage2.

Assisted-by: Codex, GPT-6.1-Sol high
(cherry picked from commit b0638ce2287f7f1b5bf9310d68175e1b57c27570)
---
 nixos/tests/all-tests.nix          |  1 +
 nixos/tests/swraid-stage2.nix      | 69 ++++++++++++++++++++++++++++++
 pkgs/by-name/md/mdadm4/package.nix |  6 ++-
 3 files changed, 75 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/swraid-stage2.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 0d1929e25c92..9a42346980d7 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1789,6 +1789,7 @@ in
     imports = [ ./switch-test.nix ];
     _module.args.part = "user";
   };
+  swraid-stage2 = runTest ./swraid-stage2.nix;
   sx = runTest ./sx.nix;
   sympa = runTest ./sympa.nix;
   syncthing = runTest ./syncthing/main.nix;
diff --git a/nixos/tests/swraid-stage2.nix b/nixos/tests/swraid-stage2.nix
new file mode 100644
index 000000000000..d0c1e3de5fc5
--- /dev/null
+++ b/nixos/tests/swraid-stage2.nix
@@ -0,0 +1,69 @@
+{
+  name = "swraid-stage2";
+
+  nodes.machine =
+    { lib, pkgs, ... }:
+    {
+      virtualisation = {
+        emptyDiskImages = [
+          256
+          256
+        ];
+
+        # Keep the root disk on virtio and attach the data disks through SCSI.
+        # Separate drivers let us hide RAID arrays from initrd.
+        qemu.drives = lib.mkForce [
+          {
+            file = ''"$NIX_DISK_IMAGE"'';
+            driveExtraOpts.cache = "writeback";
+            driveExtraOpts.werror = "report";
+            deviceExtraOpts.serial = "root";
+          }
+        ];
+        qemu.options = [
+          "-device lsi53c895a,id=raid"
+          "-drive if=none,file=empty0.qcow2,id=raid0,format=qcow2"
+          "-device scsi-hd,drive=raid0,bus=raid.0,scsi-id=0"
+          "-drive if=none,file=empty1.qcow2,id=raid1,format=qcow2"
+          "-device scsi-hd,drive=raid1,bus=raid.0,scsi-id=1"
+        ];
+      };
+
+      boot.swraid = {
+        enable = true;
+        mdadmConf = "MAILADDR test@example.com";
+      };
+
+      environment.systemPackages = [ pkgs.e2fsprogs ];
+
+      # Discover the data disks only after switching to stage 2.
+      boot.initrd.availableKernelModules.sym53c8xx = lib.mkForce false;
+    };
+
+  testScript = ''
+    from datetime import timedelta
+
+    machine.start()
+    machine.wait_for_unit("multi-user.target")
+    machine.wait_for_file("/dev/sda")
+    machine.wait_for_file("/dev/sdb")
+
+    machine.succeed(
+        "mdadm --create /dev/md/stage2 --metadata=1.2 --level=1 "
+        "--raid-devices=2 --name=stage2 --homehost=machine --run /dev/sda /dev/sdb"
+    )
+    machine.wait_until_succeeds("! grep -Eq 'resync|recovery' /proc/mdstat")
+    machine.succeed("mkfs.ext4 /dev/md/stage2")
+    machine.succeed("mkdir /data && mount /dev/md/stage2 /data")
+    machine.succeed("echo preserved > /data/payload")
+    machine.succeed("umount /data")
+
+    with subtest("udev assembles the data array after reboot"):
+        machine.shutdown()
+        machine.start()
+        machine.wait_for_unit("multi-user.target")
+        machine.wait_until_succeeds("test -b /dev/md/stage2", timeout=timedelta(seconds=30))
+        machine.succeed("mount /dev/md/stage2 /data")
+        assert machine.succeed("cat /data/payload").strip() == "preserved"
+  '';
+}
diff --git a/pkgs/by-name/md/mdadm4/package.nix b/pkgs/by-name/md/mdadm4/package.nix
index a35b504f6234..844e64dae3aa 100644
--- a/pkgs/by-name/md/mdadm4/package.nix
+++ b/pkgs/by-name/md/mdadm4/package.nix
@@ -10,6 +10,7 @@
   udev,
   udevCheckHook,
   gitUpdater,
+  kmod,
   nixosTests,
 }:
 
@@ -59,6 +60,9 @@ stdenv.mkDerivation (finalAttrs: {
   doInstallCheck = true;
 
   postPatch = ''
+    substituteInPlace util.c \
+      --replace-fail '"modprobe md_mod"' '"${lib.getExe' kmod "modprobe"} md_mod"'
+
     sed -e 's@/lib/udev@''${out}/lib/udev@' \
         -e 's@ -Werror @ @' \
         -e 's@/usr/sbin/sendmail@${system-sendmail}/bin/sendmail@' -i Makefile
@@ -76,7 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests = {
-      inherit (nixosTests) systemd-initrd-swraid;
+      inherit (nixosTests) swraid-stage2 systemd-initrd-swraid;
       installer-swraid = nixosTests.installer.swraid;
     };
     updateScript = gitUpdater {
