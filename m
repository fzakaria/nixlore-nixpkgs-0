From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.kinfocenter: patch vaapi info
Date: Sun, 22 Nov 2026 18:40:16 +0000
Message-ID: <591811.patch.8bac4ca11d37@nixpkgs.nixlore.dev>
In-Reply-To: <591811@nixpkgs.nixlore.dev>
References: <591811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591811/commits/8bac4ca11d37c5791e5a3b729afecf09861acd5d
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 .../plasma/kinfocenter/0001-tool-paths.patch  | 122 +++++++++++-------
 pkgs/kde/plasma/kinfocenter/default.nix       |  16 ++-
 2 files changed, 84 insertions(+), 54 deletions(-)

diff --git a/pkgs/kde/plasma/kinfocenter/0001-tool-paths.patch b/pkgs/kde/plasma/kinfocenter/0001-tool-paths.patch
index 3c9f541bf7e1..582c86badc21 100644
--- a/pkgs/kde/plasma/kinfocenter/0001-tool-paths.patch
+++ b/pkgs/kde/plasma/kinfocenter/0001-tool-paths.patch
@@ -1,8 +1,8 @@
 diff --git a/kcms/audio_information/kcm_audio_information.json b/kcms/audio_information/kcm_audio_information.json
-index baa7fbea..24b3c30b 100644
+index 5ec04f48..511cbc57 100644
 --- a/kcms/audio_information/kcm_audio_information.json
 +++ b/kcms/audio_information/kcm_audio_information.json
-@@ -90,7 +90,7 @@
+@@ -98,7 +98,7 @@
          "Name[zh_CN]": "音频",
          "Name[zh_TW]": "音訊"
      },
@@ -15,7 +15,7 @@ diff --git a/kcms/audio_information/main.cpp b/kcms/audio_information/main.cpp
 index adb196fd..9d6c8675 100644
 --- a/kcms/audio_information/main.cpp
 +++ b/kcms/audio_information/main.cpp
