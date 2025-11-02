From: "Simonas Kazlauskas" <git@kazlauskas.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] onnxruntime: fix linking failure with openvino
Date: Sun, 02 Nov 2025 09:40:39 +0000
Message-ID: <457745.patch.890d334a7d09@nixpkgs.nixlore.dev>
In-Reply-To: <457745@nixpkgs.nixlore.dev>
References: <457745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457745/commits/890d334a7d09888a43a933537838faf4f89369af
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also disable broken immich tests
---
 .../im/immich-machine-learning/package.nix    |  8 +++++
 ...1-use-constexpr-for-constexpr-things.patch | 34 +++++++++++++++++++
 pkgs/by-name/on/onnxruntime/package.nix       |  2 ++
 3 files changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/on/onnxruntime/0001-use-constexpr-for-constexpr-things.patch

diff --git a/pkgs/by-name/im/immich-machine-learning/package.nix b/pkgs/by-name/im/immich-machine-learning/package.nix
index 92bf2b833aab..841b5ad29517 100644
--- a/pkgs/by-name/im/immich-machine-learning/package.nix
+++ b/pkgs/by-name/im/immich-machine-learning/package.nix
@@ -57,6 +57,14 @@ python.pkgs.buildPythonApplication rec {
   # inside the nix build sandbox.
   doCheck = stdenv.buildPlatform.system != "aarch64-linux";
 
+  disabledTests = [
+    # These tests fail with OpenVINO-enabled onnxruntime
+    # (https://github.com/immich-app/immich/issues/23456)
+    "test_recognition"
+    "test_recognition_adds_batch_axis_for_ort"
+    "test_recognition_does_not_add_batch_axis_if_exists"
+  ];
+
   nativeCheckInputs = with python.pkgs; [
     httpx
     pytest-asyncio
diff --git a/pkgs/by-name/on/onnxruntime/0001-use-constexpr-for-constexpr-things.patch b/pkgs/by-name/on/onnxruntime/0001-use-constexpr-for-constexpr-things.patch
new file mode 100644
index 000000000000..5809fe172e6a
--- /dev/null
+++ b/pkgs/by-name/on/onnxruntime/0001-use-constexpr-for-constexpr-things.patch
@@ -0,0 +1,34 @@
+From 1a24a500a59f0b70d6ee78c90acea21b737cb21f Mon Sep 17 00:00:00 2001
+From: Simonas Kazlauskas <git@kazlauskas.me>
+Date: Sat, 1 Nov 2025 01:21:06 +0200
+Subject: [PATCH] use constexpr for constexpr things
+
+ref https://github.com/microsoft/onnxruntime/issues/26283
+---
+ include/onnxruntime/core/framework/ortdevice.h | 10 +++++-----
+ 1 file changed, 5 insertions(+), 5 deletions(-)
+
+diff --git a/include/onnxruntime/core/framework/ortdevice.h b/include/onnxruntime/core/framework/ortdevice.h
+index adade482f6..5ba2a3e405 100644
+--- a/include/onnxruntime/core/framework/ortdevice.h
++++ b/include/onnxruntime/core/framework/ortdevice.h
+@@ -13,11 +13,11 @@ struct OrtDevice {
+   using DeviceId = int16_t;
+ 
+   // Pre-defined device types.
+-  static const DeviceType CPU = 0;
+-  static const DeviceType GPU = 1;  // Nvidia or AMD
+-  static const DeviceType FPGA = 2;
+-  static const DeviceType NPU = 3;  // Ascend
+-  static const DeviceType DML = 4;
++  static constexpr DeviceType CPU = 0;
++  static constexpr DeviceType GPU = 1;  // Nvidia or AMD
++  static constexpr DeviceType FPGA = 2;
++  static constexpr DeviceType NPU = 3;  // Ascend
++  static constexpr DeviceType DML = 4;
+ 
+   struct MemType {
+     // Pre-defined memory types.
+-- 
+2.51.0
+
diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
index c5483ff3ac6d..643683e1f4c4 100644
--- a/pkgs/by-name/on/onnxruntime/package.nix
+++ b/pkgs/by-name/on/onnxruntime/package.nix
@@ -106,6 +106,8 @@ effectiveStdenv.mkDerivation rec {
     # https://github.com/microsoft/onnxruntime/pull/15661
     # https://github.com/microsoft/onnxruntime/pull/20509
     ./cpuinfo-logging.patch
+    # Fixes build against OpenVINO. Remove when no longer applies as it'll be fixed upstream
+    ./0001-use-constexpr-for-constexpr-things.patch
   ]
   ++ lib.optionals cudaSupport [
     # We apply the referenced 1064.patch ourselves to our nix dependency.
