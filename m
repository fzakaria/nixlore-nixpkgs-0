From: "Jairo Llopis" <jairo@moduon.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/btrfs: add services.btrfs.autoReclaim option
Date: Wed, 03 Jun 2026 13:17:41 +0000
Message-ID: <527555.patch.1b54df330b75@nixpkgs.nixlore.dev>
In-Reply-To: <527555@nixpkgs.nixlore.dev>
References: <527555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527555/commits/1b54df330b75cefb32d11d066e62fa9fec60ebc7
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btrfs uses fixed-size chunks for storing data and metadata. On write-heavy
and file-churn systems like NixOS (due to frequent `/nix/store` generation
creation and garbage collection), metadata or data blocks can easily become
stranded with small amounts of actual data, eventually leading to
`No space left on device` (ENOSPC) lockups, even when the drive reports
plenty of physical free space.

While scheduled btrfs balances (e.g., cron/systemd timers) provide a blind,
periodic workaround, modern Linux kernels (>= 5.19) introduce a native,
reactive approach via the `bg_reclaim_threshold` sysfs interface. This
feature automatically relocates mostly empty chunks in the background as
soon as their usage falls below a usage threshold.

This commit introduces a native NixOS service module option to easily
configure this kernel-level behavior via systemd-tmpfiles rules applied at
boot and on every switch, ensuring an automated, non-blocking, and
UUID-agnostic way to maintain Btrfs health. A `dynamicReclaim` boolean,
enabled by default on kernels 6.11 and later, lets the kernel pick the
threshold by itself; the static thresholds fall back to 10/50 otherwise.

A NixOS VM test covers the mount/tmpfiles ordering, the attribute values in
both modes across all filesystems, and live switching without a reboot.

Assisted-by: Goose + GLM 5.3 Flash
---
 nixos/modules/tasks/filesystems/btrfs.nix | 151 +++++++++++++++++++++-
 nixos/tests/all-tests.nix                 |   1 +
 nixos/tests/btrfs-autoReclaim.nix         |  78 +++++++++++
 3 files changed, 229 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/btrfs-autoReclaim.nix

diff --git a/nixos/modules/tasks/filesystems/btrfs.nix b/nixos/modules/tasks/filesystems/btrfs.nix
index 968ad0dbfeff..778106e18466 100644
--- a/nixos/modules/tasks/filesystems/btrfs.nix
+++ b/nixos/modules/tasks/filesystems/btrfs.nix
@@ -25,11 +25,14 @@ let
 
   inInitrd = config.boot.initrd.supportedFilesystems.btrfs or false;
   inSystem = config.boot.supportedFilesystems.btrfs or false;
+  kernelVersion = config.boot.kernelPackages.kernel.version;
 
   cfgScrub = config.services.btrfs.autoScrub;
+  cfgReclaim = config.services.btrfs.autoReclaim;
 
   enableAutoScrub = cfgScrub.enable;
-  enableBtrfs = inInitrd || inSystem || enableAutoScrub;
+  enableAutoReclaim = cfgReclaim.enable;
+  enableBtrfs = inInitrd || inSystem || enableAutoScrub || enableAutoReclaim;
 
 in
 
@@ -77,6 +80,78 @@ in
       };
 
     };