-@@ -16,7 +16,7 @@ public:
+@@ -16,7 +16,7 @@
      explicit KCMAudioInformation(QObject *parent, const KPluginMetaData &data)
          : KQuickConfigModule(parent, data)
      {
@@ -25,10 +25,10 @@ index adb196fd..9d6c8675 100644
      CommandOutputContext *outputContext() const
      {
 diff --git a/kcms/block_devices/kcm_block_devices.json b/kcms/block_devices/kcm_block_devices.json
-index 37912e43..1adfadb3 100644
+index e3f841b5..e5a22909 100644
 --- a/kcms/block_devices/kcm_block_devices.json
 +++ b/kcms/block_devices/kcm_block_devices.json
-@@ -90,7 +90,7 @@
+@@ -98,7 +98,7 @@
          "Name[zh_CN]": "块设备",
          "Name[zh_TW]": "區塊裝置"
      },
@@ -41,7 +41,7 @@ diff --git a/kcms/block_devices/main.cpp b/kcms/block_devices/main.cpp
 index 2de923f3..6b14f7fb 100644
 --- a/kcms/block_devices/main.cpp
 +++ b/kcms/block_devices/main.cpp
-@@ -20,7 +20,7 @@ public:
+@@ -20,7 +20,7 @@
      {
          // NOTE: careful when using -o, it tends to incorrectly print multiple mountpoints as a single path
          // (e.g. when different btrfs subvolumes are mounted at various points in the system it ought to enumerate all mountpoints)
@@ -51,10 +51,10 @@ index 2de923f3..6b14f7fb 100644
      CommandOutputContext *outputContext() const
      {
 diff --git a/kcms/cpu/kcm_cpu.json b/kcms/cpu/kcm_cpu.json
-index 05b3b039..e769cdba 100644
+index 7699baa0..0cf2f560 100644
 --- a/kcms/cpu/kcm_cpu.json
 +++ b/kcms/cpu/kcm_cpu.json
-@@ -104,7 +104,7 @@
+@@ -112,7 +112,7 @@
          "Name[zh_CN]": "CPU",
          "Name[zh_TW]": "CPU"
      },
@@ -67,7 +67,7 @@ diff --git a/kcms/cpu/main.cpp b/kcms/cpu/main.cpp
 index 96481ffb..198fef96 100644
 --- a/kcms/cpu/main.cpp
 +++ b/kcms/cpu/main.cpp
-@@ -16,7 +16,7 @@ public:
+@@ -16,7 +16,7 @@
      explicit KCMCPU(QObject *parent, const KPluginMetaData &data)
          : KQuickConfigModule(parent, data)
      {
@@ -80,7 +80,7 @@ diff --git a/kcms/edid/edid.sh b/kcms/edid/edid.sh
 index da803598..4e24eaaf 100755
 --- a/kcms/edid/edid.sh
 +++ b/kcms/edid/edid.sh
-@@ -13,7 +13,7 @@ for card in /sys/class/drm/card*; do
+@@ -13,7 +13,7 @@
      # Try to read any data. If it fails continue. This prevents errors from di-edid-decode.
      IFS= read -r data < "$edid" || continue
  
@@ -90,10 +90,10 @@ index da803598..4e24eaaf 100755
      printf "%s\n\n" "$data"
  done
 diff --git a/kcms/edid/kcm_edid.json b/kcms/edid/kcm_edid.json
-index cf0f6cfe..2e6650a1 100644
+index 01ecf659..155fbd7a 100644
 --- a/kcms/edid/kcm_edid.json
 +++ b/kcms/edid/kcm_edid.json
-@@ -82,7 +82,7 @@
+@@ -94,7 +94,7 @@
          "Name[zh_CN]": "EDID",
          "Name[zh_TW]": "EDID"
      },
@@ -106,7 +106,7 @@ diff --git a/kcms/edid/main.cpp b/kcms/edid/main.cpp
 index 9f04e7fd..8ef37d2c 100644
 --- a/kcms/edid/main.cpp
 +++ b/kcms/edid/main.cpp
-@@ -20,7 +20,7 @@ public:
+@@ -20,7 +20,7 @@
      {
          const QString executable =
              QStandardPaths::locate(QStandardPaths::GenericDataLocation, QStringLiteral("kinfocenter/edid/edid.sh"), QStandardPaths::LocateFile);
@@ -116,10 +116,10 @@ index 9f04e7fd..8ef37d2c 100644
      [[nodiscard]] CommandOutputContext *outputContext() const
      {
 diff --git a/kcms/egl/kcm_egl.json b/kcms/egl/kcm_egl.json
-index 8af87ff5..42382afe 100644
+index ccc12a31..071580b1 100644
 --- a/kcms/egl/kcm_egl.json
 +++ b/kcms/egl/kcm_egl.json
-@@ -104,7 +104,7 @@
+@@ -112,7 +112,7 @@
          "Name[zh_CN]": "OpenGL (EGL)",
          "Name[zh_TW]": "OpenGL (EGL)"
      },
@@ -132,7 +132,7 @@ diff --git a/kcms/egl/main.cpp b/kcms/egl/main.cpp
 index 1a509dac..886a62d8 100644
 --- a/kcms/egl/main.cpp
 +++ b/kcms/egl/main.cpp
-@@ -16,7 +16,7 @@ public:
+@@ -16,7 +16,7 @@
      explicit KCMXServer(QObject *parent, const KPluginMetaData &data)
          : KQuickConfigModule(parent, data)
      {
@@ -145,7 +145,7 @@ diff --git a/kcms/firmware_security/main.cpp b/kcms/firmware_security/main.cpp
 index eab20e0f..5a0d2499 100644
 --- a/kcms/firmware_security/main.cpp
 +++ b/kcms/firmware_security/main.cpp
-@@ -20,7 +20,7 @@ public:
+@@ -20,7 +20,7 @@
          const QString executable = QStandardPaths::locate(QStandardPaths::GenericDataLocation,
                                                            QStringLiteral("kinfocenter/firmware_security/fwupdmgr.sh"),
                                                            QStandardPaths::LocateFile);
@@ -155,10 +155,10 @@ index eab20e0f..5a0d2499 100644
                                                     {executable},
                                                     Qt::TextFormat::RichText,
 diff --git a/kcms/glx/kcm_glx.json b/kcms/glx/kcm_glx.json
-index b3525b4f..e2e237a7 100644
+index 31ee6be0..6580f71d 100644
 --- a/kcms/glx/kcm_glx.json
 +++ b/kcms/glx/kcm_glx.json
-@@ -103,7 +103,7 @@
+@@ -111,7 +111,7 @@
          "Name[zh_CN]": "OpenGL (GLX)",
          "Name[zh_TW]": "OpenGL (GLX)"
      },
@@ -171,7 +171,7 @@ diff --git a/kcms/glx/main.cpp b/kcms/glx/main.cpp
 index a7317411..a6c5621d 100644
 --- a/kcms/glx/main.cpp
 +++ b/kcms/glx/main.cpp
-@@ -16,7 +16,7 @@ public:
+@@ -16,7 +16,7 @@
      explicit KCMXServer(QObject *parent, const KPluginMetaData &data)
          : KQuickConfigModule(parent, data)
      {
@@ -184,7 +184,7 @@ diff --git a/kcms/helpers/dmidecode-helper/helper.cpp b/kcms/helpers/dmidecode-h
 index 2c009acd..f6c1c8e5 100644
 --- a/kcms/helpers/dmidecode-helper/helper.cpp
 +++ b/kcms/helpers/dmidecode-helper/helper.cpp
-@@ -20,10 +20,7 @@ auto make_array(Input &&...args) -> std::array<Output, sizeof...(args)> // NB: w
+@@ -20,10 +20,7 @@
  DMIDecodeHelper::DMIDecodeHelper(QObject *parent)
      : QObject(parent)
  {
@@ -197,23 +197,23 @@ index 2c009acd..f6c1c8e5 100644
  
  KAuth::ActionReply DMIDecodeHelper::memoryinformation(const QVariantMap &args)
 diff --git a/kcms/kwinsupportinfo/kcm_kwinsupportinfo.json.in b/kcms/kwinsupportinfo/kcm_kwinsupportinfo.json.in
-index d3a071a5..43cc1c38 100644
+index 8ca74cea..4afd9de9 100644
 --- a/kcms/kwinsupportinfo/kcm_kwinsupportinfo.json.in
 +++ b/kcms/kwinsupportinfo/kcm_kwinsupportinfo.json.in
-@@ -99,7 +99,7 @@
+@@ -107,7 +107,7 @@
          "Name[zh_CN]": "窗口管理器",
          "Name[zh_TW]": "視窗管理員"
      },
 -    "TryExec": "@QtBinariesDir@/qdbus",
 +    "TryExec": "@qdbus@",
      "X-KDE-KInfoCenter-Category": "graphical_information",
-     "X-KDE-Keywords": "dxdiag",
-     "X-KDE-Keywords[ar]": "dxdiag",
+     "X-KDE-Keywords": "dxdiag,kwin",
+     "X-KDE-Keywords[ar]": "dxdiag,kwin",
 diff --git a/kcms/kwinsupportinfo/main.cpp b/kcms/kwinsupportinfo/main.cpp
 index ddb55b5c..8dc6b668 100644
 --- a/kcms/kwinsupportinfo/main.cpp
 +++ b/kcms/kwinsupportinfo/main.cpp
-@@ -18,7 +18,7 @@ public:
+@@ -18,7 +18,7 @@
      explicit KCMKWinSupportInfo(QObject *parent, const KPluginMetaData &data)
          : KQuickConfigModule(parent, data)
      {
@@ -223,10 +223,10 @@ index ddb55b5c..8dc6b668 100644
                                                     parent);
      }
 diff --git a/kcms/memory/kcm_memory.json b/kcms/memory/kcm_memory.json
-index a0e573e1..a1acfc7e 100644
+index 184fce44..53228358 100644
 --- a/kcms/memory/kcm_memory.json
 +++ b/kcms/memory/kcm_memory.json
-@@ -139,7 +139,7 @@
+@@ -143,7 +143,7 @@
          "Name[zh_CN]": "内存",
          "Name[zh_TW]": "記憶體"
      },
@@ -236,10 +236,10 @@ index a0e573e1..a1acfc7e 100644
      "X-KDE-Keywords": "Memory,RAM,dmidecode",
      "X-KDE-Keywords[ar]": "Memory,RAM,dmidecode,رام,ذاكرة,ذاكرة حية",
 diff --git a/kcms/network/kcm_network.json b/kcms/network/kcm_network.json
-index 55df7791..f932c500 100644
+index 60a3324f..8c74465c 100644
 --- a/kcms/network/kcm_network.json
 +++ b/kcms/network/kcm_network.json
-@@ -147,7 +147,7 @@
+@@ -151,7 +151,7 @@
          "Name[zh_CN]": "网络接口",
          "Name[zh_TW]": "網路介面"
      },
@@ -249,10 +249,10 @@ index 55df7791..f932c500 100644
      "X-KDE-Keywords": "network,nic,ip,ip address,mac,inet,eth,wlan,wifi",
      "X-KDE-Keywords[ar]": "network,nic,ip,ip address,mac,inet,eth,wlan,wifi,الشبكة,شبكة الاتصال,عنوان IP,عنوان IP,جهاز Mac,شبكة الإنترنت,شبكة ETH,شبكة WLAN,شبكة Wi-Fi",
 diff --git a/kcms/network/main.cpp b/kcms/network/main.cpp
-index a49284d3..77818fe2 100644
+index a49284d3..01e0a293 100644
 --- a/kcms/network/main.cpp
 +++ b/kcms/network/main.cpp
-@@ -24,7 +24,7 @@ public:
+@@ -24,7 +24,7 @@
      {
          const QString executable = QStandardPaths::locate(QStandardPaths::GenericDataLocation, u"kinfocenter/network/ip.sh"_s, QStandardPaths::LocateFile);
          const QString darkness = QGuiApplication::styleHints()->colorScheme() == Qt::ColorScheme::Dark ? u"1"_s : u"0"_s;
@@ -262,10 +262,10 @@ index a49284d3..77818fe2 100644
      CommandOutputContext *outputContext() const
      {
 diff --git a/kcms/opencl/kcm_opencl.json b/kcms/opencl/kcm_opencl.json
-index 73d1e8c9..5688b964 100644
+index fb67eb45..c62d5a12 100644
 --- a/kcms/opencl/kcm_opencl.json
 +++ b/kcms/opencl/kcm_opencl.json
-@@ -96,7 +96,7 @@
+@@ -104,7 +104,7 @@
          "Name[zh_CN]": "OpenCL",
          "Name[zh_TW]": "OpenCL"
      },
@@ -278,7 +278,7 @@ diff --git a/kcms/opencl/main.cpp b/kcms/opencl/main.cpp
 index d58728ab..88733d46 100644
 --- a/kcms/opencl/main.cpp
 +++ b/kcms/opencl/main.cpp
-@@ -18,7 +18,7 @@ public:
+@@ -18,7 +18,7 @@
      explicit KCMOpenCL(QObject *parent, const KPluginMetaData &data)
          : KQuickConfigModule(parent, data)
      {
@@ -291,7 +291,7 @@ diff --git a/kcms/pci/CMakeLists.txt b/kcms/pci/CMakeLists.txt
 index 36d82ef8..16ce2703 100644
 --- a/kcms/pci/CMakeLists.txt
 +++ b/kcms/pci/CMakeLists.txt
-@@ -19,7 +19,7 @@ else()
+@@ -19,7 +19,7 @@
      find_package(lspci)
      set_package_properties(lspci PROPERTIES TYPE RUNTIME)
  
@@ -301,10 +301,10 @@ index 36d82ef8..16ce2703 100644
  endif()
  
 diff --git a/kcms/sensors/kcm_sensors.json b/kcms/sensors/kcm_sensors.json
-index d67d8435..96f04ace 100644
+index a97f8cbb..958245f6 100644
 --- a/kcms/sensors/kcm_sensors.json
 +++ b/kcms/sensors/kcm_sensors.json
-@@ -76,7 +76,7 @@
+@@ -88,7 +88,7 @@
          "Name[zh_CN]": "传感器",
          "Name[zh_TW]": "感測器"
      },
@@ -317,7 +317,7 @@ diff --git a/kcms/sensors/main.cpp b/kcms/sensors/main.cpp
 index 276280db..aa8856b6 100644
 --- a/kcms/sensors/main.cpp
 +++ b/kcms/sensors/main.cpp
-@@ -21,9 +21,9 @@ public:
+@@ -21,9 +21,9 @@
          : KQuickConfigModule(parent, data)
      {
          if (QLocale().measurementSystem() == QLocale::ImperialUSSystem) {
@@ -329,11 +329,37 @@ index 276280db..aa8856b6 100644
          }
          m_outputContext->setAutoRefreshMs(1000);
      }
+diff --git a/kcms/vaapi/kcm_vaapi.json b/kcms/vaapi/kcm_vaapi.json
+index 2dc86102..818a0bd3 100644
+--- a/kcms/vaapi/kcm_vaapi.json
++++ b/kcms/vaapi/kcm_vaapi.json
+@@ -70,7 +70,7 @@
+         "Name[zh_CN]": "视频解码加速 (VA-API)",
+         "Name[zh_TW]": "硬體視訊加速 (VA-API)"
+     },
+-    "TryExec": "vainfo",
++    "TryExec": "@vainfo@",
+     "X-KDE-KInfoCenter-Category": "graphical_information",
+     "X-KDE-Keywords": "VA-API,Encoding,Decoding,VideoCard,Hardware Acceleration,Graphics,vainfo",
+     "X-KDE-Keywords[ar]": "Vulkan,VideoCard,Hardware Acceleration,Graphics,فولكان,بطاقة الفيديو,تسريع الأجهزة,الرسومات,dxdiag,vulkaninfo,VA-API,ترميز,فك ترميز",
+diff --git a/kcms/vaapi/main.cpp b/kcms/vaapi/main.cpp
+index b8ef5f4c..c58a37ff 100644
+--- a/kcms/vaapi/main.cpp
++++ b/kcms/vaapi/main.cpp
+@@ -15,7 +15,7 @@
+     explicit KCMVaapi(QObject *parent, const KPluginMetaData &data)
+         : KQuickConfigModule(parent, data)
+     {
+-        m_outputContext = new CommandOutputContext(QStringLiteral("vainfo"), {}, parent);
++        m_outputContext = new CommandOutputContext(QStringLiteral("@vainfo@"), {}, parent);
+     }
+ 
+     CommandOutputContext *outputContext() const
 diff --git a/kcms/vulkan/kcm_vulkan.json b/kcms/vulkan/kcm_vulkan.json
-index 3e6df405..ae08bc95 100644
+index 20d8e8f0..5302df67 100644
 --- a/kcms/vulkan/kcm_vulkan.json
 +++ b/kcms/vulkan/kcm_vulkan.json
-@@ -102,7 +102,7 @@
+@@ -110,7 +110,7 @@
          "Name[zh_CN]": "Vulkan",
          "Name[zh_TW]": "Vulkan"
      },
