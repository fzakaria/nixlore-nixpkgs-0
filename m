From: =?utf-8?q?Bruno_Adel=C3=A9?= <brunoadele@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] nixos/facter: show generated configuration changes
Date: Tue, 09 Jun 2026 16:49:37 +0000
Message-ID: <530006.patch.56a56f27c91f@nixpkgs.nixlore.dev>
In-Reply-To: <530006@nixpkgs.nixlore.dev>
References: <530006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530006/commits/56a56f27c91f56e10335827dfbd0770ceb226fd9
X-GitHub-Login: badele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/facter/amd-cpu.nix     |  27 +++-
 nixos/modules/hardware/facter/bluetooth.nix   |  10 +-
 nixos/modules/hardware/facter/boot.nix        |  11 +-
 nixos/modules/hardware/facter/camera/ipu6.nix |  55 ++++---
 nixos/modules/hardware/facter/changes.nix     |  12 ++
 nixos/modules/hardware/facter/debug.nix       | 145 ++++++++++++++++++
 nixos/modules/hardware/facter/default.nix     |   1 +
 nixos/modules/hardware/facter/disk.nix        |   4 +
 nixos/modules/hardware/facter/facter.md       |  53 +++++++
 .../hardware/facter/fingerprint/default.nix   |  10 +-
 nixos/modules/hardware/facter/firmware.nix    |  10 ++
 .../modules/hardware/facter/graphics/amd.nix  |   4 +
 .../hardware/facter/graphics/default.nix      |   9 ++
 nixos/modules/hardware/facter/keyboard.nix    |   5 +
 .../hardware/facter/networking/default.nix    |   6 +
 .../hardware/facter/networking/initrd.nix     |   5 +
 .../hardware/facter/networking/intel.nix      |   8 +
 nixos/modules/hardware/facter/system.nix      |  16 +-
 .../hardware/facter/virtualisation.nix        |  87 ++++++-----
 19 files changed, 397 insertions(+), 81 deletions(-)
 create mode 100644 nixos/modules/hardware/facter/changes.nix

diff --git a/nixos/modules/hardware/facter/amd-cpu.nix b/nixos/modules/hardware/facter/amd-cpu.nix
index ea779bd7d38f..db1b0f0fe5b3 100644
--- a/nixos/modules/hardware/facter/amd-cpu.nix
+++ b/nixos/modules/hardware/facter/amd-cpu.nix
@@ -7,18 +7,37 @@ let
   hasAmdCpu = facterLib.hasAmdCpu report;
 
   kver = config.boot.kernelPackages.kernel.version;
+  amdPstateKernelParams =
+    if (lib.versionAtLeast kver "5.17") && (lib.versionOlder kver "6.1") then
+      [ "initcall_blacklist=acpi_cpufreq_init" ]
+    else if (lib.versionAtLeast kver "6.1") && (lib.versionOlder kver "6.3") then
+      [ "amd_pstate=passive" ]
+    else if lib.versionAtLeast kver "6.3" then
+      [ "amd_pstate=active" ]
+    else
+      [ ];
+  amdPstateKernelModules = lib.optionals (
+    (lib.versionAtLeast kver "5.17") && (lib.versionOlder kver "6.1")
+  ) [ "amd-pstate" ];
 in
 lib.mkIf (config.hardware.facter.enable && isBaremetal && hasAmdCpu) {
   boot = lib.mkMerge [
     (lib.mkIf ((lib.versionAtLeast kver "5.17") && (lib.versionOlder kver "6.1")) {
-      kernelParams = [ "initcall_blacklist=acpi_cpufreq_init" ];
-      kernelModules = [ "amd-pstate" ];
+      kernelParams = amdPstateKernelParams;
+      kernelModules = amdPstateKernelModules;
     })
     (lib.mkIf ((lib.versionAtLeast kver "6.1") && (lib.versionOlder kver "6.3")) {
-      kernelParams = [ "amd_pstate=passive" ];
+      kernelParams = amdPstateKernelParams;
     })
     (lib.mkIf (lib.versionAtLeast kver "6.3") {
-      kernelParams = [ "amd_pstate=active" ];
+      kernelParams = amdPstateKernelParams;
     })
   ];
+
+  hardware.facter.changes = {
+    "boot.kernelParams"."amd-cpu" = amdPstateKernelParams;
+  }
+  // lib.optionalAttrs (amdPstateKernelModules != [ ]) {
+    "boot.kernelModules"."amd-cpu" = amdPstateKernelModules;
+  };
 }
