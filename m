From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.flashinfer-python: fix trtllm_gemm_runner build with GCC 16
Date: Wed, 04 Nov 2026 23:26:29 +0000
Message-ID: <583378.patch.e20a73266f58@nixpkgs.nixlore.dev>
In-Reply-To: <583378@nixpkgs.nixlore.dev>
References: <583378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583378/commits/e20a73266f580280d36d7707ac4b2d1884d05122
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

trtllmGen_gemm_export/GemmInterface.h (shipped in flashinfer-cubin) uses std::reference_wrapper
without including <functional>, which GCC 16's libstdc++ no longer brings in transitively:
  error: incomplete type "std::reference_wrapper<gemm::gemm::GemmInterface::ModuleCache>" is not allowed

Include it in trtllm_gemm_runner.cu before that header.
---
 .../flashinfer-python/default.nix              |  4 ++++
 .../gemm-interface-include-functional.patch    | 18 ++++++++++++++++++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/python-modules/flashinfer-python/gemm-interface-include-functional.patch

diff --git a/pkgs/development/python-modules/flashinfer-python/default.nix b/pkgs/development/python-modules/flashinfer-python/default.nix
index ec5bd99508e8..82e6aada37aa 100644
--- a/pkgs/development/python-modules/flashinfer-python/default.nix
+++ b/pkgs/development/python-modules/flashinfer-python/default.nix
@@ -66,6 +66,10 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     #   PermissionError: [Errno 13] Permission denied: '.../flashinfer_cubin/cubins/flashinfer'
     # Use FLASHINFER_GEN_SRC_DIR instead, like the other trtllm-gen modules.
     ./trtllm-gen-routing-symlink-in-gen-src-dir.patch
+
+    # trtllmGen_gemm_export/GemmInterface.h misses `#include <functional>`:
+    #   error: incomplete type "std::reference_wrapper<...::ModuleCache>" is not allowed
+    ./gemm-interface-include-functional.patch
   ];
 
   build-system = [
diff --git a/pkgs/development/python-modules/flashinfer-python/gemm-interface-include-functional.patch b/pkgs/development/python-modules/flashinfer-python/gemm-interface-include-functional.patch
new file mode 100644
index 000000000000..a28fa322be52
--- /dev/null
+++ b/pkgs/development/python-modules/flashinfer-python/gemm-interface-include-functional.patch
@@ -0,0 +1,18 @@
+trtllmGen_gemm_export/GemmInterface.h (shipped in flashinfer-cubin) uses std::reference_wrapper
+without including <functional>. With GCC 16's libstdc++, nothing included before it in
+trtllm_gemm_runner.cu provides it:
+  error: incomplete type "std::reference_wrapper<gemm::gemm::GemmInterface::ModuleCache>" is not allowed
+Include it before that header.
+
+--- a/csrc/trtllm_gemm_runner.cu
++++ b/csrc/trtllm_gemm_runner.cu
+@@ -23,6 +23,9 @@
+ #include "flashinfer/exception.h"
+ #include "flashinfer/trtllm/common.h"
+ #include "flashinfer/trtllm/gemm/trtllmGen_gemm_export/Enums.h"
++// GemmInterface.h uses std::reference_wrapper without including <functional>
++#include <functional>
++
+ #include "flashinfer/trtllm/gemm/trtllmGen_gemm_export/GemmInterface.h"
+ #include "flashinfer/trtllm/gemm/trtllmGen_gemm_export/trtllm/gen/DtypeDecl.h"
+ #include "flashinfer/trtllm/gemm/trtllmGen_gemm_export/trtllm/gen/SfLayoutDecl.h"
