From: "Nathaniel Cohen" <girdles.issues.0m@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/make-disk-image: document and test reproducible images
Date: Mon, 05 Oct 2026 21:11:27 +0000
Message-ID: <570630.patch.8af4da0447ec@nixpkgs.nixlore.dev>
In-Reply-To: <570630@nixpkgs.nixlore.dev>
References: <570630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570630/commits/8af4da0447ec2fb8cb11990512c99f31663c03be
X-GitHub-Login: breathe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Describe `reproducible` next to the existing determinism notes, add a
release note, and add nixosTests.make-disk-image-reproducible.

The test is not a VM test. It builds the same reproducible image (EFI,
GRUB, a dynamic VHD) as two separate derivations, requires the two
files to be identical, then converts one to raw and runs fsck.vfat -n
on the ESP and e2fsck -fn on the root filesystem.

Assisted-by: Claude Code (model: Claude Opus 5.5)
---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/lib/make-disk-image.nix                 | 13 +++
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/make-disk-image-reproducible.nix  | 94 +++++++++++++++++++
 4 files changed, 110 insertions(+)
 create mode 100644 nixos/tests/make-disk-image-reproducible.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index e853143ae804..62ad8c65b761 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -359,6 +359,8 @@
 
 - `programs.regreet` has been renamed to `services.displayManager.regreet`.
 
+- `nixos/lib/make-disk-image.nix` has a new `reproducible` parameter, off by default, that makes ext4 disk images bit-for-bit reproducible, and a `populateRootWith` parameter that can create the root filesystem with `mke2fs -d` instead of `cptofs`.
+
 - `services.harmonia` gained [`gc`](#opt-services.harmonia.gc.enable) options that run `harmonia-gc`, a faster reimplementation of `nix-collect-garbage`, either on demand via `harmonia-gc.service` or on a timer with `services.harmonia.gc.automatic` as an alternative to `nix.gc.automatic`.
 
 - `komodo` has been updated to the v2 release line (2.x). See the [upstream v1 → v2 upgrade guide](https://github.com/moghtech/komodo/releases/tag/v2.0.0).
diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
index 199d95cd5bdb..ce75b0e7c9c6 100644
--- a/nixos/lib/make-disk-image.nix
+++ b/nixos/lib/make-disk-image.nix
@@ -83,6 +83,19 @@
 
   This partition could be booted by a BIOS able to understand GPT layouts and recognizing the MBR at the start.
 
+  ### Reproducible images
+
+  `deterministic` (the default) fixes the identifiers: partition GUIDs and the root filesystem UUID. `reproducible = true` goes further and makes the whole image bit-for-bit identical across builds of the same inputs, for ext4 root filesystems:
+
+  - the root filesystem is created with `mke2fs -d` instead of `cptofs`, with a fixed directory hash seed;
+  - the build VM gets a single CPU, and fixed Perl and Python hash seeds;
+  - after the VM, the times and generation numbers of the inodes it touched are reset to `SOURCE_DATE_EPOCH`, the inodes it created and deleted are zeroed, the directories are rebuilt with `e2fsck -D`, the journal is recreated and the free blocks are zeroed;
+  - the FAT boot partitions are zeroed, formatted with `mkfs.vfat --invariant` and rebuilt from their files in sorted order;
+  - a VHD (`format = "vpc"`) gets a fixed footer time and unique ID;
+  - the image's Nix database is registered in sorted order, with every registration time set to `SOURCE_DATE_EPOCH`.
+
+  This costs some build time, mostly for the single-CPU VM and `e2fsck -D`. `nixos/tests/make-disk-image-reproducible.nix` builds an image twice and compares the results.
+
   ### How to run determinism analysis on results?
 
   Build your derivation with `--check` to rebuild it and verify it is the same.
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 31dad18555d5..fbff67da443e 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1093,6 +1093,7 @@ in
   mailhog = runTest ./mailhog.nix;
   mailman = runTest ./mailman.nix;
   mailpit = runTest ./mailpit.nix;
+  make-disk-image-reproducible = pkgs.callPackage ./make-disk-image-reproducible.nix { };
   man = runTest ./man.nix;
   mariadb-galera = handleTest ./mysql/mariadb-galera.nix { };
   marytts = runTest ./marytts.nix;
diff --git a/nixos/tests/make-disk-image-reproducible.nix b/nixos/tests/make-disk-image-reproducible.nix
new file mode 100644
index 000000000000..6337f83ab88e
--- /dev/null
+++ b/nixos/tests/make-disk-image-reproducible.nix
@@ -0,0 +1,94 @@
+# Builds the same reproducible disk image twice, as two separate derivations,
+# and checks that the two images are bit-for-bit identical and that their
+# filesystems are consistent.
+#
+# This is not a VM test: the image builds run their own build VM, and the
+# check only compares files. To check a single image instead, build it and
+# then rebuild it with `nix-build --check` (or `nix build --rebuild`).
+{
+  lib,
+  pkgs,
+  runCommand,
+  dosfstools,
+  e2fsprogs,
+  qemu-utils,
+  util-linux,
+}:
+
+let
+  config =
+    (import ../lib/eval-config.nix {
+      system = null;
+      modules = [
+        ../modules/profiles/qemu-guest.nix
+        {
+          fileSystems."/" = {
+            device = "/dev/disk/by-label/nixos";
+            fsType = "ext4";
+          };
+          fileSystems."/boot" = {
+            device = "/dev/disk/by-label/ESP";
+            fsType = "vfat";
+          };
+          boot.loader.grub = {
+            efiSupport = true;
+            efiInstallAsRemovable = true;
+            device = "nodev";
+          };
+          documentation.enable = false;
+          system.stateVersion = lib.trivial.release;
+          nixpkgs.pkgs = pkgs;
+        }
+      ];
+    }).config;
+
+  # The name makes the two builds separate derivations. It does not reach the
+  # image itself.
+  makeImage =
+    name:
+    import ../lib/make-disk-image.nix {
+      inherit
+        pkgs
+        lib
+        config
+        name
+        ;
+      # A dynamic VHD, so that the footer and its copy are covered too.
+      format = "vpc";
+      partitionTableType = "efi";
+      reproducible = true;
+      copyChannel = false;
+    };
+
+  first = makeImage "reproducible-image-first";
+  second = makeImage "reproducible-image-second";
+in
+runCommand "make-disk-image-reproducible"
+  {
+    nativeBuildInputs = [
+      dosfstools
+      e2fsprogs
+      qemu-utils
+      util-linux
+    ];
+    meta.platforms = lib.platforms.linux;
+  }
+  ''
+    if ! cmp ${first}/nixos.vhd ${second}/nixos.vhd; then
+      echo "Two builds of the same image differ in $(cmp -l ${first}/nixos.vhd ${second}/nixos.vhd | wc -l) bytes." >&2
+      echo "See \"How to run determinism analysis on results?\" in nixos/lib/make-disk-image.nix." >&2
+      exit 1
+    fi
+
+    qemu-img convert -f vpc -O raw ${first}/nixos.vhd image.raw
+    extract() {
+      eval "$(partx image.raw -o START,SECTORS --nr "$1" --pairs)"
+      dd if=image.raw of="$2" bs=512 skip="$START" count="$SECTORS" status=none
+    }
+    extract 1 esp.img
+    extract 2 root.img
+    fsck.vfat -n esp.img
+    e2fsck -fn root.img
+
+    touch $out
+  ''
