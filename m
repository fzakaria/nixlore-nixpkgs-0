From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] moonlight-qt: fix build on darwin
Date: Wed, 21 Oct 2026 01:40:35 +0000
Message-ID: <576632.patch.b4f380f90ba2@nixpkgs.nixlore.dev>
In-Reply-To: <576632@nixpkgs.nixlore.dev>
References: <576632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576632/commits/b4f380f90ba205d620438367097d7020c0e40614
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Avoid FFmpeg's Vulkan helper on darwin
- Use upstream libplacebo revision on darwin
- Use apple-sdk_15 on darwin

(cherry picked from commit 70656225efdfb1c84d7b526a34474431c7f61219)
---
 .../darwin-no-ffmpeg-vulkan.patch             | 29 ++++++++++++++++
 pkgs/by-name/mo/moonlight-qt/package.nix      | 33 ++++++++++++++++++-
 2 files changed, 61 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/mo/moonlight-qt/darwin-no-ffmpeg-vulkan.patch

diff --git a/pkgs/by-name/mo/moonlight-qt/darwin-no-ffmpeg-vulkan.patch b/pkgs/by-name/mo/moonlight-qt/darwin-no-ffmpeg-vulkan.patch
new file mode 100644
index 000000000000..756f61d33b7e
--- /dev/null
+++ b/pkgs/by-name/mo/moonlight-qt/darwin-no-ffmpeg-vulkan.patch
@@ -0,0 +1,29 @@
+--- a/app/streaming/video/ffmpeg-renderers/plvk.cpp
++++ b/app/streaming/video/ffmpeg-renderers/plvk.cpp
+@@ -55,7 +55,7 @@
+     DrmMasterLocker& operator=(DrmMasterLocker&&) noexcept = delete;
+ };
+ 
+-#if LIBAVUTIL_VERSION_INT < AV_VERSION_INT(60, 26, 100)
++#if LIBAVUTIL_VERSION_INT < AV_VERSION_INT(60, 26, 100) || defined(Q_OS_DARWIN)
+ static const char *k_OptionalDeviceExtensions[] = {
+     /* Misc or required by other extensions */
+     //VK_KHR_PORTABILITY_SUBSET_EXTENSION_NAME,
+@@ -366,7 +366,7 @@
+     vkParams.device = device;
+ 
+     if (m_HwDeviceType == AV_HWDEVICE_TYPE_VULKAN) {
+-#if LIBAVUTIL_VERSION_INT >= AV_VERSION_INT(60, 26, 100)
++#if LIBAVUTIL_VERSION_INT >= AV_VERSION_INT(60, 26, 100) && !defined(Q_OS_DARWIN)
+         vkParams.opt_extensions = av_vk_get_optional_device_extensions(&vkParams.num_opt_extensions);
+ #else
+         vkParams.opt_extensions = k_OptionalDeviceExtensions;
+@@ -382,7 +382,7 @@
+         m_Vulkan = pl_vulkan_create(m_Log, &vkParams);
+     }
+ 
+-#if LIBAVUTIL_VERSION_INT >= AV_VERSION_INT(60, 26, 100)
++#if LIBAVUTIL_VERSION_INT >= AV_VERSION_INT(60, 26, 100) && !defined(Q_OS_DARWIN)
+     av_free((void*)vkParams.opt_extensions);
+ #endif
+ 
diff --git a/pkgs/by-name/mo/moonlight-qt/package.nix b/pkgs/by-name/mo/moonlight-qt/package.nix
index 90ad4d2dd541..67f4cc684d7d 100644
--- a/pkgs/by-name/mo/moonlight-qt/package.nix
+++ b/pkgs/by-name/mo/moonlight-qt/package.nix
@@ -18,9 +18,30 @@
   libxkbcommon,
   wayland,
   libdrm,
+  apple-sdk_15,
   nix-update-script,
 }:
 
+let
+  # Moonlight-qt 6.2.0's MoltenVK renderer requires libplacebo's scRGB support,
+  # which is not in any release yet.
+  # Reuse the same libplacebo revision as upstream's macOS builds, see
+  # https://github.com/moonlight-stream/moonlight-qt-deps
+  # Remove this override once libplacebo provides PL_COLOR_TRC_SCRGB.
+  libplacebo' =
+    if stdenv.hostPlatform.isDarwin then
+      libplacebo.overrideAttrs (prev: {
+        version = "7.360.1-unstable-2026-10-01";
+        src = prev.src.override {
+          tag = null;
+          rev = "92b5ac6db79f4d680eb656692f7bf51e9606f42a";
+          hash = "sha256-cYX2Hn7I8zWz7yvHyvmlpC+YmoCMqD7ZJQktYp9MJhM=";
+        };
+      })
+    else
+      libplacebo;
+in
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "moonlight-qt";
   version = "6.2.0";
@@ -33,6 +54,12 @@ stdenv.mkDerivation (finalAttrs: {
     fetchSubmodules = true;
   };
 
+  patches = lib.optionals stdenv.hostPlatform.isDarwin [
+    # nixpkgs' ffmpeg on darwin is built without Vulkan, so it lacks
+    # av_vk_get_optional_device_extensions(). Use the static extension list.
+    ./darwin-no-ffmpeg-vulkan.patch
+  ];
+
   nativeBuildInputs = [
     qt6.qmake
     qt6.wrapQtAppsHook
@@ -45,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     SDL2_ttf
     ffmpeg
     libopus
-    libplacebo
+    libplacebo'
     qt6.qtdeclarative
     qt6.qtsvg
     openssl
@@ -59,6 +86,10 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.qtwayland
     wayland
     libdrm
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # The Metal renderer needs FP16 simd support, which is only in the macOS 15+ SDK.
+    apple-sdk_15
   ];
 
   qmakeFlags = [ "CONFIG+=disable-prebuilts" ];
