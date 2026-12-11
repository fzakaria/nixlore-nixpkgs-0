From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixl: 1.5.2 -> 1.6.0
Date: Fri, 11 Dec 2026 09:39:27 +0000
Message-ID: <600707.patch.3bc00082a97f@nixpkgs.nixlore.dev>
In-Reply-To: <600707@nixpkgs.nixlore.dev>
References: <600707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600707/commits/3bc00082a97fec0fcb719d50547a8c83fe32b99b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ai-dynamo/nixl/compare/v1.5.2...v1.6.0

Changelog: https://github.com/ai-dynamo/nixl/releases/tag/v1.6.0
---
 pkgs/by-name/ni/nixl/package.nix | 39 +++++++++-----------------------
 1 file changed, 11 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/ni/nixl/package.nix b/pkgs/by-name/ni/nixl/package.nix
index 04405d8555cd..7aa4b31e9afa 100644
--- a/pkgs/by-name/ni/nixl/package.nix
+++ b/pkgs/by-name/ni/nixl/package.nix
@@ -15,8 +15,10 @@
   abseil-cpp,
   asio,
   aws-sdk-cpp,
+  hiredis,
   hwloc,
   libaio,
+  libevent,
   libfabric,
   liburing,
   numactl,
@@ -37,7 +39,7 @@ let
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "nixl";
-  version = "1.5.2";
+  version = "1.6.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -46,31 +48,14 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     owner = "ai-dynamo";
     repo = "nixl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SUZm9CtmDgzJA8DoFtyGKkM4nho0gYYoqBH6x6jR97o=";
+    hash = "sha256-gDjfcwCapjK1ZIvFevYId1qZ7gLjlhIOtVcP43j4BWs=";
   };
 
-  postPatch =
-    # Fix deprecated abseil-cpp Mutex API (Lock/Unlock/ReaderLock/ReaderUnlock
-    # replaced by lock/unlock/lock_shared/unlock_shared in abseil 20260107)
-    ''
-      substituteInPlace src/core/sync.h \
-        --replace-fail 'm.Lock()' 'm.lock()' \
-        --replace-fail 'm.Unlock()' 'm.unlock()' \
-        --replace-fail 'm.ReaderLock()' 'm.lock_shared()' \
-        --replace-fail 'm.ReaderUnlock()' 'm.unlock_shared()'
-    ''
-    # asio 1.38 removed the deprecated io_context::post() member function
-    + ''
-      substituteInPlace src/plugins/ucx/ucx_backend.cpp \
-        --replace-fail \
-          'io_->post(' \
-          'asio::post(*io_, '
-    ''
-    # Fix GDS plugin: Nix uses lib/ not lib64/
-    + ''
-      substituteInPlace src/plugins/cuda_gds/meson.build \
-        --replace-fail "'/lib64'" "'/lib'"
-    '';
+  # Fix GDS plugin: Nix uses lib/ not lib64/
+  postPatch = ''
+    substituteInPlace src/plugins/cuda_gds/meson.build \
+      --replace-fail "'/lib64'" "'/lib'"
+  '';
 
   nativeBuildInputs = [
     cmake
@@ -89,8 +74,10 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     abseil-cpp
     asio
     aws-sdk-cpp
+    hiredis
     hwloc
     libaio
+    libevent
     libfabric
     liburing
     numactl
@@ -120,10 +107,6 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     (lib.mesonOption "cudapath_lib" "${lib.getLib cudaPackages.cuda_cudart}/lib")
     (lib.mesonOption "gds_path" (lib.getInclude cudaPackages.cuda_cudart).outPath)
 
-    # Override C++17 -> C++20: taskflow 4.0 headers require C++20 features
-    # (std::bit_ceil, std::atomic::wait/notify, std::atomic_flag::test, etc.)
-    (lib.mesonOption "cpp_std" "c++20")
-
     # Disable -Werror to prevent false positives from stricter GCC 15 -Wmaybe-uninitialized
     (lib.mesonOption "werror" "false")
   ];
