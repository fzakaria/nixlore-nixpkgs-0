From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/17] nixos/tests/ec2-image: add first-boot root variants
Date: Thu, 19 Nov 2026 21:21:58 +0000
Message-ID: <590611.patch.6d24cafe66d9@nixpkgs.nixlore.dev>
In-Reply-To: <590611@nixpkgs.nixlore.dev>
References: <590611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590611/commits/6d24cafe66d996fb8d5bf3f1f5a6c06158be4fa0
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 nixos/tests/all-tests.nix                     |  37 +++++
 .../tests/ec2-image-root-first-boot-clone.nix | 139 ++++++++++++++++++
 nixos/tests/ec2-image.nix                     | 120 +++++++++++----
 3 files changed, 264 insertions(+), 32 deletions(-)
 create mode 100644 nixos/tests/ec2-image-root-first-boot-clone.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d36e5e9778a9..666d41507ad1 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -652,6 +652,43 @@ in
     imports = [ ./ec2-image.nix ];
     _module.args.resize = true;
   };
+  ec2-image-root-first-boot = runTest {
+    imports = [ ./ec2-image.nix ];
+    _module.args = {
+      store = "erofs";
+      withNix = false;
+      root = "first-boot";
+    };
+  };
+  ec2-image-root-first-boot-bios = runTest {
+    imports = [ ./ec2-image.nix ];
+    _module.args = {
+      store = "erofs";
+      withNix = false;
+      root = "first-boot";
+      firmware = "bios";
+    };
+  };
+  ec2-image-root-first-boot-clone = runTest ./ec2-image-root-first-boot-clone.nix;
+  ec2-image-root-first-boot-two-disks = runTest {
+    imports = [ ./ec2-image.nix ];
+    _module.args = {
+      bootMode = "uefi";
+      store = "erofs";
+      withNix = false;
+      root = "first-boot";
+      twoDisks = true;
+    };
+  };
+  ec2-image-root-first-boot-xfs = runTest {
+    imports = [ ./ec2-image.nix ];
+    _module.args = {
+      store = "erofs";
+      withNix = false;
+      root = "first-boot";
+      rootFsType = "xfs";
+    };
+  };
   ec2-image-root-growth = pkgs.callPackage ./ec2-image-root-growth.nix { };
   ec2-image-store-compression = pkgs.callPackage ./ec2-image-store-compression.nix { };
   ec2-image-systemd-boot = runTest {
diff --git a/nixos/tests/ec2-image-root-first-boot-clone.nix b/nixos/tests/ec2-image-root-first-boot-clone.nix
new file mode 100644
index 000000000000..ae37f2de3ba8
--- /dev/null
+++ b/nixos/tests/ec2-image-root-first-boot-clone.nix
@@ -0,0 +1,139 @@
+# Boots a first-boot image with a clone of its volume attached, at first boot
+# and at a later boot. The initrd must stop before systemd-repart and leave
+# both disks as they were, apart from the ESP.
+{
+  config,
+  lib,
+  hostPkgs,
+  ...
+}:
+
+let
+  pkgs = config.node.pkgs;
+
+  imageCfg =
+    (import ../lib/eval-config.nix {
+      system = null;
+      modules = [
+        ../maintainers/scripts/ec2/amazon-image.nix
+        ../modules/profiles/qemu-guest.nix
+        {
+          amazonImage = {
+            store = "erofs";
+            root = "first-boot";
+            format = "qcow2";
+          };
+          nix.enable = false;
+          nixpkgs.pkgs = pkgs;
+        }
+      ];
+    }).config;
+
+  image = "${imageCfg.system.build.amazonImage}/${imageCfg.image.fileName}";
+in
+{
+  name = "ec2-image-root-first-boot-clone";
+  meta.maintainers = with lib.maintainers; [
+    roberth
+    arianvp
+  ];
+
+  # Only provides the QEMU package. The test starts its own machine.
+  nodes.machine = { };
+
+  testScript =
+    { nodes, ... }:
+    ''
+      import json
+      import os
+      import shutil
+      import subprocess
+      import tempfile
+
+      QEMU = "${nodes.machine.virtualisation.qemu.package}"
+      QEMU_IMG = f"{QEMU}/bin/qemu-img"
+
+      state_dir = tempfile.TemporaryDirectory()
+      state = state_dir.name
+
+      # With read-only variables, OVMF keeps them in a file on the ESP instead.
+      variables = os.path.join(state, "variables.fd")
+      shutil.copy("${hostPkgs.OVMF.variables}", variables)
+      os.chmod(variables, 0o644)
+
+      def new_disk(name):
+          path = os.path.join(state, f"{name}.qcow2")
+          subprocess.check_call([
+              QEMU_IMG, "create", "-f", "qcow2", "-F", "qcow2",
+              "-o", "backing_file=${image}", path, "4G"
+          ])
+          return path
+
+      def start(disks):
+          return create_machine(
+              f"{QEMU}/bin/qemu-kvm -m 1024"
+              + " -drive if=pflash,format=raw,unit=0,readonly=on,file=${hostPkgs.OVMF.firmware}"
+              + f" -drive if=pflash,format=raw,unit=1,file={variables}"
+              + "".join(f" -drive file={path},if=virtio,werror=report" for path in disks)
+              + " $QEMU_OPTS"
+          )
+
+      def partitions(path):
+          with tempfile.TemporaryDirectory() as d:
+              head = os.path.join(d, "head.raw")
+              subprocess.check_call([QEMU_IMG, "dd", "-f", "qcow2", "-O", "raw", "bs=1M", "count=1", f"if={path}", f"of={head}"])
+              os.truncate(head, 4 * 1024**3)
+              table = json.loads(subprocess.check_output(["${hostPkgs.util-linux}/bin/sfdisk", "-J", head]))
+          return table["partitiontable"]["partitions"]
+
+      def partition_names(path):
+          return [p.get("name") for p in partitions(path)]
+
+      def assert_unchanged(path, reference):
+          """path matches reference byte for byte, except the ESP, where systemd-stub writes its random seed."""
+          (esp,) = [p for p in partitions(reference) if p.get("name") == "ESP"]
+          raws = []
+          for i, image in enumerate([path, reference]):
+              raw = os.path.join(state, f"compare-{i}.raw")
+              subprocess.check_call([QEMU_IMG, "convert", "-O", "raw", image, raw])
+              os.truncate(raw, 4 * 1024**3)
+              subprocess.check_call([
+                  "${hostPkgs.util-linux}/bin/fallocate", "--punch-hole",
+                  "--offset", str(esp["start"] * 512), "--length", str(esp["size"] * 512), raw
+              ])
+              raws.append(raw)
+          subprocess.check_call(["${hostPkgs.diffutils}/bin/cmp", *raws])
+          for raw in raws:
+              os.remove(raw)
+
+      def assert_refused(disks, reference):
+          """The initrd stops before systemd-repart, and no disk differs from reference."""
+          machine = start(disks)
+          machine.start()
+          machine.wait_for_console_text("/dev/vda /dev/vdb all have a nix-store partition")
+          # systemd colours unit names on the console.
+          machine.wait_for_console_text("Dependency failed for .*Repartition Root Disk")
+          machine.wait_for_console_text("Emergency Mode")
+          machine.crash()
+          for path in disks:
+              assert_unchanged(path, reference)
+
+      with subtest("A clone of the image at first boot"):
+          assert_refused([new_disk("boot"), new_disk("clone")], "${image}")
+
+      with subtest("A clone of the booted volume at a later boot"):
+          boot = new_disk("booted")
+          machine = start([boot])
+          machine.start()
+          machine.wait_for_console_text("Finished .*Repartition Root Disk")
+          machine.wait_for_console_text("Reached target .*Initrd Root File System")
+          machine.crash()
+          assert "nixos" in partition_names(boot), partition_names(boot)
+
+          reference = os.path.join(state, "reference.qcow2")
+          clone = os.path.join(state, "booted-clone.qcow2")
+          shutil.copy(boot, reference)
+          shutil.copy(boot, clone)
+          assert_refused([boot, clone], reference)
+    '';
+}
diff --git a/nixos/tests/ec2-image.nix b/nixos/tests/ec2-image.nix
index 63e66cd49f28..1eddb3304ee0 100644
--- a/nixos/tests/ec2-image.nix
+++ b/nixos/tests/ec2-image.nix
@@ -14,6 +14,9 @@
   perlless,
   verity,
   resize,
+  root,
+  rootFsType,
+  twoDisks,
   ...
 }:
 
