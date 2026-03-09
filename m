From: "Jairo Llopis" <jairo@moduon.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hardware/facter/graphics/intel: better defaults for Intel graphics
Date: Mon, 09 Mar 2026 12:18:56 +0000
Message-ID: <498208.patch.3fa3df38d353@nixpkgs.nixlore.dev>
In-Reply-To: <498208@nixpkgs.nixlore.dev>
References: <498208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498208/commits/3fa3df38d353eb6eeaa64d450894be1fdd83ddff
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Implement out-of-the-box what the wiki recommends for Intel Graphics
and Accelerated Video Playback.

- Enable modesetting X11 driver
- Auto-detect VA-API driver (iHD for Broadwell+, i965 for older)
- Auto-select GuC/HuC firmware mode per generation
  (2 for Skylake+, 3 for Ice Lake+) with user overridable option
- Add appropriate compute runtime (intel-compute-runtime for Gen12+,
  intel-compute-runtime-legacy1 for Gen8-11)
- Load linux-firmware for GPU firmware instead of blanket
  enableRedistributableFirmware

Assisted-by: OpenCode + DeepSeek V4 Flash
---
 .../hardware/facter/graphics/default.nix      |   1 +
 .../hardware/facter/graphics/intel.nix        | 121 ++++++++++++++++++
 nixos/modules/hardware/facter/lib.nix         |  22 ++++
 3 files changed, 144 insertions(+)
 create mode 100644 nixos/modules/hardware/facter/graphics/intel.nix

