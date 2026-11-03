From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.torch: add useStaticNccl option
Date: Tue, 03 Nov 2026 23:56:26 +0000
Message-ID: <582897.patch.8752f6216a87@nixpkgs.nixlore.dev>
In-Reply-To: <582897@nixpkgs.nixlore.dev>
References: <582897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582897/commits/8752f6216a876606b899b02b98979a642af3a3e6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/torch/source/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index 8562a890677d..62ab4921b55a 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -25,6 +25,9 @@
   magma-cuda-static,
   # Use the system NCCL as long as we're targeting CUDA on a supported platform.
   useSystemNccl ? (cudaSupport && cudaPackages.nccl.meta.available || rocmSupport),
+  # Set to false to link libnccl.so dynamically (like the PyPI and NGC builds), so that extensions
+  # linking NCCL themselves (e.g. DeepEP) share the same NCCL instance as torch.
+  useStaticNccl ? true,
   withNvshmem ? (cudaSupport && cudaPackages.libnvshmem.meta.available),
   withCusparselt ? (cudaSupport && cudaPackages.libcusparse_lt.meta.available),
   withCufile ? (cudaSupport && cudaPackages.libcufile.meta.available),
@@ -493,7 +496,7 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
     USE_NCCL = setBool useSystemNccl;
     USE_SYSTEM_NCCL = finalAttrs.env.USE_NCCL;
     # Only read by FindNCCL.cmake (CUDA). ROCm finds RCCL through External/rccl.cmake.
-    USE_STATIC_NCCL = setBool (useSystemNccl && cudaSupport);
+    USE_STATIC_NCCL = setBool (useSystemNccl && cudaSupport && useStaticNccl);
 
     USE_NVSHMEM = setBool withNvshmem;
 
@@ -628,7 +631,7 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
     ++ lists.optionals useSystemNccl [
       # Some platforms do not support NCCL (i.e., Jetson)
       (lib.getDev nccl) # Provides nccl.h
-      (lib.getOutput "static" nccl) # Provides static library
+      (if useStaticNccl then lib.getOutput "static" nccl else lib.getLib nccl)
     ]
     ++ lists.optionals withNvshmem [
       cudaPackages.libnvshmem