+
+    services.btrfs.autoReclaim = {
+      enable = mkEnableOption "automatic background reclaim threshold for btrfs filesystems" // {
+        description = ''
+          Whether to enable automatic relocation of mostly-empty btrfs block
+          groups.
+
+          On write-heavy filesystems, freed space gets stranded in small block
+          groups, leading to failures such as "No space left on device" even
+          though plenty of space is free. When enabled, the kernel relocates
+          such block groups in the background as their usage falls below the
+          configured threshold. Filesystems mounted after boot are configured
+          on the next boot.
+
+          For details, see [balance docs](https://btrfs.readthedocs.io/en/latest/Balance.html)
+          and [sysfs docs](https://btrfs.readthedocs.io/en/latest/Administration.html#uuid-allocations-data-metadata-system).
+        '';
+      };
+
+      dataThreshold = mkOption {
+        default = null;
+        defaultText = "10, or null if {option}`services.btrfs.autoReclaim.dynamicReclaim` is enabled";
+        type = types.nullOr (types.ints.between 0 100);
+        example = 75;
+        description = ''
+          Percentage of a data block group's space usage below which the
+          kernel relocates the block group in the background.
+
+          Only available on Linux kernel 5.19 and later. Set to null to leave
+          it at its [kernel default](https://btrfs.readthedocs.io/en/latest/Administration.html#uuid-allocations-data-metadata-system).
+
+          ::: {.warning}
+          Setting this value too high can cause excessive write amplification
+          on SSDs due to frequent block group relocations.
+          :::
+        '';
+      };
+
+      metadataThreshold = mkOption {
+        default = null;
+        defaultText = "50, or null if {option}`services.btrfs.autoReclaim.dynamicReclaim` is enabled";
+        type = types.nullOr (types.ints.between 0 100);
+        example = 75;
+        description = ''
+          Percentage of a metadata block group's space usage below which the
+          kernel relocates the block group in the background.
+
+          Only available on Linux kernel 5.19 and later. Set to null to leave
+          it at its [kernel default](https://btrfs.readthedocs.io/en/latest/Administration.html#uuid-allocations-data-metadata-system).
+
+          ::: {.warning}
+          Setting this value too high can cause excessive write amplification
+          on SSDs due to frequent block group relocations.
+          :::
+        '';
+      };
+
+      dynamicReclaim = mkOption {
+        default = false;
+        defaultText = "true on Linux kernels 6.11 and later";
+        type = types.bool;
+        description = ''
+          Whether to let the kernel compute the reclaim threshold by itself,
+          instead of {option}`dataThreshold` and {option}`metadataThreshold`.
+
+          The kernel reclaims only while the filesystem runs low on
+          unallocated space, keeping write amplification near zero otherwise.
+          Only available on Linux kernel 6.11 and later. See [the kernel's
+          reclaim settings](https://btrfs.readthedocs.io/en/latest/Administration.html#uuid-allocations-data-metadata-system) for details.
+        '';
+      };
+    };
   };
 
   config = mkMerge [
@@ -255,5 +330,79 @@ in
         fs: "btrfs-scrub@${utils.escapeSystemdPath fs}.timer"
       ) cfgScrub.fileSystems;
     })
+
+    (mkIf enableAutoReclaim {
+      # Let the kernel self-tune on kernels with support for it (6.11 and later),
+      # and fall back to the fixed thresholds otherwise.
+      services.btrfs.autoReclaim.dynamicReclaim = mkDefault (lib.versionAtLeast kernelVersion "6.11");
+      services.btrfs.autoReclaim.dataThreshold = mkDefault (
+        if cfgReclaim.dynamicReclaim then null else 10
+      );
+      services.btrfs.autoReclaim.metadataThreshold = mkDefault (
+        if cfgReclaim.dynamicReclaim then null else 50
+      );
+
+      assertions = [
+        {
+          assertion = lib.versionAtLeast kernelVersion "5.19";
+          message = ''
+            services.btrfs.autoReclaim requires Linux kernel 5.19 or later.
+          '';
+        }
+        {
+          assertion = cfgReclaim.dynamicReclaim -> lib.versionAtLeast kernelVersion "6.11";
+          message = ''
+            services.btrfs.autoReclaim.dynamicReclaim requires Linux kernel 6.11 or later.
+          '';
+        }
+        {
+          # The kernel rejects fixed-threshold writes while dynamic reclaim is on.
+          assertion =
+            cfgReclaim.dynamicReclaim
+            -> cfgReclaim.dataThreshold == null && cfgReclaim.metadataThreshold == null;
+          message = ''
+            services.btrfs.autoReclaim: dynamicReclaim ignores dataThreshold and
+            metadataThreshold because the kernel rejects threshold writes while
+            dynamic reclaim is enabled. Leave both thresholds unset, or disable
+            dynamicReclaim.
+          '';
+        }
+      ];
+
+      # Nothing gets reclaimed with dynamic reclaim off and no thresholds set.
+      warnings =
+        lib.optionals
+          (
+            !cfgReclaim.dynamicReclaim
+            && cfgReclaim.dataThreshold == null
+            && cfgReclaim.metadataThreshold == null
+          )
+          [
+            ''
+              services.btrfs.autoReclaim is enabled with dynamic reclaim off and
+              no thresholds set, so nothing will be reclaimed. Set
+              dataThreshold or metadataThreshold, or enable dynamicReclaim.
+            ''
+          ];
+
+      # udev rules never match the /sys/fs/btrfs entries (they carry no
+      # SUBSYSTEM), so set the attributes at boot via systemd-tmpfiles.
+      # dynamic_reclaim is written unconditionally, since the kernel rejects
+      # threshold writes while it is on; it must be cleared first when toggled off.
+      systemd.tmpfiles.rules = [
+        "w /sys/fs/btrfs/*/allocation/data/dynamic_reclaim - - - - ${
+          if cfgReclaim.dynamicReclaim then "1" else "0"
+        }"
+        "w /sys/fs/btrfs/*/allocation/metadata/dynamic_reclaim - - - - ${
+          if cfgReclaim.dynamicReclaim then "1" else "0"
+        }"
+      ]
+      ++ optionals (cfgReclaim.dataThreshold != null) [
+        "w /sys/fs/btrfs/*/allocation/data/bg_reclaim_threshold - - - - ${toString cfgReclaim.dataThreshold}"
+      ]
+      ++ optionals (cfgReclaim.metadataThreshold != null) [
+        "w /sys/fs/btrfs/*/allocation/metadata/bg_reclaim_threshold - - - - ${toString cfgReclaim.metadataThreshold}"
+      ];
+    })
   ];
 }
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index efc2fc11548c..050347c670c9 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -383,6 +383,7 @@ in
   btrbk-doas = runTest ./btrbk-doas.nix;
   btrbk-no-timer = runTest ./btrbk-no-timer.nix;
   btrbk-section-order = runTest ./btrbk-section-order.nix;
