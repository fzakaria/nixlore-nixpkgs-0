From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildUBoot: switch to using lib.extendMkDerivation
Date: Sat, 16 Aug 2025 03:54:15 +0000
Message-ID: <434135.patch.a42e32836922@nixpkgs.nixlore.dev>
In-Reply-To: <434135@nixpkgs.nixlore.dev>
References: <434135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434135/commits/a42e328369229db913def76fd3a94b54c8af5196
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By switching to `lib.extendMkDerivation`, users can use the "finalAttrs"
style when constructing their uboot builds. In addition, move buildUBoot
to its own callPackage'd file, which allows for all arguments used to
construct `buildUBoot` to be easily overridable. This was previously
difficult and cumbersome to do due to the buildUBoot enclosing the
function arguments in `pkgs/misc/uboot/default.nix`, but not being
available on the package-set to override said arguments.
---
 pkgs/misc/uboot/build-uboot.nix | 156 ++++++++++++++++++
 pkgs/misc/uboot/default.nix     | 276 ++++++++------------------------
 pkgs/top-level/all-packages.nix |   3 +-
 3 files changed, 229 insertions(+), 206 deletions(-)
 create mode 100644 pkgs/misc/uboot/build-uboot.nix

diff --git a/pkgs/misc/uboot/build-uboot.nix b/pkgs/misc/uboot/build-uboot.nix
new file mode 100644
index 000000000000..7b10b4e589e3
--- /dev/null
+++ b/pkgs/misc/uboot/build-uboot.nix
@@ -0,0 +1,156 @@
+{
+  bc,
+  bison,
+  buildPackages,
+  darwin,
+  fetchurl,
+  flex,
+  gnutls,
+  installShellFiles,
+  lib,
+  libuuid,
+  ncurses,
+  openssl,
+  perl,
+  python3,
+  stdenv,
+  swig,
+  which,
+}:
+
+let
+  # Dependencies for the tools need to be included as either native or cross,
+  # depending on which we're building
+  toolsDeps = [
+    ncurses # tools/kwboot
+    libuuid # tools/mkeficapsule
+    gnutls # tools/mkeficapsule
+    openssl # tools/mkimage and tools/env/fw_printenv
+  ];
+in
+lib.extendMkDerivation {
+  constructDrv = stdenv.mkDerivation;
+
+  excludeDrvArgNames = [
+    "extraMeta"
+    "pythonScriptsToInstall"
+  ];
+
+  extendDrvArgs =
+    finalAttrs:
+    {
+      crossTools ? false,
+      defconfig,
+      extraConfig ? "",
+      filesToInstall,
+      installDir ? "$out",
+      pythonScriptsToInstall ? { },
+      ...
+    }@args:
+    {
+      pname = "uboot-${defconfig}";
+
+      version = args.version or "2025.07";
+      src = args.src or fetchurl {
+        url = "https://ftp.denx.de/pub/u-boot/u-boot-${finalAttrs.version}.tar.bz2";
+        hash = "sha256-D5M/bFpCaJW/MG6T5qxTxghw5LVM2lbZUhG+yZ5jvsc=";
+      };
+
+      patches =
+        (args.patches or [ ])
+        ++ (lib.warnIf (args ? extraPatches)
+          "buildUBoot now accepts `patches`, please switch from using `extraPatches` to `patches`"
+          args.extraPatches or [ ]
+        );
+
+      postPatch = ''
+        ${lib.concatMapStrings (script: ''
+          substituteInPlace ${script} \
+            --replace-fail "#!/usr/bin/env python3" "#!${pythonScriptsToInstall.${script}}/bin/python3"
+        '') (builtins.attrNames pythonScriptsToInstall)}
+        patchShebangs tools
+        patchShebangs scripts
+      '';
+
+      nativeBuildInputs = [
+        ncurses # tools/kwboot
+        bc
+        bison
+        flex
+        installShellFiles
+        (python3.pythonOnBuildForHost.withPackages (p: [
+          p.libfdt
+          p.setuptools # for pkg_resources
+          p.pyelftools
+        ]))
+        swig
+        which # for scripts/dtc-version.sh
+        perl # for old build (secureboot)
+      ]
+      ++ lib.optionals (!crossTools) toolsDeps
+      ++ lib.optionals stdenv.buildPlatform.isDarwin [ darwin.DarwinTools ]; # sw_vers command is needed on darwin
+      depsBuildBuild = [ buildPackages.gccStdenv.cc ]; # gccStdenv is needed for Darwin buildPlatform
+      buildInputs = lib.optionals crossTools toolsDeps;
+
+      hardeningDisable = [ "all" ];
+
+      enableParallelBuilding = true;
+
+      makeFlags = [
+        "DTC=${lib.getExe buildPackages.dtc}"
+        "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
+        "HOSTCFLAGS=-fcommon"
+      ]
+      ++ (args.makeFlags or [ ])
+      ++ (lib.warnIf (args ? extraMakeFlags)
+        "buildUBoot now accepts `makeFlags`, please switch from using `extraMakeFlags` to `makeFlags`"
+        args.extraMakeFlags or [ ]
+      );
+
+      inherit extraConfig;
+      passAsFile = [ "extraConfig" ];
+
+      configurePhase = ''
+        runHook preConfigure
+
+        make -j$NIX_BUILD_CORES ${defconfig}
+
+        cat $extraConfigPath >> .config
+
+        runHook postConfigure
+      '';
+
+      installPhase = ''
+        runHook preInstall
+
+        mkdir -p ${installDir}
+        cp ${
+          lib.concatStringsSep " " (filesToInstall ++ builtins.attrNames pythonScriptsToInstall)
+        } ${installDir}
+
+        mkdir -p "$out/nix-support"
+        ${lib.concatMapStrings (file: ''
+          echo "file binary-dist ${installDir}/${builtins.baseNameOf file}" >> "$out/nix-support/hydra-build-products"
+        '') (filesToInstall ++ builtins.attrNames pythonScriptsToInstall)}
+
+        runHook postInstall
+      '';
+
+      dontStrip = true;
+
+      meta = {
+        homepage = "https://www.denx.de/wiki/U-Boot/";
+        description = "Boot loader for embedded systems";
+        license = lib.licenses.gpl2Plus;
+        maintainers = with lib.maintainers; [
+          dezgeg
+          lopsided98
+        ];
+      }
+      // (args.meta or { })
+      // (lib.warnIf (args ? extraMeta)
+        "buildUBoot now accepts `meta`, please switch from using `extraMeta` to `meta`"
+        args.extraMeta or { }
+      );
+    };
+}
diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 4c522d156c41..3ad60b5c2f0b 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -3,6 +3,7 @@
   lib,
   bc,
   bison,
+  buildUBoot,
   dtc,
   fetchFromGitHub,
   fetchpatch,
@@ -30,152 +31,17 @@
   opensbi,
   buildPackages,
   darwin,
-}@pkgs:
-
-let
-  defaultVersion = "2025.07";
-  defaultSrc = fetchurl {
-    url = "https://ftp.denx.de/pub/u-boot/u-boot-${defaultVersion}.tar.bz2";
-    hash = "sha256-D5M/bFpCaJW/MG6T5qxTxghw5LVM2lbZUhG+yZ5jvsc=";
-  };
-
-  # Dependencies for the tools need to be included as either native or cross,
-  # depending on which we're building
-  toolsDeps = [
-    ncurses # tools/kwboot
-    libuuid # tools/mkeficapsule
-    gnutls # tools/mkeficapsule
-    openssl # tools/mkimage and tools/env/fw_printenv
-  ];
-
-  buildUBoot = lib.makeOverridable (
-    {
-      version ? null,
-      src ? null,
-      filesToInstall,
-      pythonScriptsToInstall ? { },
-      installDir ? "$out",
-      defconfig,
-      extraConfig ? "",
-      extraPatches ? [ ],
-      extraMakeFlags ? [ ],
-      extraMeta ? { },
-      crossTools ? false,
-      stdenv ? pkgs.stdenv,
-      ...
-    }@args:
-    stdenv.mkDerivation (
-      {
-        pname = "uboot-${defconfig}";
-
-        version = if src == null then defaultVersion else version;
-
-        src = if src == null then defaultSrc else src;
-
-        patches = extraPatches;
-
-        postPatch = ''
-          ${lib.concatMapStrings (script: ''
-            substituteInPlace ${script} \
-            --replace "#!/usr/bin/env python3" "#!${pythonScriptsToInstall.${script}}/bin/python3"
-          '') (builtins.attrNames pythonScriptsToInstall)}
-          patchShebangs tools
-          patchShebangs scripts
-        '';
-
-        nativeBuildInputs = [
-          ncurses # tools/kwboot
-          bc
-          bison
-          flex
-          installShellFiles
-          (buildPackages.python3.withPackages (p: [
-            p.libfdt
-            p.setuptools # for pkg_resources
-            p.pyelftools
-          ]))
-          swig
-          which # for scripts/dtc-version.sh
-          perl # for oid build (secureboot)
-        ]
-        ++ lib.optionals (!crossTools) toolsDeps
-        ++ lib.optionals stdenv.buildPlatform.isDarwin [ darwin.DarwinTools ]; # sw_vers command is needed on darwin
-        depsBuildBuild = [ buildPackages.gccStdenv.cc ]; # gccStdenv is needed for Darwin buildPlatform
-        buildInputs = lib.optionals crossTools toolsDeps;
-
-        hardeningDisable = [ "all" ];
-
-        enableParallelBuilding = true;
-
-        makeFlags = [
-          "DTC=${lib.getExe buildPackages.dtc}"
-          "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
-          "HOSTCFLAGS=-fcommon"
-        ]
-        ++ extraMakeFlags;
-
-        passAsFile = [ "extraConfig" ];
-
-        configurePhase = ''
-          runHook preConfigure
-
-          make -j$NIX_BUILD_CORES ${defconfig}
-
-          cat $extraConfigPath >> .config
-
-          runHook postConfigure
-        '';
-
-        installPhase = ''
-          runHook preInstall
-
-          mkdir -p ${installDir}
-          cp ${
-            lib.concatStringsSep " " (filesToInstall ++ builtins.attrNames pythonScriptsToInstall)
-          } ${installDir}
-
-          mkdir -p "$out/nix-support"
-          ${lib.concatMapStrings (file: ''
-            echo "file binary-dist ${installDir}/${builtins.baseNameOf file}" >> "$out/nix-support/hydra-build-products"
-          '') (filesToInstall ++ builtins.attrNames pythonScriptsToInstall)}
-
-          runHook postInstall
-        '';
-
-        dontStrip = true;
-
-        meta =
-          with lib;
-          {
-            homepage = "https://www.denx.de/wiki/U-Boot/";
-            description = "Boot loader for embedded systems";
-            license = licenses.gpl2Plus;
-            maintainers = with maintainers; [
-              dezgeg
-              lopsided98
-            ];
-          }
-          // extraMeta;
-      }
-      // removeAttrs args [
-        "extraMeta"
-        "pythonScriptsToInstall"
-      ]
-    )
-  );
-in
+}:
 {
-  inherit buildUBoot;
-
   ubootTools = buildUBoot {
     defconfig = "tools-only_defconfig";
     installDir = "$out/bin";
     hardeningDisable = [ ];
     dontStrip = false;
-    extraMeta.platforms = lib.platforms.linux;
+    meta.platforms = lib.platforms.linux;
 
     crossTools = true;
-    extraMakeFlags = [
+    makeFlags = [
       "HOST_TOOLS_ALL=y"
       "NO_SDL=1"
       "cross_tools"
@@ -213,19 +79,19 @@ in
 
   ubootA20OlinuxinoLime = buildUBoot {
     defconfig = "A20-OLinuXino-Lime_defconfig";
-    extraMeta.platforms = [ "armv7l-linux" ];
+    meta.platforms = [ "armv7l-linux" ];
     filesToInstall = [ "u-boot-sunxi-with-spl.bin" ];
   };
 
   ubootA20OlinuxinoLime2EMMC = buildUBoot {
     defconfig = "A20-OLinuXino-Lime2-eMMC_defconfig";
-    extraMeta.platforms = [ "armv7l-linux" ];
+    meta.platforms = [ "armv7l-linux" ];
     filesToInstall = [ "u-boot-sunxi-with-spl.bin" ];
   };
 
   ubootAmx335xEVM = buildUBoot {
     defconfig = "am335x_evm_defconfig";
-    extraMeta = {
+    meta = {
       platforms = [ "armv7l-linux" ];
       broken = true; # too big, exceeds memory size
     };
@@ -237,25 +103,25 @@ in
 
   ubootBananaPi = buildUBoot {
     defconfig = "Bananapi_defconfig";
-    extraMeta.platforms = [ "armv7l-linux" ];
+    meta.platforms = [ "armv7l-linux" ];
     filesToInstall = [ "u-boot-sunxi-with-spl.bin" ];
   };
 
   ubootBananaPim2Zero = buildUBoot {
     defconfig = "bananapi_m2_zero_defconfig";
     filesToInstall = [ "u-boot-sunxi-with-spl.bin" ];
-    extraMeta.platforms = [ "armv7l-linux" ];
+    meta.platforms = [ "armv7l-linux" ];
   };
 
   ubootBananaPim3 = buildUBoot {
     defconfig = "Sinovoip_BPI_M3_defconfig";
-    extraMeta.platforms = [ "armv7l-linux" ];
+    meta.platforms = [ "armv7l-linux" ];
     filesToInstall = [ "u-boot-sunxi-with-spl.bin" ];
   };
 
   ubootBananaPim64 = buildUBoot {
     defconfig = "bananapi_m64_defconfig";
-    extraMeta.platforms = [ "aarch64-linux" ];
+    meta.platforms = [ "aarch64-linux" ];
     BL31 = "${armTrustedFirmwareAllwinner}/bl31.bin";
     SCP = "/dev/null";
     filesToInstall = [ "u-boot-sunxi-with-spl.bin" ];
@@ -264,13 +130,13 @@ in
   # http://git.denx.de/?p=u-boot.git;a=blob;f=board/solidrun/clearfog/README;hb=refs/heads/master
   ubootClearfog = buildUBoot {
     defconfig = "clearfog_defconfig";
-    extraMeta.platforms = [ "armv7l-linux" ];
+    meta.platforms = [ "armv7l-linux" ];
     filesToInstall = [ "u-boot-with-spl.kwb" ];
   };
 
   ubootCM3588NAS = buildUBoot {
     defconfig = "cm3588-nas-rk3588_defconfig";
-    extraMeta.platforms = [ "aarch64-linux" ];
+    meta.platforms = [ "aarch64-linux" ];
     BL31 = "${armTrustedFirmwareRK3588}/bl31.elf";
     ROCKCHIP_TPL = rkbin.TPL_RK3588;
     filesToInstall = [
@@ -282,19 +148,19 @@ in
 
   ubootCubieboard2 = buildUBoot {
     defconfig = "Cubieboard2_defconfig";
-    extraMeta.platforms = [ "armv7l-linux" ];
+    meta.platforms = [ "armv7l-linux" ];
     filesToInstall = [ "u-boot-sunxi-with-spl.bin" ];
   };
 
   ubootGuruplug = buildUBoot {
     defconfig = "guruplug_defconfig";
-    extraMeta.platforms = [ "armv5tel-linux" ];
+    meta.platforms = [ "armv5tel-linux" ];
     filesToInstall = [ "u-boot.bin" ];
   };
 
   ubootJetsonTK1 = buildUBoot {
     defconfig = "jetson-tk1_defconfig";
-    extraMeta.platforms = [ "armv7l-linux" ];
+    meta.platforms = [ "armv7l-linux" ];
     filesToInstall = [
       "u-boot"
       "u-boot.dtb"
@@ -323,7 +189,7 @@ in
     in
     buildUBoot {
       defconfig = "libretech-cc_defconfig";
-      extraMeta = {
+      meta = {
         broken = stdenv.buildPlatform.system != "x86_64-linux"; # aml_encrypt_gxl is a x86_64 binary
         platforms = [ "aarch64-linux" ];
       };
@@ -352,7 +218,7 @@ in
       '';
     };
 
-  ubootNanoPCT4 = buildUBoot rec {
+  ubootNanoPCT4 = buildUBoot (finalAttrs: {
     rkbin = fetchFromGitHub {
       owner = "armbian";
       repo = "rkbin";
@@ -362,7 +228,7 @@ in
 
     defconfig = "nanopc-t4-rk3399_defconfig";
 
-    extraMeta = {
+    meta = {
       platforms = [ "aarch64-linux" ];
       license = lib.licenses.unfreeRedistributableFirmware;
     };
@@ -372,14 +238,14 @@ in
       "idbloader.img"
     ];
     postBuild = ''
-      ./tools/mkimage -n rk3399 -T rksd -d ${rkbin}/rk33/rk3399_ddr_800MHz_v1.24.bin idbloader.img
-      cat ${rkbin}/rk33/rk3399_miniloader_v1.19.bin >> idbloader.img
+      ./tools/mkimage -n rk3399 -T rksd -d ${finalAttrs.rkbin}/rk33/rk3399_ddr_800MHz_v1.24.bin idbloader.img
+      cat ${finalAttrs.rkbin}/rk33/rk3399_miniloader_v1.19.bin >> idbloader.img
     '';
-  };
+  });
 
   ubootNanoPCT6 = buildUBoot {
     defconfig = "nanopc-t6-rk3588_defconfig";
-    extraMeta.platforms = [ "aarch64-linux" ];
+    meta.platforms = [ "aarch64-linux" ];
     BL31 = "${armTrustedFirmwareRK3588}/bl31.elf";
     ROCKCHIP_TPL = rkbin.TPL_RK3588;
     filesToInstall = [
@@ -392,7 +258,7 @@ in
 
   ubootNovena = buildUBoot {
     defconfig = "novena_defconfig";
-    extraMeta.platforms = [ "armv7l-linux" ];
+    meta.platforms = [ "armv7l-linux" ];
     filesToInstall = [
       "u-boot-dtb.img"
       "SPL"
@@ -415,7 +281,7 @@ in
     in
     buildUBoot {
       defconfig = "odroid-c2_defconfig";
-      extraMeta.platforms = [ "aarch64-linux" ];
+      meta.platforms = [ "aarch64-linux" ];
       filesToInstall = [
         "u-boot.bin"
         "u-boot.gxbb"
@@ -453,13 +319,13 @@ in
 
   ubootOdroidXU3 = buildUBoot {
     defconfig = "odroid-xu3_defconfig";
-    extraMeta.platforms = [ "armv7l-linux" ];
+    meta.platforms = [ "armv7l-linux" ];
     filesToInstall = [ "u-boot-dtb.bin" ];
   };
 
   ubootOlimexA64Olinuxino = buildUBoot {
     defconfig = "a64-olinuxino-emmc_defconfig";
-    extraMeta.platforms = [ "aarch64-linux" ];
+    meta.platforms = [ "aarch64-linux" ];
     BL31 = "${armTrustedFirmwareAllwinner}/bl31.bin";
     SCP = "/dev/null";
     filesToInstall = [ "u-boot-sunxi-with-spl.bin" ];
@@ -467,7 +333,7 @@ in
 
   ubootOlimexA64Teres1 = buildUBoot {
     defconfig = "teres_i_defconfig";
-    extraMeta.platforms = [ "aarch64-linux" ];
+    meta.platforms = [ "aarch64-linux" ];
     BL31 = "${armTrustedFirmwareAllwinner}/bl31.bin";
     # Using /dev/null here is upstream-specified way that disables the inclusion of crust-firmware as it's not yet packaged and without which the build will fail -- https://docs.u-boot.org/en/latest/board/allwinner/sunxi.html#building-the-crust-management-processor-firmware
     SCP = "/dev/null";
@@ -476,7 +342,7 @@ in
 
   ubootOrangePi5 = buildUBoot {
     defconfig = "orangepi-5-rk3588s_defconfig";
-    extraMeta.platforms = [ "aarch64-linux" ];
+    meta.platforms = [ "aarch64-linux" ];
     BL31 = "${armTrustedFirmwareRK3588}/bl31.elf";
     ROCKCHIP_TPL = rkbin.TPL_RK3588;
     filesToInstall = [
@@ -489,7 +355,7 @@ in
 
   ubootOrangePi5Max = buildUBoot {
     defconfig = "orangepi-5-max-rk3588_defconfig";
-    extraMeta.platforms = [ "aarch64-linux" ];
+    meta.platforms = [ "aarch64-linux" ];
     BL31 = "${armTrustedFirmwareRK3588}/bl31.elf";
     ROCKCHIP_TPL = rkbin.TPL_RK3588;
     filesToInstall = [
@@ -502,7 +368,7 @@ in
 
   ubootOrangePi5Plus = buildUBoot {
     defconfig = "orangepi-5-plus-rk3588_defconfig";
-    extraMeta.platforms = [ "aarch64-linux" ];
+    meta.platforms = [ "aarch64-linux" ];
     BL31 = "${armTrustedFirmwareRK3588}/bl31.elf";
     ROCKCHIP_TPL = rkbin.TPL_RK3588;
     filesToInstall = [
@@ -515,13 +381,13 @@ in
 
   ubootOrangePiPc = buildUBoot {
     defconfig = "orangepi_pc_defconfig";
-    extraMeta.platforms = [ "armv7l-linux" ];
+    meta.platforms = [ "armv7l-linux" ];
     filesToInstall = [ "u-boot-sunxi-with-spl.bin" ];
   };
 
   ubootOrangePiZeroPlus2H5 = buildUBoot {
     defconfig = "orangepi_zero_plus2_defconfig";
-    extraMeta.platforms = [ "aarch64-linux" ];
+    meta.platforms = [ "aarch64-linux" ];
     BL31 = "${armTrustedFirmwareAllwinner}/bl31.bin";
     SCP = "/dev/null";
     filesToInstall = [ "u-boot-sunxi-with-spl.bin" ];
@@ -529,20 +395,20 @@ in
 
   ubootOrangePiZero = buildUBoot {
     defconfig = "orangepi_zero_defconfig";
-    extraMeta.platforms = [ "armv7l-linux" ];
+    meta.platforms = [ "armv7l-linux" ];
     filesToInstall = [ "u-boot-sunxi-with-spl.bin" ];
   };
 
   ubootOrangePiZero2 = buildUBoot {
     defconfig = "orangepi_zero2_defconfig";
-    extraMeta.platforms = [ "aarch64-linux" ];
+    meta.platforms = [ "aarch64-linux" ];
     BL31 = "${armTrustedFirmwareAllwinnerH616}/bl31.bin";
     filesToInstall = [ "u-boot-sunxi-with-spl.bin" ];
   };
 
   ubootOrangePiZero3 = buildUBoot {
     defconfig = "orangepi_zero3_defconfig";
-    extraMeta.platforms = [ "aarch64-linux" ];
+    meta.platforms = [ "aarch64-linux" ];
     # According to https://linux-sunxi.org/H616 the H618 "is a minor update with a larger (1MB) L2 cache" (compared to the H616)
     # but "does require extra support in U-Boot, TF-A and sunxi-fel. Support for that has been merged in mainline releases."
     # But no extra support seems to be in TF-A.
@@ -552,7 +418,7 @@ in
 
   ubootOrangePi3 = buildUBoot {
     defconfig = "orangepi_3_defconfig";
-    extraMeta.platforms = [ "aarch64-linux" ];
+    meta.platforms = [ "aarch64-linux" ];
     BL31 = "${armTrustedFirmwareAllwinnerH6}/bl31.bin";
     SCP = "/dev/null";
     filesToInstall = [ "u-boot-sunxi-with-spl.bin" ];
@@ -560,7 +426,7 @@ in
 
   ubootOrangePi3B = buildUBoot {
     defconfig = "orangepi-3b-rk3566_defconfig";
-    extraMeta.platforms = [ "aarch64-linux" ];
+    meta.platforms = [ "aarch64-linux" ];
     ROCKCHIP_TPL = rkbin.TPL_RK3568;
     BL31 = rkbin.BL31_RK3568;
     filesToInstall = [
@@ -573,13 +439,13 @@ in
 
   ubootPcduino3Nano = buildUBoot {
     defconfig = "Linksprite_pcDuino3_Nano_defconfig";
-    extraMeta.platforms = [ "armv7l-linux" ];
+    meta.platforms = [ "armv7l-linux" ];
     filesToInstall = [ "u-boot-sunxi-with-spl.bin" ];
   };
 
   ubootPine64 = buildUBoot {
     defconfig = "pine64_plus_defconfig";
-    extraMeta.platforms = [ "aarch64-linux" ];
+    meta.platforms = [ "aarch64-linux" ];
     BL31 = "${armTrustedFirmwareAllwinner}/bl31.bin";
     SCP = "/dev/null";
     filesToInstall = [ "u-boot-sunxi-with-spl.bin" ];
@@ -587,7 +453,7 @@ in
 
   ubootPine64LTS = buildUBoot {
     defconfig = "pine64-lts_defconfig";
-    extraMeta.platforms = [ "aarch64-linux" ];
+    meta.platforms = [ "aarch64-linux" ];
     BL31 = "${armTrustedFirmwareAllwinner}/bl31.bin";
     SCP = "/dev/null";
     filesToInstall = [ "u-boot-sunxi-with-spl.bin" ];
@@ -595,7 +461,7 @@ in
 
   ubootPinebook = buildUBoot {
     defconfig = "pinebook_defconfig";
-    extraMeta.platforms = [ "aarch64-linux" ];
+    meta.platforms = [ "aarch64-linux" ];
     BL31 = "${armTrustedFirmwareAllwinner}/bl31.bin";
     SCP = "/dev/null";
     filesToInstall = [ "u-boot-sunxi-with-spl.bin" ];
@@ -603,7 +469,7 @@ in
 
   ubootPinebookPro = buildUBoot {
     defconfig = "pinebook-pro-rk3399_defconfig";
-    extraMeta.platforms = [ "aarch64-linux" ];
+    meta.platforms = [ "aarch64-linux" ];
     BL31 = "${armTrustedFirmwareRK3399}/bl31.elf";
     filesToInstall = [
       "u-boot.itb"
@@ -613,19 +479,19 @@ in
 
   ubootQemuAarch64 = buildUBoot {
     defconfig = "qemu_arm64_defconfig";
-    extraMeta.platforms = [ "aarch64-linux" ];
+    meta.platforms = [ "aarch64-linux" ];
     filesToInstall = [ "u-boot.bin" ];
   };
 
   ubootQemuArm = buildUBoot {
     defconfig = "qemu_arm_defconfig";
-    extraMeta.platforms = [ "armv7l-linux" ];
+    meta.platforms = [ "armv7l-linux" ];
     filesToInstall = [ "u-boot.bin" ];
   };
 
   ubootQemuRiscv64Smode = buildUBoot {
     defconfig = "qemu-riscv64_smode_defconfig";
-    extraMeta.platforms = [ "riscv64-linux" ];
+    meta.platforms = [ "riscv64-linux" ];
     filesToInstall = [ "u-boot.bin" ];
   };
 
@@ -637,7 +503,7 @@ in
       CONFIG_USB_EHCI_GENERIC=y
       CONFIG_USB_XHCI_HCD=y
     '';
-    extraMeta.platforms = [
+    meta.platforms = [
       "i686-linux"
       "x86_64-linux"
     ];
@@ -652,13 +518,13 @@ in
       CONFIG_USB_EHCI_GENERIC=y
       CONFIG_USB_XHCI_HCD=y
     '';
-    extraMeta.platforms = [ "x86_64-linux" ];
+    meta.platforms = [ "x86_64-linux" ];
     filesToInstall = [ "u-boot.rom" ];
   };
 
   ubootQuartz64B = buildUBoot {
     defconfig = "quartz64-b-rk3566_defconfig";
-    extraMeta.platforms = [ "aarch64-linux" ];
+    meta.platforms = [ "aarch64-linux" ];
     BL31 = "${armTrustedFirmwareRK3568}/bl31.elf";
     ROCKCHIP_TPL = rkbin.TPL_RK3566;
     filesToInstall = [
@@ -672,7 +538,7 @@ in
 
   ubootRadxaZero3W = buildUBoot {
     defconfig = "radxa-zero-3-rk3566_defconfig";
-    extraMeta.platforms = [ "aarch64-linux" ];
+    meta.platforms = [ "aarch64-linux" ];
     BL31 = "${armTrustedFirmwareRK3568}/bl31.elf";
     ROCKCHIP_TPL = rkbin.TPL_RK3566;
     filesToInstall = [
@@ -684,49 +550,49 @@ in
 
   ubootRaspberryPi = buildUBoot {
     defconfig = "rpi_defconfig";
-    extraMeta.platforms = [ "armv6l-linux" ];
+    meta.platforms = [ "armv6l-linux" ];
     filesToInstall = [ "u-boot.bin" ];
   };
 
   ubootRaspberryPi2 = buildUBoot {
     defconfig = "rpi_2_defconfig";
-    extraMeta.platforms = [ "armv7l-linux" ];
+    meta.platforms = [ "armv7l-linux" ];
     filesToInstall = [ "u-boot.bin" ];
   };
 
   ubootRaspberryPi3_32bit = buildUBoot {
     defconfig = "rpi_3_32b_defconfig";
-    extraMeta.platforms = [ "armv7l-linux" ];
+    meta.platforms = [ "armv7l-linux" ];
     filesToInstall = [ "u-boot.bin" ];
   };
 
   ubootRaspberryPi3_64bit = buildUBoot {
     defconfig = "rpi_3_defconfig";
-    extraMeta.platforms = [ "aarch64-linux" ];
+    meta.platforms = [ "aarch64-linux" ];
     filesToInstall = [ "u-boot.bin" ];
   };
 
   ubootRaspberryPi4_32bit = buildUBoot {
     defconfig = "rpi_4_32b_defconfig";
-    extraMeta.platforms = [ "armv7l-linux" ];
+    meta.platforms = [ "armv7l-linux" ];
     filesToInstall = [ "u-boot.bin" ];
   };
 
   ubootRaspberryPi4_64bit = buildUBoot {
     defconfig = "rpi_4_defconfig";
-    extraMeta.platforms = [ "aarch64-linux" ];
+    meta.platforms = [ "aarch64-linux" ];
     filesToInstall = [ "u-boot.bin" ];
   };
 
   ubootRaspberryPiZero = buildUBoot {
     defconfig = "rpi_0_w_defconfig";
-    extraMeta.platforms = [ "armv6l-linux" ];
+    meta.platforms = [ "armv6l-linux" ];
     filesToInstall = [ "u-boot.bin" ];
   };
 
   ubootRock4CPlus = buildUBoot {
     defconfig = "rock-4c-plus-rk3399_defconfig";
-    extraMeta.platforms = [ "aarch64-linux" ];
+    meta.platforms = [ "aarch64-linux" ];
     BL31 = "${armTrustedFirmwareRK3399}/bl31.elf";
     filesToInstall = [
       "u-boot.itb"
@@ -736,7 +602,7 @@ in
 
   ubootRock5ModelB = buildUBoot {
     defconfig = "rock5b-rk3588_defconfig";
-    extraMeta.platforms = [ "aarch64-linux" ];
+    meta.platforms = [ "aarch64-linux" ];
     BL31 = "${armTrustedFirmwareRK3588}/bl31.elf";
     ROCKCHIP_TPL = rkbin.TPL_RK3588;
     filesToInstall = [
@@ -749,7 +615,7 @@ in
 
   ubootRock64 = buildUBoot {
     defconfig = "rock64-rk3328_defconfig";
-    extraMeta.platforms = [ "aarch64-linux" ];
+    meta.platforms = [ "aarch64-linux" ];
     BL31 = "${armTrustedFirmwareRK3328}/bl31.elf";
     filesToInstall = [
       "u-boot.itb"
@@ -770,7 +636,7 @@ in
         --replace rk3328-sdram-lpddr3-1600.dtsi rk3328-sdram-lpddr3-666.dtsi
     '';
     defconfig = "rock64-rk3328_defconfig";
-    extraMeta.platforms = [ "aarch64-linux" ];
+    meta.platforms = [ "aarch64-linux" ];
     BL31 = "${armTrustedFirmwareRK3328}/bl31.elf";
     filesToInstall = [
       "u-boot.itb"
@@ -781,7 +647,7 @@ in
 
   ubootRockPiE = buildUBoot {
     defconfig = "rock-pi-e-rk3328_defconfig";
-    extraMeta.platforms = [ "aarch64-linux" ];
+    meta.platforms = [ "aarch64-linux" ];
     BL31 = "${armTrustedFirmwareRK3328}/bl31.elf";
     filesToInstall = [
       "u-boot.itb"
@@ -792,7 +658,7 @@ in
 
   ubootRockPro64 = buildUBoot {
     defconfig = "rockpro64-rk3399_defconfig";
-    extraMeta.platforms = [ "aarch64-linux" ];
+    meta.platforms = [ "aarch64-linux" ];
     BL31 = "${armTrustedFirmwareRK3399}/bl31.elf";
     filesToInstall = [
       "u-boot.itb"
@@ -802,7 +668,7 @@ in
 
   ubootROCPCRK3399 = buildUBoot {
     defconfig = "roc-pc-rk3399_defconfig";
-    extraMeta.platforms = [ "aarch64-linux" ];
+    meta.platforms = [ "aarch64-linux" ];
     filesToInstall = [
       "spl/u-boot-spl.bin"
       "u-boot.itb"
@@ -813,7 +679,7 @@ in
 
   ubootSheevaplug = buildUBoot {
     defconfig = "sheevaplug_defconfig";
-    extraMeta = {
+    meta = {
       platforms = [ "armv5tel-linux" ];
       broken = true; # too big, exceeds partition size
     };
@@ -822,7 +688,7 @@ in
 
   ubootSopine = buildUBoot {
     defconfig = "sopine_baseboard_defconfig";
-    extraMeta.platforms = [ "aarch64-linux" ];
+    meta.platforms = [ "aarch64-linux" ];
     BL31 = "${armTrustedFirmwareAllwinner}/bl31.bin";
     SCP = "/dev/null";
     filesToInstall = [ "u-boot-sunxi-with-spl.bin" ];
@@ -830,7 +696,7 @@ in
 
   ubootTuringRK1 = buildUBoot {
     defconfig = "turing-rk1-rk3588_defconfig";
-    extraMeta.platforms = [ "aarch64-linux" ];
+    meta.platforms = [ "aarch64-linux" ];
     BL31 = "${armTrustedFirmwareRK3588}/bl31.elf";
     ROCKCHIP_TPL = rkbin.TPL_RK3588;
     filesToInstall = [
@@ -842,7 +708,7 @@ in
 
   ubootUtilite = buildUBoot {
     defconfig = "cm_fx6_defconfig";
-    extraMeta.platforms = [ "armv7l-linux" ];
+    meta.platforms = [ "armv7l-linux" ];
     filesToInstall = [ "u-boot-with-nand-spl.imx" ];
     buildFlags = [ "u-boot-with-nand-spl.imx" ];
     extraConfig = ''
@@ -854,7 +720,7 @@ in
 
   ubootVisionFive2 = buildUBoot {
     defconfig = "starfive_visionfive2_defconfig";
-    extraMeta.platforms = [ "riscv64-linux" ];
+    meta.platforms = [ "riscv64-linux" ];
     OPENSBI = "${opensbi}/share/opensbi/lp64/generic/firmware/fw_dynamic.bin";
     filesToInstall = [
       "spl/u-boot-spl.bin.normal.out"
@@ -864,7 +730,7 @@ in
 
   ubootWandboard = buildUBoot {
     defconfig = "wandboard_defconfig";
-    extraMeta.platforms = [ "armv7l-linux" ];
+    meta.platforms = [ "armv7l-linux" ];
     filesToInstall = [
       "u-boot.img"
       "SPL"
@@ -873,7 +739,7 @@ in
 
   ubootRockPi4 = buildUBoot {
     defconfig = "rock-pi-4-rk3399_defconfig";
-    extraMeta.platforms = [ "aarch64-linux" ];
+    meta.platforms = [ "aarch64-linux" ];
     BL31 = "${armTrustedFirmwareRK3399}/bl31.elf";
     filesToInstall = [
       "u-boot.itb"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index be7f042314fa..5fa3bd77d80e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11119,9 +11119,10 @@ with pkgs;
     withoutInitTools = true;
   };
 
+  buildUBoot = callPackage ../misc/uboot/build-uboot.nix { };
+
   # Upstream U-Boots:
   inherit (callPackage ../misc/uboot { })
-    buildUBoot
     ubootTools
     ubootA20OlinuxinoLime
     ubootA20OlinuxinoLime2EMMC