@@ -346,7 +372,7 @@ diff --git a/kcms/vulkan/main.cpp b/kcms/vulkan/main.cpp
 index 5665d9d2..008f1bf0 100644
 --- a/kcms/vulkan/main.cpp
 +++ b/kcms/vulkan/main.cpp
-@@ -16,7 +16,7 @@ public:
+@@ -16,7 +16,7 @@
      explicit KCMVulkan(QObject *parent, const KPluginMetaData &data)
          : KQuickConfigModule(parent, data)
      {
@@ -356,10 +382,10 @@ index 5665d9d2..008f1bf0 100644
      CommandOutputContext *outputContext() const
      {
 diff --git a/kcms/wayland/kcm_wayland.json b/kcms/wayland/kcm_wayland.json
-index 3a1a9ad1..572af87e 100644
+index d91fc5ac..45a7119e 100644
 --- a/kcms/wayland/kcm_wayland.json
 +++ b/kcms/wayland/kcm_wayland.json
-@@ -108,7 +108,7 @@
+@@ -112,7 +112,7 @@
          "Name[zh_CN]": "Wayland",
          "Name[zh_TW]": "Wayland"
      },
@@ -372,7 +398,7 @@ diff --git a/kcms/wayland/main.cpp b/kcms/wayland/main.cpp
 index 3a4825c7..4633927b 100644
 --- a/kcms/wayland/main.cpp
 +++ b/kcms/wayland/main.cpp
-@@ -16,7 +16,7 @@ public:
+@@ -16,7 +16,7 @@
      explicit KCMWayland(QObject *parent, const KPluginMetaData &data)
          : KQuickConfigModule(parent, data)
      {
@@ -382,10 +408,10 @@ index 3a4825c7..4633927b 100644
      CommandOutputContext *outputContext() const
      {
 diff --git a/kcms/xserver/kcm_xserver.json b/kcms/xserver/kcm_xserver.json
-index b22ecf03..e9240ce7 100644
+index ad35a453..af6ea47b 100644
 --- a/kcms/xserver/kcm_xserver.json
 +++ b/kcms/xserver/kcm_xserver.json
-@@ -147,7 +147,7 @@
+@@ -151,7 +151,7 @@
          "Name[zh_CN]": "X 服务器",
          "Name[zh_TW]": "X 伺服器"
      },
@@ -398,7 +424,7 @@ diff --git a/kcms/xserver/main.cpp b/kcms/xserver/main.cpp
 index df9af24a..e5983e22 100644
 --- a/kcms/xserver/main.cpp
 +++ b/kcms/xserver/main.cpp
-@@ -16,7 +16,7 @@ public:
+@@ -16,7 +16,7 @@
      explicit KCMXServer(QObject *parent, const KPluginMetaData &data)
          : KQuickConfigModule(parent, data)
      {
diff --git a/pkgs/kde/plasma/kinfocenter/default.nix b/pkgs/kde/plasma/kinfocenter/default.nix
index 27b7e2554824..49b5f3b2b240 100644
--- a/pkgs/kde/plasma/kinfocenter/default.nix
+++ b/pkgs/kde/plasma/kinfocenter/default.nix
@@ -6,11 +6,12 @@
   lib,
   libdisplay-info,
   libusb1,
+  libva-utils,
   lm_sensors,
   mesa-demos,
   mkKdeDerivation,
-  pkg-config,
   pciutils,
+  pkg-config,
   pulseaudio,
   qtgraphs,
   qttools,
@@ -31,11 +32,12 @@ let
     glxinfo = lib.getExe' mesa-demos "glxinfo";
     ip = lib.getExe' iproute2 "ip";
     lsblk = lib.getExe' util-linux "lsblk";
-    lspci = lib.getExe' pciutils "lspci";
     lscpu = lib.getExe' util-linux "lscpu";
+    lspci = lib.getExe' pciutils "lspci";
     pactl = lib.getExe' pulseaudio "pactl";
     qdbus = lib.getExe' qttools "qdbus";
     sensors = lib.getExe' lm_sensors "sensors";
+    vainfo = lib.getExe' libva-utils "vainfo";
     vulkaninfo = lib.getExe' vulkan-tools "vulkaninfo";
     waylandinfo = lib.getExe wayland-utils;
     xdpyinfo = lib.getExe xdpyinfo;
@@ -57,13 +59,15 @@ mkKdeDerivation {
 
   postPatch = ''
     substituteInPlace kcms/{firmware_security/fwupdmgr.sh,network/ip.sh} \
-      --replace-fail " aha " " ${lib.getExe aha} "
+      --replace-fail " aha " " ${tools.aha} "
   '';
 
-  extraNativeBuildInputs = [ pkg-config ];
+  extraNativeBuildInputs = [
+    pkg-config
+  ];
+
   extraBuildInputs = [
     qtgraphs
-
     libusb1
   ];
 
@@ -73,7 +77,7 @@ mkKdeDerivation {
   # the same directory, while it is actually located in a completely different
   # store path
   preFixup = ''
-    ln -sf ${systemsettings}/bin/systemsettings $out/bin/kinfocenter
+    ln -sf ${lib.getExe systemsettings} $out/bin/kinfocenter
   '';
 
   # Hardcoded as a QString, which is UTF-16 so Nix can't pick it up automatically
