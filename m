From: "hz2" <hz2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tenstorrent: add hugepages and iommuPassthrough options
Date: Tue, 27 Oct 2026 21:58:33 +0000
Message-ID: <579811.patch.69af5d625b5b@nixpkgs.nixlore.dev>
In-Reply-To: <579811@nixpkgs.nixlore.dev>
References: <579811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579811/commits/69af5d625b5b0907921d08c51fb70442bc1e72e8
X-GitHub-Login: hz2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allocate 1 GiB hugepages at boot and mount them at /dev/hugepages-1G, mirroring
the tenstorrent-hugepages.service and dev-hugepages-1G.mount units that upstream's
tenstorrent-tools package installs. hugepages.count sets upstream's override,
passed as a store file. iommuPassthrough adds iommu=pt, which that package's
postinst sets.

Add a VM test covering the module without a card present.

Assisted-by: Claude Code (Claude Sonnet 5)
---
 .../manual/release-notes/rl-2611.section.md   |  10 ++
 nixos/modules/hardware/tenstorrent.nix        | 110 +++++++++++++++---
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/tenstorrent.nix                   |  63 ++++++++++
 4 files changed, 170 insertions(+), 14 deletions(-)
 create mode 100644 nixos/tests/tenstorrent.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 6fb6a9578705..bdae3e55b490 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -556,6 +556,16 @@
 
 - [`programs.hyprland`](#opt-programs.hyprland.enable) no longer installs a `cap_sys_nice` security wrapper for `Hyprland`. Since 0.57.0, Hyprland requests realtime scheduling from rtkit instead, so the module now enables [`security.rtkit`](#opt-security.rtkit.enable) by default.
 
+- [`hardware.tenstorrent`](#opt-hardware.tenstorrent.enable) now allocates 1 GiB hugepages for Tenstorrent cards at boot and mounts them at `/dev/hugepages-1G`, as upstream's Debian package does. The allocation reserves 4 GiB of RAM per Wormhole or Blackhole card. TT-UMD uses these pages only when the IOMMU is disabled or in passthrough mode. On hosts where the IOMMU translates DMA, keep that memory:
+
+  ```nix
+  {
+    hardware.tenstorrent.hugepages.enable = false;
+  }
+  ```
+
+  [`hardware.tenstorrent.hugepages.count`](#opt-hardware.tenstorrent.hugepages.count) overrides the number of pages. The new [`hardware.tenstorrent.iommuPassthrough`](#opt-hardware.tenstorrent.iommuPassthrough) option adds `iommu=pt`, which upstream's package also sets.
+
 - [`services.displayManager.regreet.theme.package`](#opt-services.displayManager.regreet.theme.package) no longer defaults to `gnome-themes-extra`. GTK4 resolves the `Adwaita`, `Adwaita-dark` and `HighContrast` theme names itself, so regreet no longer installs those theme files system-wide. Add `environment.systemPackages = [ pkgs.gnome-themes-extra ];` if the rest of your environment relies on them.
 
 - `services.harmonia` gained [`gc`](#opt-services.harmonia.gc.enable) options that run `harmonia-gc`, a faster reimplementation of `nix-collect-garbage`, either on demand via `harmonia-gc.service` or on a timer with `services.harmonia.gc.automatic` as an alternative to `nix.gc.automatic`.
diff --git a/nixos/modules/hardware/tenstorrent.nix b/nixos/modules/hardware/tenstorrent.nix
index c042c600a86b..9b581a1e2367 100644
--- a/nixos/modules/hardware/tenstorrent.nix
+++ b/nixos/modules/hardware/tenstorrent.nix
@@ -5,29 +5,111 @@
   ...
 }:
 let
-  inherit (lib) mkEnableOption mkIf;
+  inherit (lib)
+    mkEnableOption
+    mkIf
+    mkMerge
+    mkOption
+    types
+    ;
   inherit (config.boot.kernelPackages) tt-kmd;
 
   cfg = config.hardware.tenstorrent;
 in
 {
-  options.hardware.tenstorrent.enable = mkEnableOption "Tenstorrent driver & utilities";
+  options.hardware.tenstorrent = {
+    enable = mkEnableOption "Tenstorrent driver & utilities";
 
-  config = mkIf cfg.enable {
-    boot = {
-      extraModulePackages = [ tt-kmd ];
-      kernelModules = [ "tenstorrent" ];
-    };
+    hugepages = {
+      enable = mkOption {
+        type = types.bool;
+        default = true;
+        description = ''
+          Whether to allocate 1 GiB hugepages for Tenstorrent cards at boot, using the setup
+          shipped by tt-system-tools, and mount them at {file}`/dev/hugepages-1G`.
+
+          TT-UMD needs them when the IOMMU is disabled or in passthrough mode. When the IOMMU
+          translates DMA (the NixOS kernel default on AMD), TT-UMD maps host memory through it
+          instead, and the reserved pages go unused.
+        '';
+      };
 
-    services.udev.packages = [
-      tt-kmd
-    ];
+      count = mkOption {
+        type = types.nullOr types.ints.positive;
+        default = null;
+        example = 8;
+        description = ''
+          Total number of 1 GiB hugepages to allocate, split evenly across the detected cards.
+          `null` keeps the upstream default of 4 per Wormhole or Blackhole card and 1 per
+          Grayskull card, each allocated on the card's NUMA node.
+        '';
+      };
+    };
 
-    environment.systemPackages = with pkgs; [
-      tt-smi
-      tt-system-tools
-    ];
+    iommuPassthrough = mkEnableOption ''
+      the `iommu=pt` kernel parameter, which upstream's tenstorrent-tools package adds.
+      With it, TT-UMD uses hugepages for host memory instead of IOMMU mappings
+    '';
   };
 
+  config = mkIf cfg.enable (mkMerge [
+    {
+      boot = {
+        extraModulePackages = [ tt-kmd ];
+        kernelModules = [ "tenstorrent" ];
+      };
+
+      services.udev.packages = [
+        tt-kmd
+      ];
+
+      environment.systemPackages = with pkgs; [
+        tt-smi
+        tt-system-tools
+      ];
+    }
+
+    (mkIf cfg.iommuPassthrough {
+      boot.kernelParams = [ "iommu=pt" ];
+    })
+
+    (mkIf cfg.hugepages.enable {
+      # mirrors upstream's tenstorrent-hugepages.service and dev-hugepages-1G.mount
+      systemd.services.tenstorrent-hugepages = {
+        description = "Configure hugepages for Tenstorrent ASICs";
+        wantedBy = [ "sysinit.target" ];
+        before = [ "sysinit.target" ];
+        unitConfig.DefaultDependencies = false;
+        environment = mkIf (cfg.hugepages.count != null) {
+          TT_HUGEPAGES_OVERRIDE_FILE = toString (
+            pkgs.writeText "tenstorrent-hugepages-override" (toString cfg.hugepages.count)
+          );
+        };
+        serviceConfig = {
+          Type = "oneshot";
+          RemainAfterExit = true;
+          ExecStart = "${pkgs.tt-system-tools}/libexec/tt-system-tools/hugepages-setup";
+        };
+      };
+
+      systemd.mounts = [
+        {
+          description = "Hugepages at /dev/hugepages-1G for Tenstorrent ASICs";
+          what = "hugetlbfs";
+          where = "/dev/hugepages-1G";
+          type = "hugetlbfs";
+          options = "pagesize=1G,mode=0777,nosuid,nodev";
+          wantedBy = [ "sysinit.target" ];
+          before = [ "sysinit.target" ];
+          unitConfig = {
+            DefaultDependencies = false;
+            ConditionPathExists = "/sys/kernel/mm/hugepages/hugepages-1048576kB";
+            ConditionCapability = "CAP_SYS_ADMIN";
+          };
+        }
+      ];
+    })
+  ]);
+
   meta.maintainers = with lib.maintainers; [ RossComputerGuy ];
 }
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 76a371534799..9fc92fb7c04c 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1878,6 +1878,7 @@ in
   teleport = handleTest ./teleport.nix { };
   teleports = runTest ./teleports.nix;
   temporal = runTest ./temporal.nix;
+  tenstorrent = runTest ./tenstorrent.nix;
   terminal-emulators = handleTest ./terminal-emulators.nix { };
   test-containers-bittorrent = runTest ./test-containers-bittorrent.nix;
   thanos = runTest ./thanos.nix;
diff --git a/nixos/tests/tenstorrent.nix b/nixos/tests/tenstorrent.nix
new file mode 100644
index 000000000000..7a8538f1797a
--- /dev/null
+++ b/nixos/tests/tenstorrent.nix
@@ -0,0 +1,63 @@
+{ lib, ... }:
+{
+  name = "tenstorrent";
+
+  nodes = {
+    default = {
+      hardware.tenstorrent.enable = true;
+    };
+
+    configured = {
+      hardware.tenstorrent = {
+        enable = true;
+        hugepages.count = 8;
+        iommuPassthrough = true;
+      };
+    };
+
+    nohugepages = {
+      hardware.tenstorrent = {
+        enable = true;
+        hugepages.enable = false;
+      };
+    };
+  };
+
+  # no card in the VM, so this checks that the module boots cleanly and the
+  # hugepage setup is a no-op, not that a card is configured
+  testScript = ''
+    start_all()
+
+    with subtest("driver loads and tools are installed"):
+        default.wait_for_unit("multi-user.target")
+        default.succeed("lsmod | grep -q '^tenstorrent'")
+        default.succeed("command -v tt-smi")
+
+    with subtest("hugepage setup succeeds without a card"):
+        default.succeed("systemctl is-active tenstorrent-hugepages.service")
+        default.succeed("journalctl -u tenstorrent-hugepages.service | grep -q 'Completed hugepage setup'")
+        default.fail("systemctl show -p Environment tenstorrent-hugepages.service | grep -q TT_HUGEPAGES_OVERRIDE_FILE")
+
+    with subtest("hugetlbfs is mounted at /dev/hugepages-1G"):
+        default.succeed("test -d /sys/kernel/mm/hugepages/hugepages-1048576kB")
+        default.succeed("findmnt -t hugetlbfs -o OPTIONS /dev/hugepages-1G | grep -q pagesize=1024M")
+
+    with subtest("count writes the override and iommuPassthrough sets the parameter"):
+        configured.wait_for_unit("multi-user.target")
+        configured.succeed(
+            "grep -qx 8 $(systemctl show -p Environment --value tenstorrent-hugepages.service"
+            " | tr ' ' '\\n' | sed -n 's/^TT_HUGEPAGES_OVERRIDE_FILE=//p')"
+        )
+        configured.succeed("systemctl is-active tenstorrent-hugepages.service")
+        configured.succeed("journalctl -u tenstorrent-hugepages.service | grep -q 'override requested'")
+        configured.succeed("grep -qw iommu=pt /proc/cmdline")
+        default.fail("grep -qw iommu=pt /proc/cmdline")
+
+    with subtest("hugepages can be disabled"):
+        nohugepages.wait_for_unit("multi-user.target")
+        nohugepages.fail("systemctl cat tenstorrent-hugepages.service")
+        nohugepages.fail("mountpoint -q /dev/hugepages-1G")
+  '';
+
+  meta.maintainers = with lib.maintainers; [ RossComputerGuy ];
+}