@@ -47,6 +50,8 @@ let
             ];
           };
           amazonImage.store = store;
+          amazonImage.root = root;
+          amazonImage.rootFsType = rootFsType;
           nix.enable = withNix;
           amazonImage.espSize = lib.mkIf (espSize != null) espSize;
           amazonImage.verity = verity;
@@ -142,6 +147,9 @@ in
   _module.args.perlless = lib.mkDefault false;
   _module.args.verity = lib.mkDefault false;
   _module.args.resize = lib.mkDefault false;
+  _module.args.root = lib.mkDefault "image";
+  _module.args.rootFsType = lib.mkDefault "ext4";
+  _module.args.twoDisks = lib.mkDefault false;
 
   name =
     "ec2-image"
@@ -153,7 +161,10 @@ in
     + lib.optionalString (firmware == "bios") "-bios"
     + lib.optionalString perlless "-perlless"
     + lib.optionalString verity "-verity"
-    + lib.optionalString resize "-resize";
+    + lib.optionalString resize "-resize"
+    + lib.optionalString (root == "first-boot") "-root-first-boot"
+    + lib.optionalString (rootFsType != "ext4") "-${rootFsType}"
+    + lib.optionalString twoDisks "-two-disks";
   meta = {
     maintainers = with lib.maintainers; [
       roberth
@@ -189,6 +200,8 @@ in
       import tempfile
 
       RESIZE = ${if resize then "True" else "False"}
+      ROOT_FIRST_BOOT = ${if root == "first-boot" then "True" else "False"}
+      TWO_DISKS = ${if twoDisks then "True" else "False"}
       QEMU_IMG = "${nodes.machine.virtualisation.qemu.package}/bin/qemu-img"
 
       def partition_number(node):
@@ -293,6 +306,12 @@ in
               "-o", "backing_file=${image}", disk_image
           ])
           subprocess.check_call([QEMU_IMG, "resize", disk_image, "10G"])