+  btrfs-autoReclaim = runTest ./btrfs-autoReclaim.nix;
   btrfs-autoscrub = runTest ./btrfs-autoscrub.nix;
   budgie = runTest ./budgie.nix;
   buildbot = runTest ./buildbot.nix;
diff --git a/nixos/tests/btrfs-autoReclaim.nix b/nixos/tests/btrfs-autoReclaim.nix
new file mode 100644
index 000000000000..f2a64f7cac19
--- /dev/null
+++ b/nixos/tests/btrfs-autoReclaim.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  ...
+}:
+{
+  name = "btrfs-autoReclaim";
+
+  meta.maintainers = with lib.maintainers; [ yajo ];
+
+  nodes.machine =
+    { config, ... }:
+    {
+      virtualisation.useDefaultFilesystems = false;
+
+      virtualisation.rootDevice = "/dev/vda";
+      virtualisation.emptyDiskImages = [
+        256
+        256
+      ];
+
+      virtualisation.fileSystems = {
+        "/" = {
+          device = config.virtualisation.rootDevice;
+          fsType = "btrfs";
+          autoFormat = true;
+        };
+        "/mnt/disk1" = {
+          device = "/dev/vdb";
+          fsType = "btrfs";
+          autoFormat = true;
+        };
+        "/mnt/disk2" = {
+          device = "/dev/vdc";
+          fsType = "btrfs";
+          autoFormat = true;
+        };
+      };
+
+      services.btrfs.autoReclaim.enable = true;
+
+      # dynamicReclaim = false switches to the fixed-threshold mode, whose
+      # defaults (10/50) prove the conditional-default wiring. The switch must
+      # also clear the dynamic flag before writing them: the kernel rejects
+      # threshold writes while it is on. The specialisation is activated with
+      # switch-to-configuration, exercising the live re-setup without a reboot.
+      specialisation.static.configuration.services.btrfs.autoReclaim.dynamicReclaim = false;
+    };
+
+  testScript = ''
+    # If tmpfiles ran before the filesystems were mounted, the glob rules
+    # would have matched nothing and the assertions below would fail, so
+    # this also covers the mount-vs-tmpfiles ordering.
+    machine.wait_for_unit("local-fs.target")
+    machine.wait_for_unit("systemd-tmpfiles-setup.service")
+
+    def fsattr(name: str) -> list[str]:
+        # One value per mounted btrfs filesystem, in sysfs directory order.
+        return machine.succeed(f"for f in /sys/fs/btrfs/*/allocation/{name}; do cat $f; echo; done").split()
+
+    with subtest("dynamic reclaim is the default on this kernel"):
+        assert fsattr("data/dynamic_reclaim") == ["1"] * 3, fsattr("data/dynamic_reclaim")
+        assert fsattr("metadata/dynamic_reclaim") == ["1"] * 3, fsattr("metadata/dynamic_reclaim")
+        # bg_reclaim_threshold is not asserted here: with dynamic reclaim on,
+        # the kernel reports the threshold it computes live from space pressure,
+        # not a stored static value. If tmpfiles ran before any filesystem was
+        # mounted, these flags would be 0 and the asserts above would fail.
+
+    with subtest("switching to fixed thresholds clears the dynamic flag first"):
+        machine.succeed("/run/booted-system/specialisation/static/bin/switch-to-configuration test >&2")
+        assert fsattr("data/dynamic_reclaim") == ["0"] * 3, fsattr("data/dynamic_reclaim")
+        assert fsattr("data/bg_reclaim_threshold") == ["10"] * 3, fsattr("data/bg_reclaim_threshold")
+        assert fsattr("metadata/bg_reclaim_threshold") == ["50"] * 3, fsattr("metadata/bg_reclaim_threshold")
+
+    with subtest("switching back to dynamic reclaim"):
+        machine.succeed("/run/booted-system/bin/switch-to-configuration test >&2")
+        assert fsattr("data/dynamic_reclaim") == ["1"] * 3, fsattr("data/dynamic_reclaim")
+  '';
+}