diff --git a/nixos/modules/hardware/facter/bluetooth.nix b/nixos/modules/hardware/facter/bluetooth.nix
index 5294589269f4..1503dd415b3f 100644
--- a/nixos/modules/hardware/facter/bluetooth.nix
+++ b/nixos/modules/hardware/facter/bluetooth.nix
@@ -7,7 +7,11 @@
       defaultText = "hardware dependent";
     };
 
-  config.hardware.bluetooth.enable = lib.mkIf config.hardware.facter.detected.bluetooth.enable (
-    lib.mkDefault true
-  );
+  config = lib.mkIf config.hardware.facter.detected.bluetooth.enable {
+    hardware.bluetooth.enable = lib.mkDefault true;
+
+    hardware.facter.changes = {
+      "hardware.bluetooth.enable".bluetooth = true;
+    };
+  };
 }
diff --git a/nixos/modules/hardware/facter/boot.nix b/nixos/modules/hardware/facter/boot.nix
index 2fa3c3573c82..4c806976e948 100644
--- a/nixos/modules/hardware/facter/boot.nix
+++ b/nixos/modules/hardware/facter/boot.nix
@@ -3,14 +3,17 @@
   lib,
   ...
 }:
-
 {
   options.hardware.facter.detected.uefi.supported = lib.mkEnableOption "the facter uefi module" // {
     default = config.hardware.facter.report.uefi.supported or false;
     defaultText = "hardware dependent";
   };
 
-  config.boot.loader.grub.efiSupport = lib.mkIf config.hardware.facter.detected.uefi.supported (
-    lib.mkDefault true
-  );
+  config = lib.mkIf config.hardware.facter.detected.uefi.supported {
+    boot.loader.grub.efiSupport = lib.mkDefault true;
+
+    hardware.facter.changes = {
+      "boot.loader.grub.efiSupport".boot = true;
+    };
+  };
 }
diff --git a/nixos/modules/hardware/facter/camera/ipu6.nix b/nixos/modules/hardware/facter/camera/ipu6.nix
index 5319d8bf3d49..f484549e0763 100644
--- a/nixos/modules/hardware/facter/camera/ipu6.nix
+++ b/nixos/modules/hardware/facter/camera/ipu6.nix
@@ -35,6 +35,15 @@ let
   ];
 
   devices = builtins.fromJSON (builtins.readFile ./ipu6-devices.json);
+  ipu6Platform =
+    if isTigerLake then
+      "ipu6"
+    else if isAdlerLake || isRaptorLake then
+      "ipu6ep"
+    else if isMeteorLake then
+      "ipu6epmtl"
+    else
+      throw "Unexpected CPU generation for ipu6 detected.";
   isCameraSupported =
     let
       default = {
@@ -89,27 +98,29 @@ in
       defaultText = "hardware dependent";
     };
 
-  config.hardware.ipu6 = lib.mkIf detected.camera.ipu6.enable {
-    enable = true;
-    platform =
-      if isTigerLake then
-        "ipu6"
-      else if isAdlerLake || isRaptorLake then
-        "ipu6ep"
-      else if isMeteorLake then
-        "ipu6epmtl"
-      else
-        throw "Unexpected CPU generation for ipu6 detected.";
-  };
+  config = lib.mkMerge [
+    (lib.mkIf detected.camera.ipu6.enable {
+      hardware.ipu6 = {
+        enable = true;
+        platform = ipu6Platform;
+      };
 
-  config.warnings =
-    let
-      isKernel6_16OrLater = lib.versionAtLeast config.boot.kernelPackages.kernel.version "6.16";
-      inherit (detected.camera) ipu6;
-    in
-    lib.optional (isKernel6_16OrLater && ipu6.enable) ''
-      A regression bug can occur when combining ipu6 with kernel version 6.16 or later.
-      This will most likely prevent your system from properly suspending or shutting down.
-      For more information see: https://github.com/intel/ipu6-drivers/issues/381
-    '';
+      hardware.facter.changes = {
+        "hardware.ipu6.enable".ipu6 = true;
+        "hardware.ipu6.platform".ipu6 = ipu6Platform;
+      };
+    })
+    {
+      warnings =
+        let
+          isKernel6_16OrLater = lib.versionAtLeast config.boot.kernelPackages.kernel.version "6.16";
+          inherit (detected.camera) ipu6;
+        in
+        lib.optional (isKernel6_16OrLater && ipu6.enable) ''
+          A regression bug can occur when combining ipu6 with kernel version 6.16 or later.
+          This will most likely prevent your system from properly suspending or shutting down.
+          For more information see: https://github.com/intel/ipu6-drivers/issues/381
+        '';
+    }
+  ];
 }
