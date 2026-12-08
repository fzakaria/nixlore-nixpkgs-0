From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.torch: fix nvshmem 3.3.9 compatibility
Date: Tue, 08 Dec 2026 10:40:07 +0000
Message-ID: <599174.patch.f1083aa2b41e@nixpkgs.nixlore.dev>
In-Reply-To: <599174@nixpkgs.nixlore.dev>
References: <599174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599174/commits/f1083aa2b41efe8263a70f3a8c8fbb5246daa80f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torch/source/default.nix         | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index 7f7c763ccb8c..93d8d5da4502 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -456,6 +456,19 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
     + lib.optionalString cudaSupport ''
       rm cmake/Modules/FindCUDAToolkit.cmake
     ''
+    # NVSHMEM 3.9 moved host/nvshmem{,x}_api.h to c_api/.
+    # Use nvshmem_host.h instead, which exists since NVSHMEM 3.3.9.
+    + lib.optionalString withNvshmem ''
+      for f in torch/csrc/distributed/c10d/symm_mem/{NVSHMEMSymmetricMemory.cpp,nvshmem_team_manager.hpp}; do
+        substituteInPlace "$f" \
+          --replace-fail \
+            "#include <host/nvshmem_api.h>" \
+            "#include <nvshmem_host.h>" \
+          --replace-fail \
+            "#include <host/nvshmemx_api.h>" \
+            ""
+      done
+    ''
     # Otherwise, torch compile will fail at runtime if openmp is not available
     #   torch._inductor.exc.InductorError: CppCompileError: C++ compile error
     #   fatal error: 'omp.h' file not found
