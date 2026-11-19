From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/17] nixos/amazon-image: grow the root partition with systemd-repart
Date: Thu, 19 Nov 2026 21:21:55 +0000
Message-ID: <590611.patch.dceefa847978@nixpkgs.nixlore.dev>
In-Reply-To: <590611@nixpkgs.nixlore.dev>
References: <590611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590611/commits/dceefa847978599797e172a47f2b61d52cc1eeeb
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This drops growpart and cloud-utils, which needs Python.

Assisted-by: Claude:claude-opus-5-5
---
 nixos/maintainers/scripts/ec2/README.md       | 15 ++++++
 .../maintainers/scripts/ec2/amazon-image.nix  |  5 ++
 nixos/modules/virtualisation/amazon-image.nix |  5 +-
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/ec2-image-root-growth.nix         | 47 +++++++++++++++++++
 nixos/tests/ec2-image.nix                     | 46 +++++++++++++++++-
 6 files changed, 117 insertions(+), 2 deletions(-)
 create mode 100644 nixos/tests/ec2-image-root-growth.nix

diff --git a/nixos/maintainers/scripts/ec2/README.md b/nixos/maintainers/scripts/ec2/README.md
index ad0a5629d1d6..12223f91139d 100644
--- a/nixos/maintainers/scripts/ec2/README.md
+++ b/nixos/maintainers/scripts/ec2/README.md
@@ -49,6 +49,21 @@ images and partition 4 otherwise. Find partitions by `label`, or read their
 
 `partitions.root.size` is the root partition's size in the image. Instances grow
 the partition and its file system to fill the volume on first boot.
+## Root partition growth
+
+On first boot, and after the EBS volume grows, systemd-repart grows the root
+partition in the initrd and systemd-growfs grows its file system. The image
+defines that partition as `systemd.repart.partitions.root`. To use growpart
+after boot instead, set:
+
+```nix
+{ boot.initrd.systemd.repart.enable = false; }
+```
+
+Without a `root` definition, growpart stays on even with initrd systemd-repart
+enabled. `boot.growPartition` refuses to run alongside systemd-repart, so such a
+configuration fails to evaluate until you add `root` back or set
+`boot.growPartition = false`.
 
 ## Roadmap
 
diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
index 117257b51f87..e876feb0fb2d 100644
--- a/nixos/maintainers/scripts/ec2/amazon-image.nix
+++ b/nixos/maintainers/scripts/ec2/amazon-image.nix
@@ -652,6 +652,11 @@ in
     ];
 
     ec2.bootMode = mkDefault (if config.ec2.efi then "uefi" else "uefi-preferred");
+
+    # Grow root, the last partition, in the initrd instead of with growpart.
+    boot.initrd.systemd.repart.enable = mkDefault true;
+    systemd.repart.partitions.root.Type = "root";
+
     # systemd-boot can't boot legacy BIOS.
     boot.loader.systemd-boot.enable = mkDefault (bootMode == "uefi" && !ukiBoot);
     boot.loader.limine.enable = mkDefault (bootMode != "uefi" && !ukiBoot);
diff --git a/nixos/modules/virtualisation/amazon-image.nix b/nixos/modules/virtualisation/amazon-image.nix
index 6ffa5307bed2..9e39e5a779ee 100644
--- a/nixos/modules/virtualisation/amazon-image.nix
+++ b/nixos/modules/virtualisation/amazon-image.nix
@@ -40,7 +40,10 @@ in
       }
     ];
 
-    boot.growPartition = true;
+    # systemd-repart grows root when it runs in the initrd with a root definition.
+    boot.growPartition = mkDefault (
+      !(config.boot.initrd.systemd.repart.enable && config.systemd.repart.partitions ? root)
+    );
 
     fileSystems."/" = lib.mkDefault {
       device = "/dev/disk/by-label/nixos";
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 232ed9e0315b..40c3ba18ee30 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -648,6 +648,7 @@ in
       verity = true;
     };
   };
