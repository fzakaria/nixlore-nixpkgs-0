From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/35] cudaPackages.cudnn: only ignore libcuda for releases which need it
Date: Sun, 04 Oct 2026 14:24:47 +0000
Message-ID: <570160.patch.79c9525c3b9b@nixpkgs.nixlore.dev>
In-Reply-To: <570160@nixpkgs.nixlore.dev>
References: <570160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570160/commits/79c9525c3b9b19146020ffc31347e75ff6d2566c
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libcudnn_engines_runtime_compiled links directly against libcuda.so.1
from 9.27.0.

Document the 9.23+ change to static-linking compatibility, the CUDA 13
driver requirement since 9.26, and the CUDA_HOME requirement of the
causal Conv1d engines since 9.24.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../cuda-modules/packages/cudnn.nix           | 23 +++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/cudnn.nix b/pkgs/development/cuda-modules/packages/cudnn.nix
index 33b870f7097a..f7a68876382a 100644
--- a/pkgs/development/cuda-modules/packages/cudnn.nix
+++ b/pkgs/development/cuda-modules/packages/cudnn.nix
@@ -43,8 +43,9 @@ buildRedist (
       ${lib.getExe patchelf} ''${!outputLib:?}/lib/libcudnn_ops_infer.so --add-needed libcublas.so --add-needed libcublasLt.so
     '';
 
-    # libcudnn_engines_runtime_compiled links directly against the driver library, which is provided at runtime.
-    autoPatchelfIgnoreMissingDeps = [ "libcuda.so.1" ];
+    # From 9.27.0, libcudnn_engines_runtime_compiled links directly against the driver library, which is provided at
+    # runtime.
+    autoPatchelfIgnoreMissingDeps = lib.optionals (cudnnAtLeast "9.27") [ "libcuda.so.1" ];
 
     # CuDNN depends on libnvrtc.so at runtime, as mentioned here in one small error description
     # https://docs.nvidia.com/deeplearning/cudnn/backend/latest/api/cudnn-graph-library.html
@@ -73,6 +74,24 @@ buildRedist (
     #   We don't need to check the CUDA version to see if it falls within some supported range -- if a user decides
     #   to do static linking against some odd combination of CUDA 11 and cuDNN, that's on them.
     #
+    #   From 9.23.0, the forward compatibility promise covers only the dynamic build: the static build supports linking
+    #   only against the CUDA release it was built with (12.9 and 13.4.1 for 9.27.0).
+    #
+    # NOTE:
+    #
+    #   From 9.26.0, the build for CUDA 13 requires Linux driver 615.71.09 or newer (9.25.1 and earlier required
+    #   580.65.06 or newer, matching the CUDA 13 minor version compatibility requirement; the 9.25.0 preview release
+    #   required 615 or newer). The driver is not known at evaluation time, so we cannot assert on it.
+    #
+    # NOTE:
+    #
+    #   From 9.24.0, the causal Conv1d engines are compiled at runtime with NVRTC and locate the CUDA headers they need
+    #   through the CUDA_HOME, CUDA_PATH, or CUDA_ROOT environment variables, which must point to a CUDA Toolkit
+    #   installation (e.g., cudaPackages.cudatoolkit).
+    #
+    #   https://docs.nvidia.com/deeplearning/cudnn/backend/latest/reference/support-matrix.html
+    #   https://docs.nvidia.com/deeplearning/cudnn/backend/latest/release-notes.html
+    #
     platformAssertions =
       let
         # Create variables and use logical OR to allow short-circuiting.