+          drives = f" -drive file={disk_image},if=virtio,werror=report"
+          if TWO_DISKS:
+              # An empty disk that enumerates first, as vda.
+              other_image = os.path.join(image_dir, "other.qcow2")
+              subprocess.check_call([QEMU_IMG, "create", "-f", "qcow2", other_image, "2G"])
+              drives = f" -drive file={other_image},if=virtio,werror=report" + drives
 
           # Create fake EC2 metadata in temporary directory with client's public key
           metadata_dir = create_ec2_metadata_dir(temp_dir, client_pubkey)
@@ -310,7 +329,7 @@ in
           start_command = (
               f"{QEMU}/bin/qemu-kvm -m 1024"
               + "${firmwareArgs}"
-              + f" -drive file={disk_image},if=virtio,werror=report"
+              + drives
               + vlan_net
               + metadata_net
               + " $QEMU_OPTS"
@@ -433,7 +452,7 @@ in
               assert image_info["store"] == store, image_info
               assert image_info["boot_loaders"] == json.loads('${builtins.toJSON expectedBootLoaders}'), image_info
               disk = {p["partlabel"]: p for p in json.loads(machine.succeed("lsblk -J -b -l -o PARTLABEL,PARTN,SIZE"))["blockdevices"]}
-              labels = {"esp": "ESP", "root": "nixos"}
+              labels = {"esp": "ESP"} | ({} if ROOT_FIRST_BOOT else {"root": "nixos"})
               if store != "root":
                   labels["store"] = "nix-store"
               if verity:
@@ -513,38 +532,75 @@ in
                   machine.succeed("NIX_REMOTE=daemon nix-store --gc")
                   machine.fail(f"test -e {path}")
 
-          with subtest("Root partition growth"):
-              machine.fail("systemctl cat growpart.service")
-              root = machine.succeed("readlink -f /dev/disk/by-label/nixos").strip()
-              machine.succeed(f"test $(findmnt -no SOURCE /) = {root}")
-              root_number = partition_number(root)
-              disk = "/dev/" + machine.succeed(f"lsblk -no PKNAME {root}").strip()
-              built = image_partitions()
-
-              def check_growth():
-                  """systemd-repart grew root in the initrd, and every other partition is as built."""
-                  machine.succeed("journalctl -b --identifier systemd-repart --grep 'Growing existing partition'")
-                  table = json.loads(machine.succeed(f"sfdisk -J {disk}"))["partitiontable"]
-                  now = partitions(table)
-                  grown = now[root_number]
-                  assert now == built | {root_number: built[root_number] | {"size": grown["size"]}}, (now, built)
-                  assert grown["size"] > built[root_number]["size"], (grown, built)
-                  # Within the 1 MiB alignment of the end of the disk.
-                  assert table["lastlba"] + 1 - (grown["start"] + grown["size"]) < 2048, (grown, table)
-                  fs_size = int(machine.succeed("df --output=size -B1 / | tail -1"))
-                  assert fs_size > grown["size"] * 512 * 0.9, (fs_size, grown)
-                  return fs_size
-
-              fs_size = check_growth()
-
-              if RESIZE:
-                  # As after growing the EBS volume and rebooting.
+          if ROOT_FIRST_BOOT:
+              with subtest("Root created on first boot"):
+                  built = image_partitions()
+                  assert all(p["name"] != "nixos" for p in built.values()), built
+                  root = machine.succeed("readlink -f /dev/disk/by-partlabel/nixos").strip()
+                  machine.succeed(f"test $(findmnt -no SOURCE /) = {root}")
+                  assert machine.succeed("findmnt -no FSTYPE,LABEL /").split() == ["${rootFsType}", "nixos"]
+                  disk = "/dev/" + machine.succeed(f"lsblk -no PKNAME {root}").strip()
+                  machine.succeed(f"test $(readlink -f /dev/disk/amazon-image-boot) = {disk}")
+                  machine.succeed("journalctl -b --identifier systemd-repart --grep 'Adding new partition'")
+                  machine.fail("journalctl -b --identifier systemd-repart --grep discarded")
+
+                  def check_root():
+                      """Root is new and fills the disk, and every other partition is as built."""
+                      table = json.loads(machine.succeed(f"sfdisk -J {disk}"))["partitiontable"]
+                      now = partitions(table)
+                      assert {n: now[n] for n in built} == built, (now, built)
+                      [new] = [now[n] for n in now if n not in built]
+                      assert new["name"] == "nixos" and partition_number(root) not in built, (new, built)
+                      # Within the 1 MiB alignment of the end of the disk.
+                      assert table["lastlba"] + 1 - (new["start"] + new["size"]) < 2048, (new, table)
+                      return new
+
+                  created = check_root()
+                  fs_uuid = machine.succeed("findmnt -no UUID /").strip()
                   machine.shutdown()
-                  subprocess.check_call([QEMU_IMG, "resize", disk_image, "12G"])
                   machine.start()
                   machine.wait_for_unit("multi-user.target")
-                  grown = check_growth()
-                  assert grown > fs_size + 1024**3, (fs_size, grown)
+                  assert check_root() == created
+                  assert machine.succeed("findmnt -no UUID /").strip() == fs_uuid
+                  # Later boots find root and leave it alone.
+                  machine.fail("journalctl -b --identifier systemd-repart --grep 'Adding new partition|Formatting|Growing'")
+                  if TWO_DISKS:
+                      assert disk == "/dev/vdb", disk
+                      machine.fail("blkid -p /dev/vda")
+                      machine.succeed("cmp -n 1048576 /dev/vda /dev/zero")
+          else:
+              with subtest("Root partition growth"):
+                  machine.fail("systemctl cat growpart.service")
+                  root = machine.succeed("readlink -f /dev/disk/by-label/nixos").strip()
+                  machine.succeed(f"test $(findmnt -no SOURCE /) = {root}")
+                  root_number = partition_number(root)
+                  disk = "/dev/" + machine.succeed(f"lsblk -no PKNAME {root}").strip()
+                  built = image_partitions()
+
+                  def check_growth():
+                      """systemd-repart grew root in the initrd, and every other partition is as built."""
+                      machine.succeed("journalctl -b --identifier systemd-repart --grep 'Growing existing partition'")
+                      table = json.loads(machine.succeed(f"sfdisk -J {disk}"))["partitiontable"]
+                      now = partitions(table)
+                      grown = now[root_number]
+                      assert now == built | {root_number: built[root_number] | {"size": grown["size"]}}, (now, built)
+                      assert grown["size"] > built[root_number]["size"], (grown, built)
+                      # Within the 1 MiB alignment of the end of the disk.
+                      assert table["lastlba"] + 1 - (grown["start"] + grown["size"]) < 2048, (grown, table)
+                      fs_size = int(machine.succeed("df --output=size -B1 / | tail -1"))
+                      assert fs_size > grown["size"] * 512 * 0.9, (fs_size, grown)
+                      return fs_size
+
+                  fs_size = check_growth()
+
+                  if RESIZE:
+                      # As after growing the EBS volume and rebooting.
+                      machine.shutdown()
+                      subprocess.check_call([QEMU_IMG, "resize", disk_image, "12G"])
+                      machine.start()
+                      machine.wait_for_unit("multi-user.target")
+                      grown = check_growth()
+                      assert grown > fs_size + 1024**3, (fs_size, grown)
 
           with subtest("Store paths and profiles"):
               if nix_enabled:
