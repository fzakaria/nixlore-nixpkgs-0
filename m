From: "Atlas Yu" <pseudoc@163.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ipu7: init
Date: Mon, 12 Jan 2026 08:39:15 +0000
Message-ID: <479283.patch.a3556b106651@nixpkgs.nixlore.dev>
In-Reply-To: <479283@nixpkgs.nixlore.dev>
References: <479283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479283/commits/a3556b106651d6b246ba6b16823b24e16ad56739
X-GitHub-Login: pseudocc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- nixos module: ipu7: init
- ipu7-camera-bins: init
- ipu7-camera-hal: init: [ ipu7x ipu75xa ]
- ipu7-drivers: init
- gstreamer.icamerasrc: init: [ ipu7 ipu75xa ]
- gstreamer.icamerasrc: update
---
 nixos/modules/hardware/video/webcam/ipu7.nix  |  80 ++++++++++++++
 nixos/modules/module-list.nix                 |   1 +
 pkgs/by-name/ip/ipu7-camera-bins/package.nix  |  69 ++++++++++++
 .../libraries/gstreamer/default.nix           |   7 ++
 .../gstreamer/icamerasrc/default.nix          |  32 ++++--
 .../libraries/ipu7-camera-hal/default.nix     | 103 ++++++++++++++++++
 ...p-accessing-streams-configs-directly.patch |  42 +++++++
 .../linux/ipu7-drivers/default.nix            |  59 ++++++++++
 pkgs/top-level/all-packages.nix               |   8 ++
 pkgs/top-level/linux-kernels.nix              |   2 +
 10 files changed, 392 insertions(+), 11 deletions(-)
 create mode 100644 nixos/modules/hardware/video/webcam/ipu7.nix
 create mode 100644 pkgs/by-name/ip/ipu7-camera-bins/package.nix
 create mode 100644 pkgs/development/libraries/ipu7-camera-hal/default.nix
 create mode 100644 pkgs/os-specific/linux/ipu7-drivers/0001-media-ipu7-Stop-accessing-streams-configs-directly.patch
 create mode 100644 pkgs/os-specific/linux/ipu7-drivers/default.nix

diff --git a/nixos/modules/hardware/video/webcam/ipu7.nix b/nixos/modules/hardware/video/webcam/ipu7.nix
new file mode 100644
index 000000000000..7f37a9ea40cb
--- /dev/null
+++ b/nixos/modules/hardware/video/webcam/ipu7.nix
@@ -0,0 +1,80 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+
+  inherit (lib)
+    mkDefault
+    mkEnableOption
+    mkIf
+    mkOption
+    optional
+    types
+    ;
+
+  cfg = config.hardware.ipu7;
+
+in
+{
+
+  options.hardware.ipu7 = {
+
+    enable = mkEnableOption "support for Intel IPU7/MIPI cameras";
+
+    platform = mkOption {
+      type = types.enum [
+        "ipu7x"
+        "ipu75xa"
+      ];
+      description = ''
+        Choose the version for your hardware platform.
+
+        - ipu7x (Lunar Lake)
+          Sensor list: https://github.com/intel/ipu7-camera-hal/tree/main/config/linux/ipu7x/sensors
+        - ipu75xa (Lunar Lake)
+          Sensor list: https://github.com/intel/ipu7-camera-hal/tree/main/config/linux/ipu75xa/sensors
+      '';
+    };
+
+  };
+
+  config = mkIf cfg.enable {
+
+    # Module is upstream as of 6.17,
+    # https://www.phoronix.com/news/Intel-IPU7-Firmware-Upstreamed
+    boot.extraModulePackages = with config.boot.kernelPackages; [
+      ipu7-drivers
+    ];
+
+    hardware.firmware = with pkgs; [
+      ipu7-camera-bins
+      ivsc-firmware
+    ];
+
+    services.udev.extraRules = ''
+      SUBSYSTEM=="intel-ipu7-psys", MODE="0660", GROUP="video"
+    '';
+
+    services.v4l2-relayd.instances.ipu7 = {
+      enable = mkDefault true;
+
+      cardLabel = mkDefault "Intel MIPI Camera";
+
+      extraPackages =
+        with pkgs.gst_all_1;
+        [ ]
+        ++ optional (cfg.platform == "ipu7x") icamerasrc-ipu7x
+        ++ optional (cfg.platform == "ipu75xa") icamerasrc-ipu75xa;
+
+      input = {
+        pipeline = "icamerasrc";
+        # REVIEW from https://edc.intel.com/content/www/us/en/secure/design/confidential/products/platforms/details/lunar-lake-mx/core-ultra-200v-series-processors-datasheet-volume-1-of-2/camera-integrated-isp/
+        # Output Formats - NV12, NV16, I420, M420, YUY2, YUYV, P010, P016
+        format = "NV12";
+      };
+    };
+  };
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index af7ea9aa5a6d..68baa0355aa4 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -127,6 +127,7 @@
   ./hardware/video/virtualbox.nix
   ./hardware/video/webcam/facetimehd.nix
   ./hardware/video/webcam/ipu6.nix
+  ./hardware/video/webcam/ipu7.nix
   ./hardware/wooting.nix
   ./hardware/xone.nix
   ./hardware/xpad-noone.nix
diff --git a/pkgs/by-name/ip/ipu7-camera-bins/package.nix b/pkgs/by-name/ip/ipu7-camera-bins/package.nix
new file mode 100644
index 000000000000..baf4ee5d2968
--- /dev/null
+++ b/pkgs/by-name/ip/ipu7-camera-bins/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoPatchelfHook,
+  expat,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ipu7-camera-bins";
+  version = "unstable-2025-01-15";
+
+  src = fetchFromGitHub {
+    repo = "ipu7-camera-bins";
+    owner = "intel";
+    rev = "f4a353c7c2f0dc98416cd847a74724e8d6e07519";
+    hash = "sha256-4LOFOIdBSMITNA1RtH8TDwPd+r/0lyTA6RBPeD0exO8=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    (lib.getLib stdenv.cc.cc)
+    expat
+    zlib
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp --no-preserve=mode --recursive \
+      lib \
+      include \
+      $out/
+
+    # REVIEW file exists now
+    # There is no LICENSE file in the src
+    # install -m 0644 -D LICENSE $out/share/doc/LICENSE
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    for lib in $out/lib/lib*.so.*; do \
+      lib=''${lib##*/}; \
+      target=$out/lib/''${lib%.*}; \
+      if [ ! -e "$target" ]; then \
+        ln -s "$lib" "$target"; \
+      fi \
+    done
+
+    for pcfile in $out/lib/pkgconfig/*.pc; do
+      substituteInPlace $pcfile \
+        --replace 'prefix=/usr' "prefix=$out"
+    done
+  '';
+
+  meta = with lib; {
+    description = "IPU firmware and proprietary image processing libraries";
+    homepage = "https://github.com/intel/ipu7-camera-bins";
+    license = licenses.issl;
+    sourceProvenance = with sourceTypes; [
+      binaryFirmware
+    ];
+    maintainers = [ lib.maintainers.pseudocc ];
+    platforms = [ "x86_64-linux" ];
+  };
+})
diff --git a/pkgs/development/libraries/gstreamer/default.nix b/pkgs/development/libraries/gstreamer/default.nix
index 366e6d67d461..219bdfd583f2 100644
--- a/pkgs/development/libraries/gstreamer/default.nix
+++ b/pkgs/development/libraries/gstreamer/default.nix
@@ -41,6 +41,13 @@ lib.makeScope newScope (
     icamerasrc-ipu6ep = callPackage ./icamerasrc { };
     icamerasrc-ipu6epmtl = callPackage ./icamerasrc { };
 
+    icamerasrc-ipu7x = callPackage ./icamerasrc {
+      ipuVariant = "ipu7";
+    };
+    icamerasrc-ipu75xa = callPackage ./icamerasrc {
+      ipuVariant = "ipu7";
+    };
+
     # note: gst-python is in ../../python-modules/gst-python - called under python3Packages
   }
   // lib.optionalAttrs config.allowAliases {
diff --git a/pkgs/development/libraries/gstreamer/icamerasrc/default.nix b/pkgs/development/libraries/gstreamer/icamerasrc/default.nix
index 5a71e04eb23a..2c864d77b958 100644
--- a/pkgs/development/libraries/gstreamer/icamerasrc/default.nix
+++ b/pkgs/development/libraries/gstreamer/icamerasrc/default.nix
@@ -6,20 +6,29 @@
   pkg-config,
   gst_all_1,
   ipu6-camera-hal,
+  ipu7x-camera-hal,
+  ipuVariant ? "ipu6",
   libdrm,
   libva,
   apple-sdk_gstreamer,
 }:
-
+let
+  ipu-camera-hal =
+    {
+      ipu6 = ipu6-camera-hal;
+      ipu7 = ipu7x-camera-hal;
+    }
+    .${ipuVariant};
+in
 stdenv.mkDerivation {
-  pname = "icamerasrc-${ipu6-camera-hal.ipuVersion}";
-  version = "unstable-2024-09-29";
+  pname = "icamerasrc-${ipu-camera-hal.ipuVersion}";
+  version = "unstable-2024-11-29";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "icamerasrc";
-    tag = "20240926_1446";
-    hash = "sha256-BpIZxkPmSVKqPntwBJjGmCaMSYFCEZHJa4soaMAJRWE=";
+    rev = "ee8526451ca1bb4957702de2f46138b63151f34c";
+    hash = "sha256-GX67+A77/YQBwqqbBiDHrkiKb2CMAO5CJTwm1XyQOkg=";
   };
 
   nativeBuildInputs = [
@@ -28,17 +37,18 @@ stdenv.mkDerivation {
   ];
 
   preConfigure = ''
-    # https://github.com/intel/ipu6-camera-hal/issues/1
     export CHROME_SLIM_CAMHAL=ON
-    # https://github.com/intel/icamerasrc/issues/22
-    export STRIP_VIRTUAL_CHANNEL_CAMHAL=ON
   '';
 
+  configureFlags = [
+    "--enable-gstdrmformat=yes"
+  ];
+
   buildInputs = [
     gst_all_1.gstreamer
     gst_all_1.gst-plugins-base
     gst_all_1.gst-plugins-bad
-    ipu6-camera-hal
+    ipu-camera-hal
     libdrm
     libva
   ]
@@ -55,11 +65,11 @@ stdenv.mkDerivation {
   enableParallelBuilding = true;
 
   passthru = {
-    inherit (ipu6-camera-hal) ipuVersion;
+    inherit (ipu-camera-hal) ipuVersion;
   };
 
   meta = {
-    description = "GStreamer Plugin for MIPI camera support through the IPU6/IPU6EP/IPU6SE on Intel Tigerlake/Alderlake/Jasperlake platforms";
+    description = "GStreamer Plugin for MIPI camera support through the IPU6/IPU7 on Intel platforms";
     homepage = "https://github.com/intel/icamerasrc/tree/icamerasrc_slim_api";
     license = lib.licenses.lgpl21Plus;
     maintainers = [ ];
diff --git a/pkgs/development/libraries/ipu7-camera-hal/default.nix b/pkgs/development/libraries/ipu7-camera-hal/default.nix
new file mode 100644
index 000000000000..542dfc7d4fcd
--- /dev/null
+++ b/pkgs/development/libraries/ipu7-camera-hal/default.nix
@@ -0,0 +1,103 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+
+  # build
+  cmake,
+  pkg-config,
+
+  # runtime
+  expat,
+  ipu7-camera-bins,
+  jsoncpp,
+  libtool,
+  gst_all_1,
+  libdrm,
+
+  # Pick one of
+  # - ipu7x (Lunar Lake)
+  # - ipu75xa (Lunar Lake)
+  ipuVersion ? "ipu7x",
+}:
+let
+  ipuTarget =
+    {
+      "ipu7x" = "ipu_lnl";
+      "ipu75xa" = "ipu_lnl";
+    }
+    .${ipuVersion};
+in
+stdenv.mkDerivation {
+  pname = "${ipuVersion}-camera-hal";
+  version = "unstable-2025-01-15";
+
+  src = fetchFromGitHub {
+    owner = "intel";
+    repo = "ipu7-camera-hal";
+    rev = "431ff3f46ef821458d973390c8a88687637290c2";
+    hash = "sha256-/bSH+NJgVQ4HoW6yDlZGyg9EqTs+t0S3ZibVwl7IWf4=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  cmakeFlags = [
+    "-DCMAKE_BUILD_TYPE=Release"
+    "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}"
+    "-DCMAKE_INSTALL_LIBDIR=lib"
+    "-DCMAKE_INSTALL_INCLUDEDIR=include"
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
+    "-DBUILD_CAMHAL_ADAPTOR=ON"
+    "-DBUILD_CAMHAL_PLUGIN=ON"
+    "-DIPU_VERSIONS=${ipuVersion}"
+    "-DUSE_STATIC_GRAPH=ON"
+    "-DUSE_STATIC_GRAPH_AUTOGEN=ON"
+  ];
+
+  NIX_CFLAGS_COMPILE = [
+    "-Wno-error"
+  ];
+
+  enableParallelBuilding = true;
+
+  buildInputs = [
+    expat
+    ipu7-camera-bins
+    jsoncpp
+    libtool
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    libdrm
+  ];
+
+  postPatch = ''
+    substituteInPlace src/platformdata/JsonParserBase.h \
+      --replace-fail '<jsoncpp/json/json.h>' '<json/json.h>'
+  '';
+
+  postInstall = ''
+    mkdir -p $out/include/${ipuTarget}/
+    cp -r $src/include $out/include/${ipuTarget}/libcamhal
+  '';
+
+  postFixup = ''
+    for lib in $out/lib/*.so; do
+      patchelf --add-rpath "${ipu7-camera-bins}/lib" $lib
+    done
+  '';
+
+  passthru = {
+    inherit ipuVersion ipuTarget;
+  };
+
+  meta = with lib; {
+    description = "HAL for processing of images in userspace";
+    homepage = "https://github.com/intel/ipu7-camera-hal";
+    license = licenses.asl20;
+    maintainers = [ lib.maintainers.pseudocc ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/os-specific/linux/ipu7-drivers/0001-media-ipu7-Stop-accessing-streams-configs-directly.patch b/pkgs/os-specific/linux/ipu7-drivers/0001-media-ipu7-Stop-accessing-streams-configs-directly.patch
new file mode 100644
index 000000000000..d3ffe31fc1ae
--- /dev/null
+++ b/pkgs/os-specific/linux/ipu7-drivers/0001-media-ipu7-Stop-accessing-streams-configs-directly.patch
@@ -0,0 +1,42 @@
+From 02e5e2239224407e996209939dbf65dc6f79132c Mon Sep 17 00:00:00 2001
+From: Atlas Yu <pseudoc@163.com>
+Date: Fri, 9 Jan 2026 15:33:14 +0800
+Subject: [PATCH] media: ipu7: Stop accessing streams configs directly
+
+The v4l2_subdev_stream_config structure is private after Linux 6.18, now
+iterate over routes instead to get the stream's ID.
+---
+ drivers/media/pci/intel/ipu7/ipu7-isys-video.c | 10 ++++------
+ 1 file changed, 4 insertions(+), 6 deletions(-)
+
+diff --git a/drivers/media/pci/intel/ipu7/ipu7-isys-video.c b/drivers/media/pci/intel/ipu7/ipu7-isys-video.c
+index de3ebf9..501a1ea 100644
+--- a/drivers/media/pci/intel/ipu7/ipu7-isys-video.c
++++ b/drivers/media/pci/intel/ipu7/ipu7-isys-video.c
+@@ -864,19 +864,17 @@ static u32 get_remote_pad_stream(struct media_pad *r_pad)
+ {
+ 	struct v4l2_subdev_state *state;
+ 	struct v4l2_subdev *sd;
++	struct v4l2_subdev_route *route;
+ 	u32 stream_id = 0;
+-	unsigned int i;
+ 
+ 	sd = media_entity_to_v4l2_subdev(r_pad->entity);
+ 	state = v4l2_subdev_lock_and_get_active_state(sd);
+ 	if (!state)
+ 		return 0;
+ 
+-	for (i = 0; i < state->stream_configs.num_configs; i++) {
+-		struct v4l2_subdev_stream_config *cfg =
+-			&state->stream_configs.configs[i];
+-		if (cfg->pad == r_pad->index) {
+-			stream_id = cfg->stream;
++	for_each_active_route(&state->routing, route) {
++		if (route->source_pad == r_pad->index) {
++			stream_id = route->source_stream;
+ 			break;
+ 		}
+ 	}
+-- 
+2.51.2
+
diff --git a/pkgs/os-specific/linux/ipu7-drivers/default.nix b/pkgs/os-specific/linux/ipu7-drivers/default.nix
new file mode 100644
index 000000000000..c9b09e077142
--- /dev/null
+++ b/pkgs/os-specific/linux/ipu7-drivers/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchurl,
+  ivsc-driver,
+  kernel,
+  kernelModuleMakeFlags,
+}:
+
+stdenv.mkDerivation {
+  pname = "ipu7-drivers";
+  version = "unstable-2025-11-12";
+
+  src = fetchFromGitHub {
+    owner = "intel";
+    repo = "ipu7-drivers";
+    rev = "fc335577f95bf6ca3afc706d1ceab8297db4f010";
+    hash = "sha256-tRljxzo/WsFBLi/1YqxVRtXpSZzHRqIy3RZ8/heu7mI=";
+  };
+
+  patches = [
+    ./0001-media-ipu7-Stop-accessing-streams-configs-directly.patch
+  ];
+
+  postPatch = ''
+    cp --no-preserve=mode --recursive --verbose \
+      ${ivsc-driver.src}/backport-include \
+      ${ivsc-driver.src}/drivers \
+      ${ivsc-driver.src}/include \
+      .
+  '';
+
+  nativeBuildInputs = kernel.moduleBuildDependencies;
+
+  makeFlags = kernelModuleMakeFlags ++ [
+    "KERNELRELEASE=${kernel.modDirVersion}"
+    "KERNEL_SRC=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+  ];
+
+  enableParallelBuilding = true;
+
+  preInstall = ''
+    sed -i -e "s,INSTALL_MOD_DIR=,INSTALL_MOD_PATH=$out INSTALL_MOD_DIR=," Makefile
+  '';
+
+  installTargets = [
+    "modules_install"
+  ];
+
+  meta = {
+    homepage = "https://github.com/intel/ipu7-drivers";
+    description = "IPU7 kernel driver";
+    license = lib.licenses.gpl2Only;
+    maintainers = [ lib.maintainers.pseudocc ];
+    platforms = [ "x86_64-linux" ];
+    broken = kernel.kernelOlder "6.12";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f94bfe8a0a49..bb3b9534651a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9582,6 +9582,14 @@ with pkgs;
     ipuVersion = "ipu6epmtl";
   };
 
+  ipu7x-camera-hal = callPackage ../development/libraries/ipu7-camera-hal {
+    ipuVersion = "ipu7x";
+  };
+
+  ipu75xa-camera-hal = callPackage ../development/libraries/ipu7-camera-hal {
+    ipuVersion = "ipu75xa";
+  };
+
   iputils = hiPrio (callPackage ../os-specific/linux/iputils { });
   # hiPrio for collisions with inetutils (ping)
 
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 96a9f223aa00..ac88fdf30ade 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -431,6 +431,8 @@ in
 
         ipu6-drivers = callPackage ../os-specific/linux/ipu6-drivers { };
 
+        ipu7-drivers = callPackage ../os-specific/linux/ipu7-drivers { };
+
         ivsc-driver = callPackage ../os-specific/linux/ivsc-driver { };
 
         ixgbevf = callPackage ../os-specific/linux/ixgbevf { };
