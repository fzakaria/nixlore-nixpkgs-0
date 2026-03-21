From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] eden: 0.1.1 -> 0.2.0
Date: Sat, 21 Mar 2026 14:26:37 +0000
Message-ID: <501957.patch.45a63d3b31be@nixpkgs.nixlore.dev>
In-Reply-To: <501957@nixpkgs.nixlore.dev>
References: <501957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501957/commits/45a63d3b31bea7db459b70b566038bed3e9f5724
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 .../ed/eden/aarch64-disable-fastmem.patch     | 13 --------
 pkgs/by-name/ed/eden/nx_tzdb.nix              |  4 +--
 pkgs/by-name/ed/eden/package.nix              | 32 +++++++++++--------
 3 files changed, 20 insertions(+), 29 deletions(-)
 delete mode 100644 pkgs/by-name/ed/eden/aarch64-disable-fastmem.patch

diff --git a/pkgs/by-name/ed/eden/aarch64-disable-fastmem.patch b/pkgs/by-name/ed/eden/aarch64-disable-fastmem.patch
deleted file mode 100644
index de9a50a070c9..000000000000
--- a/pkgs/by-name/ed/eden/aarch64-disable-fastmem.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/common/settings.cpp b/src/common/settings.cpp
-index 2c88356888..96198006b7 100644
---- a/src/common/settings.cpp
-+++ b/src/common/settings.cpp
-@@ -176,7 +176,7 @@ bool IsFastmemEnabled() {
-     if (values.cpu_accuracy.GetValue() == CpuAccuracy::Unsafe) {
-         return bool(values.cpuopt_unsafe_host_mmu);
-     }
--#if !defined(__APPLE__) && !defined(__linux__) && !defined(__ANDROID__) && !defined(_WIN32)
-+#if !defined(__APPLE__) && !defined(__linux__) && !defined(__ANDROID__) && !defined(_WIN32) || (defined(__linux__) && defined(__aarch64__))
-     return false;
- #else
-     return true;
diff --git a/pkgs/by-name/ed/eden/nx_tzdb.nix b/pkgs/by-name/ed/eden/nx_tzdb.nix
index 03dd774c7507..9c47643448dc 100644
--- a/pkgs/by-name/ed/eden/nx_tzdb.nix
+++ b/pkgs/by-name/ed/eden/nx_tzdb.nix
@@ -8,14 +8,14 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "tzdb_to_nx";
-  version = "120226";
+  version = "230326";
 
   src = fetchFromGitea {
     domain = "git.crueter.xyz";
     owner = "misc";
     repo = "tzdb_to_nx";
     tag = finalAttrs.version;
-    hash = "sha256-egPu8UVbj73RQ0Z5JMTjd5HVdy47WTfkUMlQaS0wUTg=";
+    hash = "sha256-koz7C63oHVfrhrf9lfdUqw6idJWi21XRKQnb5PdoEb4=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ed/eden/package.nix b/pkgs/by-name/ed/eden/package.nix
index c6855f08a11b..4d27d0f2e7c0 100644
--- a/pkgs/by-name/ed/eden/package.nix
+++ b/pkgs/by-name/ed/eden/package.nix
@@ -10,6 +10,7 @@
   cubeb,
   enet,
   fetchFromGitea,
+  fetchpatch,
   fetchurl,
   ffmpeg-headless,
   fmt,
@@ -21,8 +22,6 @@
   libopus,
   libusb1,
   lz4,
-  mcl-cpp-utility-lib,
-  mbedtls,
   nlohmann_json,
   oaknut,
   openssl,
@@ -33,7 +32,6 @@
   simpleini,
   sirit,
   spirv-headers,
-  spirv-tools,
   stb,
   unordered_dense,
   vulkan-headers,
@@ -59,16 +57,30 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "eden";
-  version = "0.1.1";
+  version = "0.2.0";
 
   src = fetchFromGitea {
     domain = "git.eden-emu.dev";
     owner = "eden-emu";
     repo = "eden";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tkro7ZHgn2809Utf/Li5+OiseywyQKH15eqphxlJZQQ=";
+    hash = "sha256-Q/tJP6AHAtW9AXn9G+8dF4oTlKDfNHN4cuTKXtYq0T8=";
   };
 
+  patches = [
+    (fetchpatch {
+      # httplib uses `SameMinorVersion` compatibility for its CMake files which
+      # makes it reject the nixpkgs version which is newer
+      name = "revert-httplib-version-specification.patch";
+      url = "https://git.eden-emu.dev/eden-emu/eden/commit/9c13c71da8dcc37d03fc53bc3bc16978a65fd8f2.patch";
+      hash = "sha256-g7q40BDb9TKE8eudBS7Smajq5EYCzxSemZgsl2ialJo=";
+      revert = true;
+    })
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     ninja
@@ -94,23 +106,21 @@ stdenv.mkDerivation (finalAttrs: {
     libusb1
     # intentionally omitted: LLVM - heavy, only used for stack traces in the debugger
     lz4
-    mcl-cpp-utility-lib
     nlohmann_json
     openssl
     qt6.qtbase
     qt6.qtmultimedia
     qt6.qtwayland
     qt6.qtwebengine
+    qt6.qtcharts
     # intentionally omitted: renderdoc - heavy, developer only
     SDL2
     stb
     simpleini
-    spirv-tools
     spirv-headers
     vulkan-headers
     vulkan-memory-allocator
     vulkan-utility-libraries
-    mbedtls
     sirit
     unordered_dense
     zlib
@@ -123,11 +133,6 @@ stdenv.mkDerivation (finalAttrs: {
     oaknut
   ];
 
-  patches = [
-    # https://git.eden-emu.dev/eden-emu/eden/issues/3484
-    ./aarch64-disable-fastmem.patch
-  ];
-
   doCheck = true;
 
   checkInputs = [
@@ -135,7 +140,6 @@ stdenv.mkDerivation (finalAttrs: {
     oaknut
   ];
 
-  __structuredAttrs = true;
   cmakeFlags = [
     (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doCheck)
     (lib.cmakeBool "YUZU_TESTS" false) # some timer tests are flaky
