From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-llvm: replace vendored patch with fetchpatch
Date: Sun, 01 Nov 2026 23:32:10 +0000
Message-ID: <582000.patch.a7575b931767@nixpkgs.nixlore.dev>
In-Reply-To: <582000@nixpkgs.nixlore.dev>
References: <582000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582000/commits/a7575b93176701391b26463afa65130237e7252f
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../in/intel-llvm/ambiguous-ipc-put.patch     | 47 -------------------
 pkgs/by-name/in/intel-llvm/unwrapped.nix      |  6 ++-
 2 files changed, 5 insertions(+), 48 deletions(-)
 delete mode 100644 pkgs/by-name/in/intel-llvm/ambiguous-ipc-put.patch

diff --git a/pkgs/by-name/in/intel-llvm/ambiguous-ipc-put.patch b/pkgs/by-name/in/intel-llvm/ambiguous-ipc-put.patch
deleted file mode 100644
index 2dbc7762d11c..000000000000
--- a/pkgs/by-name/in/intel-llvm/ambiguous-ipc-put.patch
+++ /dev/null
@@ -1,47 +0,0 @@
-From 46dfb68bae2ad5386763a08bd5c4a8ccde5fcf09 Mon Sep 17 00:00:00 2001
-From: Skye Soss <skye@soss.website>
-Date: Mon, 26 Oct 2026 11:28:19 -0500
-Subject: [PATCH] [SYCL] Fix ambiguous ipc put() calls with GCC 16 in C++20
- mode
-
-With GCC 16 and -std=c++20, ipc_event.hpp and ipc_physical_memory.hpp
-fail to compile:
-
-  error: call of overloaded 'put(ipc::handle&, sycl::_V1::context&)' is ambiguous
-
-The friend declarations in ipc::handle make memory::put,
-physical_memory::put and event::put all visible through ADL. Qualify
-the calls, like ipc::memory::put already does.
-
-Assisted-By: LLM
----
- sycl/include/sycl/ext/oneapi/experimental/ipc_event.hpp         | 2 +-
- .../sycl/ext/oneapi/experimental/ipc_physical_memory.hpp        | 2 +-
- 2 files changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/sycl/include/sycl/ext/oneapi/experimental/ipc_event.hpp b/sycl/include/sycl/ext/oneapi/experimental/ipc_event.hpp
-index f84867fe7aea5..9e2181373e637 100644
---- a/sycl/include/sycl/ext/oneapi/experimental/ipc_event.hpp
-+++ b/sycl/include/sycl/ext/oneapi/experimental/ipc_event.hpp
-@@ -44,7 +44,7 @@ namespace ext::oneapi::experimental::ipc::event {
- inline void put(handle &IpcHandle) {
-   sycl::device Dev;
-   sycl::context Ctx = Dev.get_platform().khr_get_default_context();
--  return put(IpcHandle, Ctx);
-+  return ipc::event::put(IpcHandle, Ctx);
- }
- 
- inline sycl::event open(const ipc::handle_data_t &HandleData,
-diff --git a/sycl/include/sycl/ext/oneapi/experimental/ipc_physical_memory.hpp b/sycl/include/sycl/ext/oneapi/experimental/ipc_physical_memory.hpp
-index 9c2576231641d..b1c2269f096d2 100644
---- a/sycl/include/sycl/ext/oneapi/experimental/ipc_physical_memory.hpp
-+++ b/sycl/include/sycl/ext/oneapi/experimental/ipc_physical_memory.hpp
-@@ -43,7 +43,7 @@ __SYCL_EXPORT void put(handle &ipc_handle, const sycl::context &ctx);
- inline void put(handle &ipc_handle) {
-   sycl::device Dev;
-   sycl::context Ctx = Dev.get_platform().khr_get_default_context();
--  return put(ipc_handle, Ctx);
-+  return ipc::physical_memory::put(ipc_handle, Ctx);
- }
- 
- inline physical_mem open(const ipc::handle_data_t &HandleData,
diff --git a/pkgs/by-name/in/intel-llvm/unwrapped.nix b/pkgs/by-name/in/intel-llvm/unwrapped.nix
index 2a4bc6d4103a..aa9a359b6c81 100644
--- a/pkgs/by-name/in/intel-llvm/unwrapped.nix
+++ b/pkgs/by-name/in/intel-llvm/unwrapped.nix
@@ -9,6 +9,7 @@
   # Regular dependencies
   lib,
   stdenv,
+  fetchpatch,
   cmake,
   ninja,
   python3,
@@ -166,7 +167,10 @@ stdenv.mkDerivation (finalAttrs: {
     # the friend declarations on ipc::handle, which GCC rejects as ambiguous in
     # C++20 mode, breaking any host code that includes <sycl/sycl.hpp>.
     # Upstream PR: https://github.com/intel/llvm/pull/23628
-    ./ambiguous-ipc-put.patch
+    (fetchpatch {
+      url = "https://github.com/intel/llvm/commit/1e92a880fb2d85dfcd0046443cb938ccf4280049.patch";
+      hash = "sha256-JH5HUYvJFv2cdyNdDMi+46iR9gWuSij+mvPbdwPWr2E=";
+    })
   ];
 
   postPatch = ''
