From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] onnxruntime: correct cudnn-frontend usage
Date: Fri, 28 Nov 2025 14:33:54 +0000
Message-ID: <465956.patch.6626d4f072c9@nixpkgs.nixlore.dev>
In-Reply-To: <465956@nixpkgs.nixlore.dev>
References: <465956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465956/commits/6626d4f072c94b7931964ca58047589f70b6d8d2
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
(cherry picked from commit bfff3cfa16ab257d87ab8c29d55f05e57bd3d7b7)
---
 pkgs/by-name/on/onnxruntime/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
index a15dc8cf0d95..d6410b0b0c9e 100644
--- a/pkgs/by-name/on/onnxruntime/package.nix
+++ b/pkgs/by-name/on/onnxruntime/package.nix
@@ -128,7 +128,6 @@ effectiveStdenv.mkDerivation rec {
   )
   ++ lib.optionals cudaSupport [
     cudaPackages.cuda_nvcc
-    cudaPackages.cudnn-frontend
     removeReferencesTo
   ]
   ++ lib.optionals isCudaJetson [
@@ -167,6 +166,7 @@ effectiveStdenv.mkDerivation rec {
       libcusparse # cusparse.h
       libcufft # cufft.h
       cudnn # cudnn.h
+      cudnn-frontend
       cuda_cudart
     ]
     ++ lib.optionals ncclSupport [ nccl ]
@@ -241,6 +241,8 @@ effectiveStdenv.mkDerivation rec {
     (lib.cmakeBool "onnxruntime_ENABLE_PYTHON" true)
   ]
   ++ lib.optionals cudaSupport [
+    # Werror and cudnn_frontend deprecations make for a bad time.
+    "--compile-no-warning-as-error"
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_CUTLASS" "${cutlass}")
     (lib.cmakeFeature "onnxruntime_CUDNN_HOME" "${cudaPackages.cudnn}")
     (lib.cmakeFeature "CMAKE_CUDA_ARCHITECTURES" cudaArchitecturesString)