diff --git a/nixos/modules/hardware/facter/changes.nix b/nixos/modules/hardware/facter/changes.nix
new file mode 100644
index 000000000000..d96734d8b496
--- /dev/null
+++ b/nixos/modules/hardware/facter/changes.nix
@@ -0,0 +1,12 @@
+{ lib, ... }:
+{
+  options.hardware.facter.changes = lib.mkOption {
+    type = lib.types.attrsOf lib.types.anything;
+    default = { };
+    internal = true;
+    description = ''
+      Values contributed by facter modules.
+      Does not reflect the final merged value, only facter's contribution.
+    '';
+  };
+}
diff --git a/nixos/modules/hardware/facter/debug.nix b/nixos/modules/hardware/facter/debug.nix
index 810a6abbcd9e..194a645733e4 100644
--- a/nixos/modules/hardware/facter/debug.nix
+++ b/nixos/modules/hardware/facter/debug.nix
@@ -29,6 +29,12 @@
           A shell application which will produce a nix-diff of the system closure with and without facter enabled.
         '';
       };
+      changes = lib.mkOption {
+        type = lib.types.package;
+        description = ''
+          A shell application which will print final values alongside facter contributions.
+        '';
+      };
     };
 
   };
@@ -76,6 +82,145 @@
       '';
     };
 
