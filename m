From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: remove obsolete config and patches
Date: Sat, 17 Oct 2026 04:37:24 +0000
Message-ID: <575125.patch.3fe146e66071@nixpkgs.nixlore.dev>
In-Reply-To: <575125@nixpkgs.nixlore.dev>
References: <575125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575125/commits/3fe146e660714517997adee5989e71137f3cfd9a
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kernels older than 6.1 were removed in 84787c67d016b16c65f984046fc8993bdc039893
---
 pkgs/os-specific/linux/kernel/build.nix       |  27 +--
 .../linux/kernel/common-config.nix            | 204 +++++++-----------
 .../kernel/randstruct-provide-seed.patch      |  12 --
 3 files changed, 78 insertions(+), 165 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/kernel/randstruct-provide-seed.patch

diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
index 38450fc947aa..7c6992e53ccc 100644
--- a/pkgs/os-specific/linux/kernel/build.nix
+++ b/pkgs/os-specific/linux/kernel/build.nix
@@ -165,8 +165,8 @@ lib.makeOverridable (
         substitutions = { inherit configfile modDirVersion; };
         propagatedNativeBuildInputs = [ xz ];
       } ./setup-module-compression.sh)
+      zstd
     ]
-    ++ optional (lib.versionAtLeast version "5.13") zstd
     ++ optionals withRust [
       rustc-unwrapped
       rust-bindgen-unwrapped
@@ -220,20 +220,9 @@ lib.makeOverridable (
       # kernelPatches can contain config changes and no actual patch
       lib.filter (p: p != null) (map (p: p.patch) kernelPatches)
       # Required for deterministic builds along with some postPatch magic.
-      ++ optional (lib.versionOlder version "5.19") ./randstruct-provide-seed.patch
-      ++ optional (lib.versionAtLeast version "5.19") ./randstruct-provide-seed-5.19.patch
-      # Linux 5.12 marked certain PowerPC-only symbols as GPL, which breaks
-      # OpenZFS; this was fixed in Linux 5.19 so we backport the fix
-      # https://github.com/openzfs/zfs/pull/13367
-      ++
-        optional
-          (
-            lib.versionAtLeast version "5.12" && lib.versionOlder version "5.19" && stdenv.hostPlatform.isPower
-          )
-          (fetchpatch {
-            url = "https://git.kernel.org/pub/scm/linux/kernel/git/powerpc/linux.git/patch/?id=d9e5c3e9e75162f845880535957b7fd0b4637d23";
-            hash = "sha256-bBOyJcP6jUvozFJU0SPTOf3cmnTQ6ZZ4PlHjiniHXLU=";
-          });
+      ++ [
+        ./randstruct-provide-seed-5.19.patch
+      ];
 
     buildFlags = [
       target
@@ -322,8 +311,6 @@ lib.makeOverridable (
       python3Minimal
       kmod
       hexdump
-    ]
-    ++ optionals (lib.versionAtLeast version "5.2") [
       cpio
       pahole
       zlib
@@ -630,12 +617,8 @@ lib.makeOverridable (
       ];
       platforms = platforms.linux;
       badPlatforms =
-        lib.optionals (lib.versionOlder version "4.15") [
-          "riscv32-linux"
-          "riscv64-linux"
-        ]
         # Generic scripts/install.sh is only available on LoongArch64 since 6.16.
-        ++ lib.optional (lib.versionOlder version "6.16") "loongarch64-linux";
+        lib.optional (lib.versionOlder version "6.16") "loongarch64-linux";
       timeout = 14400; # 4 hours
       identifiers.cpeParts = {
         part = "o";
diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 2ce7f84dcc0f..f38e3dfd0d70 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -68,17 +68,14 @@ let
     debug = {
       # Necessary for BTF and crashkernel
       DEBUG_INFO = yes;
-      DEBUG_INFO_DWARF_TOOLCHAIN_DEFAULT = whenAtLeast "5.18" yes;
-      # Reduced debug info conflict with BTF and have been enabled in
-      # aarch64 defconfig since 5.13
-      DEBUG_INFO_REDUCED = whenAtLeast "5.13" (option no);
-      # Intermittently breaks on 5.10 for unknown reasons.
-      # https://lore.kernel.org/r/6dd6eef7-15cb-00a3-c216-d6eaaa5cbf54@est.tech
-      DEBUG_INFO_BTF = whenAtLeast "5.11" (option yes);
+      DEBUG_INFO_DWARF_TOOLCHAIN_DEFAULT = yes;
+      # Reduced debug info conflict with BTF
+      DEBUG_INFO_REDUCED = option no;
+      DEBUG_INFO_BTF = option yes;
       # Allow loading modules with mismatched BTFs
       # FIXME: figure out how to actually make BTFs reproducible instead
       # See https://github.com/NixOS/nixpkgs/pull/181456 for details.
-      MODULE_ALLOW_BTF_MISMATCH = whenAtLeast "5.18" (option yes);
+      MODULE_ALLOW_BTF_MISMATCH = option yes;
       BPF_LSM = option yes;
       DEBUG_KERNEL = yes;
       DEBUG_DEVRES = no;
@@ -109,7 +106,7 @@ let
       NETCONSOLE_DYNAMIC = yes;
 
       # Export known printks in debugfs
-      PRINTK_INDEX = whenAtLeast "5.15" yes;
+      PRINTK_INDEX = yes;
 
       # Enable crashkernel support
       PROC_VMCORE = yes;
@@ -130,7 +127,7 @@ let
       PM_WAKELOCKS = yes;
       POWERCAP = yes;
       # ACPI Firmware Performance Data Table Support
-      ACPI_FPDT = whenAtLeast "5.12" (option yes);
+      ACPI_FPDT = option yes;
       # ACPI Heterogeneous Memory Attribute Table Support
       ACPI_HMAT = option yes;
       # ACPI Platform Error Interface
@@ -170,7 +167,7 @@ let
 
       # Default SATA link power management to "medium with device initiated PM"
       # for some extra power savings.
-      SATA_MOBILE_LPM_POLICY = whenAtLeast "5.18" (freeform "3");
+      SATA_MOBILE_LPM_POLICY = freeform "3";
 
       # GPIO power management
       POWER_RESET_GPIO = option yes;
@@ -184,7 +181,7 @@ let
       INTEL_RAPL = module;
       X86_INTEL_LPSS = yes;
       X86_INTEL_PSTATE = yes;
-      X86_AMD_PSTATE = whenAtLeast "5.17" yes;
+      X86_AMD_PSTATE = yes;
       AMD_PMF_UTIL_SUPPORT = whenAtLeast "7.3" yes;
       # Intel DPTF (Dynamic Platform and Thermal Framework) Support
       ACPI_DPTF = yes;
@@ -203,11 +200,10 @@ let
       CHT_WC_PMIC_OPREGION = yes;
       INTEL_SOC_PMIC_CHTDC_TI = yes;
       CHT_DC_TI_PMIC_OPREGION = yes;
-      MFD_TPS68470 = whenOlder "5.13" yes;
       TPS68470_PMIC_OPREGION = yes;
 
       # Enable Intel thermal hardware feedback
-      INTEL_HFI_THERMAL = whenAtLeast "5.18" yes;
+      INTEL_HFI_THERMAL = yes;
     };
 
     external-firmware = {
@@ -228,13 +224,13 @@ let
     };
 
     memory = {
-      DAMON = whenAtLeast "5.15" yes;
-      DAMON_VADDR = whenAtLeast "5.15" yes;
-      DAMON_PADDR = whenAtLeast "5.16" yes;
-      DAMON_SYSFS = whenAtLeast "5.18" yes;
-      DAMON_DBGFS = whenBetween "5.15" "6.9" yes;
-      DAMON_RECLAIM = whenAtLeast "5.16" yes;
-      DAMON_LRU_SORT = whenAtLeast "6.0" yes;
+      DAMON = yes;
+      DAMON_VADDR = yes;
+      DAMON_PADDR = yes;
+      DAMON_SYSFS = yes;
+      DAMON_DBGFS = whenOlder "6.9" yes;
+      DAMON_RECLAIM = yes;
+      DAMON_LRU_SORT = yes;
       DAMON_STAT = whenAtLeast "6.17" yes;
       DAMON_STAT_ENABLED_DEFAULT = whenAtLeast "6.17" no;
       # Support recovering from memory failures on systems with ECC and MCA recovery.
@@ -251,7 +247,7 @@ let
     };
 
     iommu = lib.optionalAttrs stdenv.hostPlatform.isAarch64 {
-      ARM_SMMU_V3_SVA = whenAtLeast "5.9" yes;
+      ARM_SMMU_V3_SVA = yes;
     };
 
     memtest = {
@@ -361,7 +357,7 @@ let
       NETFILTER_NETLINK_GLUE_CT = yes;
       NF_TABLES_INET = yes;
       NF_TABLES_NETDEV = yes;
-      NFT_REJECT_NETDEV = whenAtLeast "5.11" module;
+      NFT_REJECT_NETDEV = module;
 
       # IP: Netfilter Configuration
       NF_TABLES_IPV4 = yes;
@@ -372,7 +368,7 @@ let
       NF_TABLES_BRIDGE = module;
       # Expose some debug info
       NF_CONNTRACK_PROCFS = yes;
-      NF_FLOW_TABLE_PROCFS = whenAtLeast "6.0" yes;
+      NF_FLOW_TABLE_PROCFS = yes;
 
       # needed for `dropwatch`
       # Builtin-only since https://github.com/torvalds/linux/commit/f4b6bcc7002f0e3a3428bac33cf1945abff95450
@@ -419,7 +415,7 @@ let
       # Not enabled by default, hides modules behind it
       NET_VENDOR_MEDIATEK = yes;
       # Enable SoC interface for MT7915 module, required for MT798X.
-      MT7986_WMAC = whenBetween "5.18" "6.6" yes;
+      MT7986_WMAC = whenOlder "6.6" yes;
       MT798X_WMAC = whenAtLeast "6.6" yes;
     };
 
@@ -477,8 +473,6 @@ let
       FRAMEBUFFER_CONSOLE_ROTATION = yes;
       FRAMEBUFFER_CONSOLE_DETECT_PRIMARY = yes;
       FB_GEODE = lib.mkIf (stdenv.hostPlatform.system == "i686-linux") yes;
-      # Use simplefb on older kernels where we don't have simpledrm (enabled below)
-      FB_SIMPLE = whenOlder "5.15" yes;
       DRM_FBDEV_EMULATION = yes;
     };
 
@@ -516,17 +510,13 @@ let
         NOUVEAU_LEGACY_CTX_SUPPORT = whenOlder "6.3" no;
 
         # Enable simpledrm and use it for generic framebuffer
-        # Technically added in 5.14, but adding more complex configuration is not worth it
-        DRM_SIMPLEDRM = whenAtLeast "5.15" yes;
-        SYSFB_SIMPLEFB = whenAtLeast "5.15" yes;
+        DRM_SIMPLEDRM = yes;
+        SYSFB_SIMPLEFB = yes;
 
         # Allow specifying custom EDID on the kernel command line
         DRM_LOAD_EDID_FIRMWARE = yes;
         VGA_SWITCHEROO = lib.mkIf stdenv.hostPlatform.isx86 yes; # Hybrid graphics support
-        DRM_GMA500 = lib.mkIf stdenv.hostPlatform.isx86 (whenAtLeast "5.12" module);
-        DRM_GMA600 = lib.mkIf stdenv.hostPlatform.isx86 (whenOlder "5.13" yes);
-        DRM_GMA3600 = lib.mkIf stdenv.hostPlatform.isx86 (whenOlder "5.12" yes);
-        DRM_VMWGFX_FBCON = lib.mkIf stdenv.hostPlatform.isx86 (whenOlder "6.1" yes);
+        DRM_GMA500 = lib.mkIf stdenv.hostPlatform.isx86 module;
         # (experimental) amdgpu support for verde and newer chipsets
         DRM_AMDGPU_SI = yes;
         # (stable) amdgpu support for bonaire and newer chipsets
@@ -535,10 +525,7 @@ let
         DRM_DP_AUX_CHARDEV = whenOlder "6.10" yes;
         DRM_DISPLAY_DP_AUX_CHARDEV = whenAtLeast "6.10" yes;
         # amdgpu display core (DC) support
-        DRM_AMD_DC_DCN3_0 = lib.mkIf (with stdenv.hostPlatform; isx86) (whenOlder "5.11" yes);
-        DRM_AMD_DC_DCN = lib.mkIf (with stdenv.hostPlatform; isx86 || isPower64) (
-          whenBetween "5.11" "6.4" yes
-        );
+        DRM_AMD_DC_DCN = lib.mkIf (with stdenv.hostPlatform; isx86 || isPower64) (whenOlder "6.4" yes);
         # Not available when using clang
         # See: https://github.com/torvalds/linux/blob/172a9d94339cea832d89630b89d314e41d622bd8/drivers/gpu/drm/amd/display/Kconfig#L14
         DRM_AMD_DC_FP = lib.mkIf (!stdenv.cc.isClang) (whenAtLeast "6.4" yes);
@@ -551,7 +538,7 @@ let
         # Enable AMD secure display when available
         DRM_AMD_SECURE_DISPLAY = lib.mkIf (
           with stdenv.hostPlatform;
-          (lib.versionAtLeast version "5.13" && (isx86 || isPower64))
+          (isx86 || isPower64)
           || (lib.versionAtLeast version "6.2" && isAarch64 && !stdenv.cc.isClang)
           || (lib.versionAtLeast version "6.5" && isLoongArch64 && !stdenv.cc.isClang)
           || (lib.versionAtLeast version "6.10" && isRiscV64 && !stdenv.cc.isClang)
@@ -585,9 +572,9 @@ let
             # Enable Hyper-V guest stuff
             HYPERV = whenAtLeast "6.18" yes;
             # Enable Hyper-V Synthetic DRM Driver
-            DRM_HYPERV = whenAtLeast "5.14" module;
+            DRM_HYPERV = module;
             # And disable the legacy framebuffer driver when we have the new one
-            FB_HYPERV = whenBetween "5.14" "7.0" no;
+            FB_HYPERV = whenOlder "7.0" no;
           }
       // lib.optionalAttrs (stdenv.hostPlatform.system == "x86_64-linux") {
         # Intel GVT-g graphics virtualization supports 64-bit only
@@ -641,33 +628,22 @@ let
     // lib.optionalAttrs (stdenv.hostPlatform.system == "x86_64-linux") {
       SND_SOC_INTEL_SOUNDWIRE_SOF_MACH = module;
       SND_SOC_INTEL_USER_FRIENDLY_LONG_NAMES = yes; # dep of SOF_MACH
-      SND_SOC_SOF_INTEL_SOUNDWIRE_LINK = whenOlder "5.11" yes; # dep of SOF_MACH
       SND_SOC_SOF_TOPLEVEL = yes;
       SND_SOC_SOF_ACPI = module;
       SND_SOC_SOF_PCI = module;
-      SND_SOC_SOF_APOLLOLAKE = whenAtLeast "5.12" module;
-      SND_SOC_SOF_APOLLOLAKE_SUPPORT = whenOlder "5.12" yes;
-      SND_SOC_SOF_CANNONLAKE = whenAtLeast "5.12" module;
-      SND_SOC_SOF_CANNONLAKE_SUPPORT = whenOlder "5.12" yes;
-      SND_SOC_SOF_COFFEELAKE = whenAtLeast "5.12" module;
-      SND_SOC_SOF_COFFEELAKE_SUPPORT = whenOlder "5.12" yes;
-      SND_SOC_SOF_COMETLAKE = whenAtLeast "5.12" module;
-      SND_SOC_SOF_COMETLAKE_LP_SUPPORT = whenOlder "5.12" yes;
-      SND_SOC_SOF_ELKHARTLAKE = whenAtLeast "5.12" module;
-      SND_SOC_SOF_ELKHARTLAKE_SUPPORT = whenOlder "5.12" yes;
-      SND_SOC_SOF_GEMINILAKE = whenAtLeast "5.12" module;
-      SND_SOC_SOF_GEMINILAKE_SUPPORT = whenOlder "5.12" yes;
+      SND_SOC_SOF_APOLLOLAKE = module;
+      SND_SOC_SOF_CANNONLAKE = module;
+      SND_SOC_SOF_COFFEELAKE = module;
+      SND_SOC_SOF_COMETLAKE = module;
+      SND_SOC_SOF_ELKHARTLAKE = module;
+      SND_SOC_SOF_GEMINILAKE = module;
       SND_SOC_SOF_HDA_AUDIO_CODEC = yes;
       SND_SOC_SOF_HDA_LINK = yes;
-      SND_SOC_SOF_ICELAKE = whenAtLeast "5.12" module;
-      SND_SOC_SOF_ICELAKE_SUPPORT = whenOlder "5.12" yes;
+      SND_SOC_SOF_ICELAKE = module;
       SND_SOC_SOF_INTEL_TOPLEVEL = yes;
-      SND_SOC_SOF_JASPERLAKE = whenAtLeast "5.12" module;
-      SND_SOC_SOF_JASPERLAKE_SUPPORT = whenOlder "5.12" yes;
-      SND_SOC_SOF_MERRIFIELD = whenAtLeast "5.12" module;
-      SND_SOC_SOF_MERRIFIELD_SUPPORT = whenOlder "5.12" yes;
-      SND_SOC_SOF_TIGERLAKE = whenAtLeast "5.12" module;
-      SND_SOC_SOF_TIGERLAKE_SUPPORT = whenOlder "5.12" yes;
+      SND_SOC_SOF_JASPERLAKE = module;
+      SND_SOC_SOF_MERRIFIELD = module;
+      SND_SOC_SOF_TIGERLAKE = module;
     };
 
     usb = {
@@ -720,11 +696,11 @@ let
       EXT4_FS_POSIX_ACL = yes;
       EXT4_FS_SECURITY = yes;
 
-      NTFS_FS = whenBetween "5.15" "6.5" no;
+      NTFS_FS = whenOlder "6.5" no;
       NTFS_FS_POSIX_ACL = whenAtLeast "7.1" yes;
       NTFS_FS_WOF_COMPRESSION = whenAtLeast "7.3" yes;
-      NTFS3_LZX_XPRESS = whenAtLeast "5.15" yes;
-      NTFS3_FS_POSIX_ACL = whenAtLeast "5.15" yes;
+      NTFS3_LZX_XPRESS = yes;
+      NTFS3_FS_POSIX_ACL = yes;
 
       REISERFS_FS_XATTR = whenOlder "6.13" (option yes);
       REISERFS_FS_POSIX_ACL = whenOlder "6.13" (option yes);
@@ -770,7 +746,6 @@ let
       CIFS_XATTR = yes;
       CIFS_POSIX = option yes;
       CIFS_FSCACHE = yes;
-      CIFS_WEAK_PW_HASH = whenOlder "5.15" yes;
       CIFS_UPCALL = yes;
       CIFS_DFS_UPCALL = yes;
 
@@ -832,7 +807,7 @@ let
       SECURITY_YAMA = option yes;
       # The goal of Landlock is to enable to restrict ambient rights (e.g. global filesystem access) for a set of processes.
       # This does not have any effect if a program does not support it
-      SECURITY_LANDLOCK = whenAtLeast "5.13" yes;
+      SECURITY_LANDLOCK = yes;
 
       # IPE (Integrity Policy Enforcement) - LSM that can enforce file integrity based on
       # fs-verity measurements or dm-verity. Useful for verified boot and immutable /nix/store.
@@ -840,8 +815,6 @@ let
       IPE_PROP_FS_VERITY = whenAtLeast "6.12" yes;
       IPE_PROP_FS_VERITY_BUILTIN_SIG = whenAtLeast "6.12" yes;
 
-      DEVKMEM = lib.mkIf (!stdenv.hostPlatform.isAarch64) (whenOlder "5.13" no); # Disable /dev/kmem
-
       USER_NS = yes; # Support for user namespaces
 
       SECURITY_APPARMOR = yes;
@@ -904,7 +877,7 @@ let
 
       # Enable KFENCE
       # See: https://docs.kernel.org/dev-tools/kfence.html
-      KFENCE = whenAtLeast "5.12" yes;
+      KFENCE = yes;
 
       # Enable support for page poisoning. Still needs to be enabled on the command line to actually work.
       PAGE_POISONING = yes;
@@ -914,11 +887,11 @@ let
       INIT_ON_ALLOC_DEFAULT_ON = yes;
 
       # Randomize kernel stack offset on syscall entry to make stack address dependent
-      # attacks harder, supported since 5.13.
+      # attacks harder
       # Only default enabled on AArch64 from 7.1 due to perf issues prior to that release
       # that were resolved in "randomize_kstack: Maintain kstack_offset per task"
-      RANDOMIZE_KSTACK_OFFSET_DEFAULT = whenAtLeast (
-        if stdenv.hostPlatform.isAarch64 then "7.1" else "5.13"
+      RANDOMIZE_KSTACK_OFFSET_DEFAULT = lib.mkIf (
+        !(stdenv.hostPlatform.isAarch64 && lib.versionOlder version "7.1")
       ) yes;
 
       # Enable stack smashing protections in schedule()
@@ -931,9 +904,9 @@ let
     }
     // lib.optionalAttrs stdenv.hostPlatform.isx86_64 {
       # Enable Intel SGX
-      X86_SGX = whenAtLeast "5.11" yes;
+      X86_SGX = yes;
       # Allow KVM guests to load SGX enclaves
-      X86_SGX_KVM = whenAtLeast "5.13" yes;
+      X86_SGX_KVM = yes;
 
       # AMD Cryptographic Coprocessor (CCP)
       CRYPTO_DEV_CCP = yes;
@@ -942,16 +915,16 @@ let
       # AMD SEV and AMD SEV-SE
       KVM_AMD_SEV = yes;
       # AMD SEV-SNP
-      SEV_GUEST = whenAtLeast "5.19" module;
+      SEV_GUEST = module;
       # Shadow stacks
       X86_USER_SHADOW_STACK = whenAtLeast "6.6" yes;
 
       # Enable support for Intel Trust Domain Extensions (TDX)
-      INTEL_TDX_GUEST = whenAtLeast "5.19" yes;
+      INTEL_TDX_GUEST = yes;
       TDX_GUEST_DRIVER = whenAtLeast "6.2" module;
 
       # Mitigate straight line speculation at the cost of some file size
-      SLS = whenBetween "5.17" "6.9" yes;
+      SLS = whenOlder "6.9" yes;
       MITIGATION_SLS = whenAtLeast "6.9" yes;
 
       DEFAULT_MMAP_MIN_ADDR = freeform "65536";
@@ -968,7 +941,6 @@ let
       # https://lwn.net/Articles/682582/
       # https://bugzilla.kernel.org/show_bug.cgi?id=12309#c655
       BLK_WBT = yes;
-      BLK_WBT_SQ = whenOlder "5.0" yes; # Removed in 5.0-RC1
       BLK_WBT_MQ = yes;
     };
 
@@ -982,10 +954,8 @@ let
       CGROUP_DMEM = whenAtLeast "6.14" yes;
 
       MEMCG = yes;
-      MEMCG_SWAP = whenOlder "6.1" yes;
 
       BLK_DEV_THROTTLING = yes;
-      CFQ_GROUP_IOSCHED = whenOlder "5.0" yes; # Removed in 5.0-RC1
       CGROUP_PIDS = yes;
     };
 
@@ -1012,7 +982,6 @@ let
       STACK_TRACER = yes;
       UPROBE_EVENTS = option yes;
       BPF_SYSCALL = yes;
-      BPF_UNPRIV_DEFAULT_OFF = whenOlder "5.16" yes;
       BPF_EVENTS = yes;
       FUNCTION_PROFILER = yes;
       RING_BUFFER_BENCHMARK = no;
@@ -1021,7 +990,7 @@ let
 
     perf = {
       # enable AMD Zen branch sampling if available
-      PERF_EVENTS_AMD_BRS = whenAtLeast "5.19" (option yes);
+      PERF_EVENTS_AMD_BRS = option yes;
     };
 
     virtualisation = {
@@ -1112,7 +1081,7 @@ let
       ZRAM_BACKEND_LZ4HC = whenAtLeast "6.12" yes;
       ZRAM_BACKEND_LZO = whenAtLeast "6.12" yes;
       ZRAM_BACKEND_ZSTD = whenAtLeast "6.12" yes;
-      ZRAM_DEF_COMP_ZSTD = whenAtLeast "5.11" yes;
+      ZRAM_DEF_COMP_ZSTD = yes;
       ZSWAP = option yes;
       ZSWAP_COMPRESSOR_DEFAULT_ZSTD = lib.mkOptionDefault yes;
       ZPOOL = whenOlder "6.18" yes;
@@ -1180,9 +1149,7 @@ let
         ) yes;
 
         KERNEL_ZSTD = lib.mkIf (
-          with stdenv.hostPlatform;
-          (isMips || isS390 || isx86 || (lib.versionAtLeast version "6.1" && isAarch64 || isLoongArch64))
-          && useZstd
+          with stdenv.hostPlatform; (isMips || isS390 || isx86 || isAarch64 || isLoongArch64) && useZstd
         ) yes;
 
         HID_BATTERY_STRENGTH = yes;
@@ -1203,21 +1170,18 @@ let
         LOGITECH_FF = yes;
         LOGIG940_FF = yes;
         LOGIWHEELS_FF = yes;
-        NINTENDO_FF = whenAtLeast "5.16" yes;
+        NINTENDO_FF = yes;
         NVIDIA_SHIELD_FF = whenAtLeast "6.5" yes;
-        PLAYSTATION_FF = whenAtLeast "5.12" yes;
+        PLAYSTATION_FF = yes;
         SONY_FF = yes;
         SMARTJOYPLUS_FF = yes;
         THRUSTMASTER_FF = yes;
         ZEROPLUS_FF = yes;
 
-        MODULE_COMPRESS = lib.mkMerge [
-          (whenOlder "5.13" yes)
-          (whenAtLeast "6.12" yes)
-        ];
+        MODULE_COMPRESS = whenAtLeast "6.12" yes;
         MODULE_COMPRESS_ALL = whenAtLeast "6.12" yes;
         MODULE_COMPRESS_XZ = yes;
-        MODULE_DECOMPRESS = whenAtLeast "6.0" yes;
+        MODULE_DECOMPRESS = yes;
 
         SYSVIPC = yes; # System-V IPC
 
@@ -1229,10 +1193,7 @@ let
 
         # enable support for device trees and overlays
         OF = option yes;
-        # OF_OVERLAY breaks v5.10 on x86_64, see https://github.com/NixOS/nixpkgs/issues/403985
-        OF_OVERLAY = lib.mkIf (!(lib.versionOlder version "5.15" && stdenv.hostPlatform.isx86_64)) (
-          option yes
-        );
+        OF_OVERLAY = option yes;
 
         # Enable initrd support.
         BLK_DEV_INITRD = yes;
@@ -1290,10 +1251,6 @@ let
         BT_RFCOMM_TTY = option yes; # RFCOMM TTY support
         BT_QCA = module; # enables QCA6390 bluetooth
 
-        # Removed on 5.17 as it was unused
-        # upstream: https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=0a4ee518185e902758191d968600399f3bc2be31
-        CLEANCACHE = whenOlder "5.17" (option yes);
-
         FSCACHE_STATS = yes;
 
         DVB_DYNAMIC_MINORS = option yes; # we use udev
@@ -1307,7 +1264,7 @@ let
         # Generic compression support for EFI payloads
         # Add new platforms only after they have been verified to build and boot.
         # This is unsupported on x86 due to a custom decompression mechanism.
-        EFI_ZBOOT = lib.mkIf stdenv.hostPlatform.isAarch64 (whenAtLeast "6.1" yes);
+        EFI_ZBOOT = lib.mkIf stdenv.hostPlatform.isAarch64 yes;
 
         CGROUPS = yes; # used by systemd
         FHANDLE = yes; # used by systemd
@@ -1316,9 +1273,6 @@ let
         POSIX_MQUEUE = yes;
         FRONTSWAP = whenOlder "6.6" yes;
         FUSION = yes; # Fusion MPT device support
-        IDE = lib.mkIf (with stdenv.hostPlatform; isAarch32 || isM68k || isMips || isPower || isx86) (
-          whenOlder "5.14" no
-        ); # deprecated IDE support, removed in 5.14
         IDLE_PAGE_TRACKING = yes;
 
         JOYSTICK_XPAD_FF = option yes; # X-Box gamepad rumble support
@@ -1346,7 +1300,7 @@ let
         NVME_MULTIPATH = yes;
 
         NVME_AUTH = lib.mkMerge [
-          (whenBetween "6.0" "6.7" yes)
+          (whenOlder "6.7" yes)
           (whenAtLeast "6.7" module)
         ];
 
@@ -1355,7 +1309,7 @@ let
 
         NVME_TARGET = module;
         NVME_TARGET_PASSTHRU = yes;
-        NVME_TARGET_AUTH = whenAtLeast "6.0" yes;
+        NVME_TARGET_AUTH = yes;
         NVME_TARGET_TCP_TLS = whenAtLeast "6.7" yes;
 
         PCI_P2PDMA = lib.mkIf (
@@ -1376,7 +1330,7 @@ let
         MTRR_SANITIZER = lib.mkIf stdenv.hostPlatform.isx86 yes;
         NET_FC = yes; # Fibre Channel driver support
         # Needed for touchpads to work on some AMD laptops
-        PINCTRL_AMD = whenAtLeast "5.19" yes;
+        PINCTRL_AMD = yes;
         # GPIO on Intel Bay Trail, for some Chromebook internal eMMC disks
         PINCTRL_BAYTRAIL = lib.mkIf stdenv.hostPlatform.isx86 yes;
         # GPIO for Braswell and Cherryview devices
@@ -1427,7 +1381,7 @@ let
         FW_LOADER_USER_HELPER_FALLBACK = option no;
 
         FW_LOADER_COMPRESS = yes;
-        FW_LOADER_COMPRESS_ZSTD = whenAtLeast "5.19" yes;
+        FW_LOADER_COMPRESS_ZSTD = yes;
 
         HOTPLUG_PCI_ACPI = yes; # PCI hotplug using ACPI
         HOTPLUG_PCI_PCIE = yes; # PCI-Expresscard hotplug support
@@ -1473,31 +1427,21 @@ let
         PREEMPT_VOLUNTARY = whenOlder "6.18" yes;
 
         X86_AMD_PLATFORM_DEVICE = lib.mkIf stdenv.hostPlatform.isx86 yes;
-        X86_PLATFORM_DRIVERS_DELL = lib.mkIf stdenv.hostPlatform.isx86 (whenAtLeast "5.12" yes);
-        X86_PLATFORM_DRIVERS_HP = lib.mkIf stdenv.hostPlatform.isx86 (whenAtLeast "6.1" yes);
+        X86_PLATFORM_DRIVERS_DELL = lib.mkIf stdenv.hostPlatform.isx86 yes;
+        X86_PLATFORM_DRIVERS_HP = lib.mkIf stdenv.hostPlatform.isx86 yes;
 
         ARM64_PMEM = lib.mkIf stdenv.hostPlatform.isAarch64 yes;
 
         LIRC = yes;
 
-        SCHED_CORE = whenAtLeast "5.14" yes;
+        SCHED_CORE = yes;
         SCHED_CLASS_EXT = whenAtLeast "6.12" (whenPlatformHasEBPFJit yes);
 
-        LRU_GEN = whenAtLeast "6.1" yes;
-        LRU_GEN_ENABLED = whenAtLeast "6.1" yes;
+        LRU_GEN = yes;
+        LRU_GEN_ENABLED = yes;
 
-        FSL_MC_UAPI_SUPPORT = lib.mkIf (stdenv.hostPlatform.system == "aarch64-linux") (
-          whenAtLeast "5.12" yes
-        );
+        FSL_MC_UAPI_SUPPORT = lib.mkIf (stdenv.hostPlatform.system == "aarch64-linux") yes;
 
-        ASHMEM = {
-          optional = true;
-          tristate = whenBetween "5.0" "5.18" "y";
-        };
-        ANDROID = {
-          optional = true;
-          tristate = whenBetween "5.0" "5.19" "y";
-        };
         ANDROID_BINDER_IPC = {
           optional = true;
           tristate = "y";
@@ -1519,7 +1463,7 @@ let
         LEGACY_TIOCSTI = whenAtLeast "6.2" no;
 
         # Fresh toolchains frequently break -Werror build for minor issues.
-        WERROR = whenAtLeast "5.15" no;
+        WERROR = no;
 
         # > CONFIG_KUNIT should not be enabled in a production environment. Enabling KUnit disables Kernel Address-Space Layout Randomization (KASLR), and tests may affect the state of the kernel in ways not suitable for production.
         # https://www.kernel.org/doc/html/latest/dev-tools/kunit/start.html
@@ -1601,7 +1545,7 @@ let
 
             # Add debug interfaces for CMA
             CMA_DEBUGFS = yes;
-            CMA_SYSFS = whenAtLeast "5.13" yes;
+            CMA_SYSFS = yes;
 
             # https://docs.kernel.org/arch/arm/mem_alignment.html
             # tldr:
@@ -1624,9 +1568,7 @@ let
             #  This minimizes the potential for aarch32 userspace to behave
             #  differently when run under aarch64 kernels compared to when
             #  it is run under an aarch32 kernel.
-            COMPAT_ALIGNMENT_FIXUPS = lib.mkIf (stdenv.hostPlatform.system == "aarch64-linux") (
-              whenAtLeast "6.1" yes
-            );
+            COMPAT_ALIGNMENT_FIXUPS = lib.mkIf (stdenv.hostPlatform.system == "aarch64-linux") yes;
 
             # requirement for CP15_BARRIER_EMULATION
             ARMV8_DEPRECATED = lib.mkIf (stdenv.hostPlatform.system == "aarch64-linux") yes;
diff --git a/pkgs/os-specific/linux/kernel/randstruct-provide-seed.patch b/pkgs/os-specific/linux/kernel/randstruct-provide-seed.patch
deleted file mode 100644
index 1328b9cee3c9..000000000000
--- a/pkgs/os-specific/linux/kernel/randstruct-provide-seed.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff -ru a/scripts/gcc-plugins/gen-random-seed.sh b/scripts/gcc-plugins/gen-random-seed.sh
---- a/scripts/gcc-plugins/gen-random-seed.sh	2019-01-11 11:50:29.228258920 +0100
-+++ b/scripts/gcc-plugins/gen-random-seed.sh	2019-01-11 12:18:33.555902720 +0100
-@@ -2,7 +2,7 @@
- # SPDX-License-Identifier: GPL-2.0
- 
- if [ ! -f "$1" ]; then
--	SEED=`od -A n -t x8 -N 32 /dev/urandom | tr -d ' \n'`
-+	SEED="NIXOS_RANDSTRUCT_SEED"
- 	echo "const char *randstruct_seed = \"$SEED\";" > "$1"
- 	HASH=`echo -n "$SEED" | sha256sum | cut -d" " -f1 | tr -d ' \n'`
- 	echo "#define RANDSTRUCT_HASHED_SEED \"$HASH\"" > "$2"