+  ec2-image-root-growth = pkgs.callPackage ./ec2-image-root-growth.nix { };
   ec2-image-store-compression = pkgs.callPackage ./ec2-image-store-compression.nix { };
   ec2-image-systemd-boot = runTest {
     imports = [ ./ec2-image.nix ];
diff --git a/nixos/tests/ec2-image-root-growth.nix b/nixos/tests/ec2-image-root-growth.nix
new file mode 100644
index 000000000000..e7f2d49cb8cc
--- /dev/null
+++ b/nixos/tests/ec2-image-root-growth.nix
@@ -0,0 +1,47 @@
+# Checks which of systemd-repart and growpart grows the Amazon image's root partition.
+{
+  lib,
+  emptyFile,
+  nixos,
+}:
+let
+  eval = modules: (nixos ([ { system.stateVersion = lib.trivial.release; } ] ++ modules)).config;
+
+  failedAssertions =
+    config: map (assertion: assertion.message) (lib.filter (a: !a.assertion) config.assertions);
+
+  growsWith =
+    config:
+    if config.boot.growPartition then
+      "growpart"
+    else if config.boot.initrd.systemd.repart.enable then
+      "systemd-repart"
+    else
+      "nothing";
+
+  image = eval [ ../maintainers/scripts/ec2/amazon-image.nix ];
+  optedOut = eval [
+    ../maintainers/scripts/ec2/amazon-image.nix
+    { boot.initrd.systemd.repart.enable = false; }
+  ];
+  runtime = eval [ ../modules/virtualisation/amazon-image.nix ];
+  # initrd systemd-repart for another partition leaves root to growpart, which
+  # boot.growPartition refuses to run alongside it.
+  otherPartition = eval [
+    ../modules/virtualisation/amazon-image.nix
+    {
+      boot.initrd.systemd.repart.enable = true;
+      systemd.repart.partitions.swap.Type = "swap";
+    }
+  ];
+in
+assert growsWith image == "systemd-repart";
+assert failedAssertions image == [ ];
+assert growsWith optedOut == "growpart";
+assert failedAssertions optedOut == [ ];
+assert growsWith runtime == "growpart";
+assert growsWith otherPartition == "growpart";
+assert lib.elem
+  "systemd-repart already grows the root partition and thus you should not use boot.growPartition"
+  (failedAssertions otherPartition);
+emptyFile
diff --git a/nixos/tests/ec2-image.nix b/nixos/tests/ec2-image.nix
index 41aec2e39ddb..8caef4407ee6 100644
--- a/nixos/tests/ec2-image.nix
+++ b/nixos/tests/ec2-image.nix
@@ -185,6 +185,27 @@ in
       import subprocess
       import tempfile
 
+      QEMU_IMG = "${nodes.machine.virtualisation.qemu.package}/bin/qemu-img"
+
+      def partition_number(node):
+          match = re.search(r"\d+$", node)
+          assert match, node
+          return int(match.group())
+
+      def partitions(table):
+          """sfdisk's partitions by number, without their device nodes"""
+          return {partition_number(p.pop("node")): p for p in table["partitions"]}
+
+      def image_partitions():
+          """The partition table as built, read from the image's primary GPT"""
+          with tempfile.TemporaryDirectory() as d:
+              head = os.path.join(d, "head.raw")
+              subprocess.check_call([QEMU_IMG, "dd", "-f", "qcow2", "-O", "raw", "bs=1M", "count=1", "if=${image}", f"of={head}"])
+              info = json.loads(subprocess.check_output([QEMU_IMG, "info", "--output=json", "${image}"]))
+              os.truncate(head, info["virtual-size"])
+              table = json.loads(subprocess.check_output(["${hostPkgs.util-linux}/bin/sfdisk", "-J", head]))
+          return partitions(table["partitiontable"])
+
       # Instance Metadata Service (IMDSv2 with 1.0 metadata version)
       # TODO: Use 'latest' metadata version instead of '1.0'
       # TODO: [Test matrix] also test providing the host key through IMDS
@@ -263,7 +284,6 @@ in
           os.makedirs(image_dir, mode=0o700, exist_ok=True)
           disk_image = os.path.join(image_dir, "machine.qcow2")
           QEMU = "${nodes.machine.virtualisation.qemu.package}"
-          QEMU_IMG = f"{QEMU}/bin/qemu-img"
           subprocess.check_call([
               QEMU_IMG, "create", "-f", "qcow2", "-F", "qcow2",
               "-o", "backing_file=${image}", disk_image
@@ -489,6 +509,30 @@ in
                   machine.succeed("NIX_REMOTE=daemon nix-store --gc")
                   machine.fail(f"test -e {path}")
 
+          with subtest("Root partition growth"):
+              machine.fail("systemctl cat growpart.service")
+              root = machine.succeed("readlink -f /dev/disk/by-label/nixos").strip()
+              machine.succeed(f"test $(findmnt -no SOURCE /) = {root}")
+              root_number = partition_number(root)
+              disk = "/dev/" + machine.succeed(f"lsblk -no PKNAME {root}").strip()
+              built = image_partitions()
+
+              def check_growth():
+                  """systemd-repart grew root in the initrd, and every other partition is as built."""
+                  machine.succeed("journalctl -b --identifier systemd-repart --grep 'Growing existing partition'")
+                  table = json.loads(machine.succeed(f"sfdisk -J {disk}"))["partitiontable"]
+                  now = partitions(table)
+                  grown = now[root_number]
+                  assert now == built | {root_number: built[root_number] | {"size": grown["size"]}}, (now, built)
+                  assert grown["size"] > built[root_number]["size"], (grown, built)
+                  # Within the 1 MiB alignment of the end of the disk.
+                  assert table["lastlba"] + 1 - (grown["start"] + grown["size"]) < 2048, (grown, table)
+                  fs_size = int(machine.succeed("df --output=size -B1 / | tail -1"))
+                  assert fs_size > grown["size"] * 512 * 0.9, (fs_size, grown)
+                  return fs_size
+
+              check_growth()
+
           with subtest("Store paths and profiles"):
               if nix_enabled:
                   machine.succeed("nix-store --check-validity ${imageCfg.system.build.toplevel}")