diff --git a/nixos/modules/hardware/facter/graphics/default.nix b/nixos/modules/hardware/facter/graphics/default.nix
index f294c3b2ae5e..a7486f52a6ae 100644
--- a/nixos/modules/hardware/facter/graphics/default.nix
+++ b/nixos/modules/hardware/facter/graphics/default.nix
@@ -6,6 +6,7 @@ in
 {
   imports = [
     ./amd.nix
+    ./intel.nix
   ];
   options.hardware.facter.detected = {
     graphics.enable = lib.mkEnableOption "Enable the Graphics module" // {
diff --git a/nixos/modules/hardware/facter/graphics/intel.nix b/nixos/modules/hardware/facter/graphics/intel.nix
new file mode 100644
index 000000000000..de67ea76391d
--- /dev/null
+++ b/nixos/modules/hardware/facter/graphics/intel.nix
@@ -0,0 +1,121 @@
+{
+  lib,
+  config,
+  pkgs,
+  ...
+}:
+let
+  facterLib = import ../lib.nix lib;
+  cfg = config.hardware.facter.detected.graphics.intel;
+  report = config.hardware.facter.report;
+
+  # Filter graphics cards by Intel vendor ID (0x8086)
+  intelGpus = builtins.filter (
+    entry:
+    let
+      vendor = entry.vendor.value or 0;
+    in
+    vendor == 32902 # 0x8086 - Intel vendor ID
+  ) (report.hardware.graphics_card or [ ]);
+
+  hasIntelGpu = builtins.length intelGpus > 0;
+
+  # CPU model thresholds based on Intel CPUID
+  # https://en.wikichip.org/wiki/intel/cpuid
+  #
+  # Model 42 = Sandy Bridge, first generation to use i915 kernel module
+  # Older GPUs (Ironlake, GMA) use different modules (i965, gma-*)
+  needsI915 = facterLib.hasIntelCpuModelAtLeast 42 report;
+
+  # Model 61 = Broadwell, minimum for intel-media-driver
+  # Pre-Broadwell GPUs should use intel-vaapi-driver instead
+  isBroadwellOrNewer = facterLib.hasIntelCpuModelAtLeast 61 report;
+
+  # Model 78 = Skylake, first generation supporting GuC/HuC firmware submission
+  hasGuC = facterLib.hasIntelCpuModelAtLeast 78 report;
+
+  # Model 126 = Ice Lake (Gen11), supports HuC firmware loading reliably
+  # Gen9-10 (Skylake to Comet Lake) only support GuC submission (enable_guc=2)
+  # Gen11+ (Ice Lake+) supports both GuC and HuC (enable_guc=3)
+  hasHuC = facterLib.hasIntelCpuModelAtLeast 126 report;
+
+  # Model 140 = Tiger Lake (Xe), supports QSV/VPL and newer OpenCL runtime
+  isXeGraphics = facterLib.hasIntelCpuModelAtLeast 140 report;
+
+  # Resolve the effective GuC value based on the option and hardware
+  gucValue = if cfg.guc == "auto" then if hasHuC then "3" else "2" else cfg.guc;
+in
+{
+  options.hardware.facter.detected.graphics.intel = {
+    enable = lib.mkEnableOption "Enable the Intel Graphics module" // {
+      default = hasIntelGpu;
+      defaultText = "hardware dependent";
+    };
+
+    driver = lib.mkOption {
+      type = lib.types.enum [
+        "auto"
+        "i965"
+        "iHD"
+      ];
+      default = "auto";
+      description = ''
+        VA-API driver to use. `auto` selects based on GPU generation
+        (iHD for Broadwell+, i965 otherwise). Use this to override
+        detection or force a specific driver for debugging.
+      '';
+    };
+
+    guc = lib.mkOption {
+      type = lib.types.enum [
+        "auto"
+        "2"
+        "3"
+        "disable"
+      ];
+      default = "auto";
+      description = ''
+        i915 GuC/HuC firmware loading mode:
+        - `auto`: selects based on GPU generation (2 for Skylake+, 3 for Ice Lake+)
+        - `2`: enable GuC submission only
+        - `3`: enable GuC submission and HuC loading
+        - `disable`: do not set the kernel parameter
+      '';
+    };
+  };
+
+  config = lib.mkIf (config.hardware.facter.reportPath != null && cfg.enable) {
+    services.xserver.videoDrivers = [ "modesetting" ];
+
+    # Select VA-API driver based on GPU generation:
+    # - Broadwell+: intel-media-driver (iHD)
+    # - Older: intel-vaapi-driver (i965)
+    hardware.graphics.extraPackages =
+      with pkgs;
+      if isBroadwellOrNewer then
+        [ intel-media-driver ]
+        ++ lib.optionals isXeGraphics [
+          vpl-gpu-rt
+          intel-compute-runtime
+        ]
+        ++ lib.optionals (isBroadwellOrNewer && !isXeGraphics) [
+          intel-compute-runtime-legacy1
+        ]
+      else
+        [ intel-vaapi-driver ];
+
+    # Tell libva which driver to use
+    environment.sessionVariables = {
+      LIBVA_DRIVER_NAME =
+        if cfg.driver == "auto" then if isBroadwellOrNewer then "iHD" else "i965" else cfg.driver;
+    };
+
+    # Enable GuC/HuC firmware submission for Skylake+ GPUs
+    boot.kernelParams = lib.optionals (cfg.guc != "disable" && hasGuC) [
+      "i915.enable_guc=${gucValue}"
+    ];
+
+    # Intel GPU firmware (GuC/HuC) is part of linux-firmware
+    hardware.firmware = [ pkgs.linux-firmware ];
+  };
+}
diff --git a/nixos/modules/hardware/facter/lib.nix b/nixos/modules/hardware/facter/lib.nix
index db9f70b71b76..721915f8ac3f 100644
--- a/nixos/modules/hardware/facter/lib.nix
+++ b/nixos/modules/hardware/facter/lib.nix
@@ -7,6 +7,7 @@ let
   inherit (lib) assertMsg;
 
   # Query if a facter report contains a CPU with the given vendor name
+  # Asserts if hardware/cpu data is missing (use only when data is guaranteed)
   hasCpu =
     name:
     {
@@ -27,6 +28,26 @@ let
       vendor_name == name
     ) cpus;
 
+  # Query if a facter report contains an Intel CPU with model >= threshold
+  # Returns false if no CPU info available (graceful degradation)
+  hasIntelCpuModelAtLeast =
+    minModel:
+    {
+      hardware ? { },
+      ...
+    }:
+    let
+      cpus = hardware.cpu or [ ];
+    in
+    builtins.any (
+      {
+        vendor_name ? null,
+        model ? 0,
+        ...
+      }:
+      vendor_name == "GenuineIntel" && model >= minModel
+    ) cpus;
+
   # Extract all driver_modules from a list of hardware entries
   collectDrivers = list: lib.foldl' (lst: value: lst ++ value.driver_modules or [ ]) [ ] list;
 
@@ -49,6 +70,7 @@ in
 {
   inherit
     hasCpu
+    hasIntelCpuModelAtLeast
     collectDrivers
     toZeroPaddedHex
     ;