+    changes = pkgs.writeShellApplication {
+      name = "facter-changes";
+      runtimeInputs = [
+        config.nix.package
+        pkgs.jq
+      ];
+      text = ''
+        set -euo pipefail
+
+        usage() {
+          cat <<'EOF'
+        Usage:
+          facter-changes <flake-config-ref>
+          facter-changes -I nixos-config=./configuration.nix [nix-instantiate args...]
+
+        Examples:
+          facter-changes .#nixosConfigurations.badxps
+          facter-changes -I nixos-config=./configuration.nix
+        EOF
+        }
+
+        is_flake_ref() {
+          case "$1" in
+            *'#'*|/*|git+file:*|path:*)
+              return 0
+              ;;
+            *)
+              return 1
+              ;;
+          esac
+        }
+
+        normalize_flake_target() {
+          local target="$1"
+          local suffix=".config.hardware.facter.debug.changes"
+
+          if [ "''${target%"$suffix"}" != "$target" ]; then
+            printf '%s\n' "''${target%"$suffix"}"
+          else
+            printf '%s\n' "$target"
+          fi
+        }
+
+        eval_flake_value() {
+          local target="$1"
+          local option="$2"
+          nix eval --json "''${target}.config.''${option}" 2>/dev/null
+        }
+
+        eval_flake_changes() {
+          local target="$1"
+          nix eval --json "''${target}.config.hardware.facter.changes"
+        }
+
+        eval_legacy_value() {
+          local option="$1"
+          shift
+          nix-instantiate '<nixpkgs/nixos>' \
+            --eval \
+            --strict \
+            --json \
+            -A "config.''${option}" \
+            "$@" 2>/dev/null
+        }
+
+        eval_legacy_changes() {
+          nix-instantiate '<nixpkgs/nixos>' \
+            --eval \
+            --strict \
+            --json \
+            -A config.hardware.facter.changes \
+            "$@"
+        }
+
+        if [ "$#" -eq 0 ]; then
+          usage >&2
+          exit 1
+        fi
+
+        mode=""
+        flake_target=""
+        legacy_args=()
+
+        if is_flake_ref "$1"; then
+          mode="flake"
+          flake_target="$(normalize_flake_target "$1")"
+          shift
+
+          if [ "$#" -ne 0 ]; then
+            echo "facter-changes: unexpected extra arguments in flake mode" >&2
+            usage >&2
+            exit 1
+          fi
+        else
+          mode="legacy"
+          legacy_args=("$@")
+        fi
+
+        if [ "$mode" = "flake" ]; then
+          changes_json="$(eval_flake_changes "$flake_target")"
+        else
+          changes_json="$(eval_legacy_changes "''${legacy_args[@]}")"
+        fi
+
+        jq -c 'to_entries[]' <<<"$changes_json" | while IFS= read -r entry; do
+          option="$(jq -r '.key' <<<"$entry")"
+          desired_json="$(jq -c '.value' <<<"$entry")"
+
+          if [ "$mode" = "flake" ]; then
+            if effective_json="$(eval_flake_value "$flake_target" "$option")"; then
+              :
+            else
+              effective_json="<unavailable>"
+            fi
+          else
+            if effective_json="$(eval_legacy_value "$option" "''${legacy_args[@]}")"; then
+              :
+            else
+              effective_json="<unavailable>"
+            fi
+          fi
+
+          if [ "$(jq -r 'type' <<<"$desired_json")" = "object" ]; then
+            jq -r 'to_entries[] | "# facter \(.key) = \(.value | tojson)"' <<<"$desired_json"
+          else
+            printf '# facter %s = %s\n' "$option" "$desired_json"
+          fi
+
+          if [ "$effective_json" = "<unavailable>" ]; then
+            printf '%s = <unavailable>\n' "$option"
+          else
+            printf '%s = %s\n' "$option" "$effective_json"
+          fi
+
+          printf '\n'
+        done
+      '';
+    };
+
   };
 
 }
diff --git a/nixos/modules/hardware/facter/default.nix b/nixos/modules/hardware/facter/default.nix
index 7174f4afe160..e98c6d9203b3 100644
--- a/nixos/modules/hardware/facter/default.nix
+++ b/nixos/modules/hardware/facter/default.nix
@@ -9,6 +9,7 @@
     ./boot.nix
     ./bluetooth.nix
     ./camera
+    ./changes.nix
     ./debug.nix
     ./disk.nix
     ./fingerprint
diff --git a/nixos/modules/hardware/facter/disk.nix b/nixos/modules/hardware/facter/disk.nix
index fe4e8898fb56..d3e19a3a6924 100644
--- a/nixos/modules/hardware/facter/disk.nix
+++ b/nixos/modules/hardware/facter/disk.nix
@@ -24,5 +24,9 @@ in
 
   config = lib.mkIf config.hardware.facter.enable {
     boot.initrd.availableKernelModules = config.hardware.facter.detected.boot.disk.kernelModules;
+
+    hardware.facter.changes = {
+      "boot.initrd.availableKernelModules".disk = config.hardware.facter.detected.boot.disk.kernelModules;
+    };
   };
 }
diff --git a/nixos/modules/hardware/facter/facter.md b/nixos/modules/hardware/facter/facter.md
index fac440d64970..5682dfcdd3c6 100644
--- a/nixos/modules/hardware/facter/facter.md
+++ b/nixos/modules/hardware/facter/facter.md
@@ -90,6 +90,59 @@ $ nix-build '<nixpkgs/nixos>' -A config.hardware.facter.debug.nix-diff -I nixos-
 $ ./result/bin/facter-nix-diff
 ```
 
+### changes {#module-hardware-facter-debugging-changes}
+
+Shows the final value retained by NixOS alongside the values facter tried to contribute.
+
+Facter modules record their contributions in `hardware.facter.changes` using the following convention:
+
+```nix
+{
+  hardware.facter.changes = {
+    "option.path".source = value;
+  };
+}
+```
+
+Examples:
+
+```nix
+{
+  hardware.facter.changes = {
+    "hardware.bluetooth.enable".bluetooth = true;
+  };
+}
+```
+
+```nix
+{
+  hardware.facter.changes = {
+    "boot.initrd.availableKernelModules".disk = [ "ahci" "nvme" "sd_mod" ];
+  };
+}
+```
+
+With flakes:
+```console
+$ nix run .#nixosConfigurations.<hostname>.config.hardware.facter.debug.changes -- .#nixosConfigurations.<hostname>
+```
+
+Without flakes:
+```console
+$ nix-build '<nixpkgs/nixos>' -A config.hardware.facter.debug.changes -I nixos-config=./configuration.nix
+$ ./result/bin/facter-changes -I nixos-config=./configuration.nix
+```
+
+Example output:
+```text
+# facter bluetooth = true
+hardware.bluetooth.enable = false
+
+# facter disk = ["ahci","nvme","sd_mod"]
+# facter keyboard = ["xhci_pci"]
+boot.initrd.availableKernelModules = ["aes", "..."]
+```
+
 ## Options {#module-hardware-facter-options}
 
 A complete list of options for the facter module may be found [here](#opt-hardware.facter.report).
diff --git a/nixos/modules/hardware/facter/fingerprint/default.nix b/nixos/modules/hardware/facter/fingerprint/default.nix
index 59929b33a7ee..091700d88fe8 100644
--- a/nixos/modules/hardware/facter/fingerprint/default.nix
+++ b/nixos/modules/hardware/facter/fingerprint/default.nix
@@ -31,7 +31,11 @@ in
     defaultText = "hardware dependent";
   };
 
-  config.services.fprintd.enable = lib.mkIf config.hardware.facter.detected.fingerprint.enable (
-    lib.mkDefault true
-  );
+  config = lib.mkIf config.hardware.facter.detected.fingerprint.enable {
+    services.fprintd.enable = lib.mkDefault true;
+
+    hardware.facter.changes = {
+      "services.fprintd.enable".fingerprint = true;
+    };
+  };
 }
diff --git a/nixos/modules/hardware/facter/firmware.nix b/nixos/modules/hardware/facter/firmware.nix
index db909c5d1a85..2fc0f3b713a0 100644
--- a/nixos/modules/hardware/facter/firmware.nix
+++ b/nixos/modules/hardware/facter/firmware.nix
@@ -20,5 +20,15 @@ in
     hardware.cpu.intel.updateMicrocode = lib.mkIf hasIntelCpu (
       lib.mkDefault config.hardware.enableRedistributableFirmware
     );
+
+    hardware.facter.changes = {
+      "hardware.enableRedistributableFirmware".firmware = true;
+    }
+    // lib.optionalAttrs hasAmdCpu {
+      "hardware.cpu.amd.updateMicrocode".firmware = true;
+    }
+    // lib.optionalAttrs hasIntelCpu {
+      "hardware.cpu.intel.updateMicrocode".firmware = true;
+    };
   };
 }
diff --git a/nixos/modules/hardware/facter/graphics/amd.nix b/nixos/modules/hardware/facter/graphics/amd.nix
index fd1b670edac1..fe0f5ebc01d7 100644
--- a/nixos/modules/hardware/facter/graphics/amd.nix
+++ b/nixos/modules/hardware/facter/graphics/amd.nix
@@ -14,5 +14,9 @@ in
   };
   config = lib.mkIf (config.hardware.facter.enable && cfg.enable) {
     services.xserver.videoDrivers = [ "modesetting" ];
+
+    hardware.facter.changes = {
+      "services.xserver.videoDrivers"."graphics-amd" = [ "modesetting" ];
+    };
   };
 }
diff --git a/nixos/modules/hardware/facter/graphics/default.nix b/nixos/modules/hardware/facter/graphics/default.nix
index f294c3b2ae5e..c66edd8151a4 100644
--- a/nixos/modules/hardware/facter/graphics/default.nix
+++ b/nixos/modules/hardware/facter/graphics/default.nix
@@ -2,6 +2,11 @@
 let
   facterLib = import ../lib.nix lib;
   cfg = config.hardware.facter.detected.graphics;
+  graphicsEnableOption =
+    if lib.versionOlder lib.version "24.11pre" then
+      "hardware.opengl.enable"
+    else
+      "hardware.graphics.enable";
 in
 {
   imports = [
@@ -31,6 +36,10 @@ in
   config = lib.mkIf (config.hardware.facter.enable && cfg.enable) (
     {
       boot.initrd.kernelModules = config.hardware.facter.detected.boot.graphics.kernelModules;
+      hardware.facter.changes = {
+        "boot.initrd.kernelModules".graphics = config.hardware.facter.detected.boot.graphics.kernelModules;
+        "${graphicsEnableOption}".graphics = true;
+      };
     }
     // (
       if lib.versionOlder lib.version "24.11pre" then
diff --git a/nixos/modules/hardware/facter/keyboard.nix b/nixos/modules/hardware/facter/keyboard.nix
index 98ae12ba3a55..3b32f991487d 100644
--- a/nixos/modules/hardware/facter/keyboard.nix
+++ b/nixos/modules/hardware/facter/keyboard.nix
@@ -17,5 +17,10 @@ in
 
   config = lib.mkIf config.hardware.facter.enable {
     boot.initrd.availableKernelModules = config.hardware.facter.detected.boot.keyboard.kernelModules;
+
+    hardware.facter.changes = {
+      "boot.initrd.availableKernelModules".keyboard =
+        config.hardware.facter.detected.boot.keyboard.kernelModules;
+    };
   };
 }
diff --git a/nixos/modules/hardware/facter/networking/default.nix b/nixos/modules/hardware/facter/networking/default.nix
index 1ad1229cb44e..c79b641acad7 100644
--- a/nixos/modules/hardware/facter/networking/default.nix
+++ b/nixos/modules/hardware/facter/networking/default.nix
@@ -36,6 +36,7 @@ let
       };
     }) interfaceNames
   );
+  perInterfaceChanges = builtins.mapAttrs (_: _: { useDHCP = true; }) perInterfaceConfig;
 in
 {
   imports = [
@@ -65,5 +66,10 @@ in
 
     # Per-interface DHCP configuration
     networking.interfaces = perInterfaceConfig;
+
+    hardware.facter.changes = {
+      "networking.useDHCP".networking = true;
+      "networking.interfaces".networking = perInterfaceChanges;
+    };
   };
 }
diff --git a/nixos/modules/hardware/facter/networking/initrd.nix b/nixos/modules/hardware/facter/networking/initrd.nix
index c26be93a35d7..6113da2936c9 100644
--- a/nixos/modules/hardware/facter/networking/initrd.nix
+++ b/nixos/modules/hardware/facter/networking/initrd.nix
@@ -16,5 +16,10 @@ in
 
   config = lib.mkIf (config.hardware.facter.enable && config.boot.initrd.network.enable) {
     boot.initrd.kernelModules = config.hardware.facter.detected.boot.initrd.networking.kernelModules;
+
+    hardware.facter.changes = {
+      "boot.initrd.kernelModules"."networking-initrd" =
+        config.hardware.facter.detected.boot.initrd.networking.kernelModules;
+    };
   };
 }
diff --git a/nixos/modules/hardware/facter/networking/intel.nix b/nixos/modules/hardware/facter/networking/intel.nix
index 2710c45ab46a..acab2b834a0f 100644
--- a/nixos/modules/hardware/facter/networking/intel.nix
+++ b/nixos/modules/hardware/facter/networking/intel.nix
@@ -52,6 +52,14 @@ in
   config = lib.mkIf config.hardware.facter.enable {
     networking.enableIntel2200BGFirmware = lib.mkIf cfg._2200BG.enable (lib.mkDefault true);
     hardware.enableRedistributableFirmware = lib.mkIf cfg._3945ABG.enable (lib.mkDefault true);
+
+    hardware.facter.changes =
+      lib.optionalAttrs cfg._2200BG.enable {
+        "networking.enableIntel2200BGFirmware"."networking-intel" = true;
+      }
+      // lib.optionalAttrs cfg._3945ABG.enable {
+        "hardware.enableRedistributableFirmware"."networking-intel" = true;
+      };
   };
 
 }
diff --git a/nixos/modules/hardware/facter/system.nix b/nixos/modules/hardware/facter/system.nix
index 2019bfa522d3..668ebf4e8a36 100644
--- a/nixos/modules/hardware/facter/system.nix
+++ b/nixos/modules/hardware/facter/system.nix
@@ -5,14 +5,12 @@
   ...
 }:
 {
-  # Skip setting hostPlatform if it's read-only
   config.nixpkgs =
-    lib.optionalAttrs
-      (
-        config.hardware.facter.report.system or null != null
-        && !(options.nixpkgs.hostPlatform.readOnly or false)
-      )
-      {
-        hostPlatform = lib.mkDefault config.hardware.facter.report.system;
-      };
+    let
+      detectedSystem = config.hardware.facter.report.system or null;
+      canSetHostPlatform = detectedSystem != null && !(options.nixpkgs.hostPlatform.readOnly or false);
+    in
+    lib.mkIf canSetHostPlatform {
+      hostPlatform = lib.mkDefault detectedSystem;
+    };
 }
diff --git a/nixos/modules/hardware/facter/virtualisation.nix b/nixos/modules/hardware/facter/virtualisation.nix
index cf34ca5eea4d..c9d29456ee41 100644
--- a/nixos/modules/hardware/facter/virtualisation.nix
+++ b/nixos/modules/hardware/facter/virtualisation.nix
@@ -7,6 +7,36 @@
 let
   inherit (config.hardware.facter) report;
   cfg = config.hardware.facter.detected.virtualisation;
+  hasCPUFeature =
+    feature:
+    lib.any (
+      {
+        features ? [ ],
+        ...
+      }:
+      lib.elem feature features
+    ) (report.hardware.cpu or [ ]);
+  kvmKernelModules =
+    lib.optionals (hasCPUFeature "vmx") [ "kvm-intel" ]
+    ++ lib.optionals (hasCPUFeature "svm") [ "kvm-amd" ];
+  qemuInitrdKernelModules = lib.optionals cfg.qemu.enable [
+    "virtio_balloon"
+    "virtio_console"
+    "virtio_rng"
+    "virtio_gpu"
+  ];
+  qemuAvailableKernelModules =
+    lib.optionals cfg.qemu.enable [
+      "virtio_net"
+      "virtio_pci"
+      "virtio_mmio"
+      "virtio_blk"
+      "9p"
+      "9pnet_virtio"
+    ]
+    ++ lib.optionals cfg.virtio_scsi.enable [
+      "virtio_scsi"
+    ];
 in
 {
   options.hardware.facter.detected.virtualisation = {
@@ -54,45 +84,12 @@ in
   config = lib.mkIf config.hardware.facter.enable {
 
     # KVM support
-    boot.kernelModules =
-      let
-        hasCPUFeature =
-          feature:
-          lib.any (
-            {
-              features ? [ ],
-              ...
-            }:
-            lib.elem feature features
-          ) (report.hardware.cpu or [ ]);
-      in
-      lib.mkMerge [
-        (lib.mkIf (hasCPUFeature "vmx") [ "kvm-intel" ])
-        (lib.mkIf (hasCPUFeature "svm") [ "kvm-amd" ])
-      ];
+    boot.kernelModules = kvmKernelModules;
 
     # virtio & qemu
     boot.initrd = {
-      kernelModules = lib.optionals cfg.qemu.enable [
-        "virtio_balloon"
-        "virtio_console"
-        "virtio_rng"
-        "virtio_gpu"
-      ];
-
-      availableKernelModules = lib.mkMerge [
-        (lib.mkIf cfg.qemu.enable [
-          "virtio_net"
-          "virtio_pci"
-          "virtio_mmio"
-          "virtio_blk"
-          "9p"
-          "9pnet_virtio"
-        ])
-        (lib.mkIf cfg.virtio_scsi.enable [
-          "virtio_scsi"
-        ])
-      ];
+      kernelModules = qemuInitrdKernelModules;
+      availableKernelModules = qemuAvailableKernelModules;
     };
 
     virtualisation = {
@@ -107,5 +104,23 @@ in
     nixpkgs.config = lib.mkIf (!options.nixpkgs.pkgs.isDefined && cfg.parallels.enable) {
       allowUnfreePackages = [ "prl-tools" ];
     };
+
+    hardware.facter.changes = {
+      "boot.kernelModules".virtualisation = kvmKernelModules;
+      "boot.initrd.kernelModules".virtualisation = qemuInitrdKernelModules;
+      "boot.initrd.availableKernelModules".virtualisation = qemuAvailableKernelModules;
+    }
+    // lib.optionalAttrs cfg.oracle.enable {
+      "virtualisation.virtualbox.guest.enable" = true;
+    }
+    // lib.optionalAttrs cfg.hyperv.enable {
+      "virtualisation.hypervGuest.enable" = true;
+    }
+    // lib.optionalAttrs cfg.parallels.enable {
+      "hardware.parallels.enable" = true;
+    }
+    // lib.optionalAttrs (!options.nixpkgs.pkgs.isDefined && cfg.parallels.enable) {
+      "nixpkgs.config.allowUnfreePackages" = [ "prl-tools" ];
+    };
   };
 }
