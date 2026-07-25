From: "Samiser" <github@me.samiser.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.setupCudaHook: include nvcc in CUDAToolkit_ROOT
Date: Sat, 25 Jul 2026 09:07:48 +0000
Message-ID: <545542.patch.7990e968cb8d@nixpkgs.nixlore.dev>
In-Reply-To: <545542@nixpkgs.nixlore.dev>
References: <545542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545542/commits/7990e968cb8d784d87113e4af7a32e8ee4d456ec
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cuda-modules/packages/setupCudaHook/setup-cuda-hook.sh   | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/cuda-modules/packages/setupCudaHook/setup-cuda-hook.sh b/pkgs/development/cuda-modules/packages/setupCudaHook/setup-cuda-hook.sh
index df43187b703d..03f98bf3a409 100644
--- a/pkgs/development/cuda-modules/packages/setupCudaHook/setup-cuda-hook.sh
+++ b/pkgs/development/cuda-modules/packages/setupCudaHook/setup-cuda-hook.sh
@@ -55,6 +55,11 @@ setupCUDAToolkit_ROOT() {
     fi
   done
 
+  local nvccExe
+  if nvccExe="$(type -P nvcc)"; then
+    addToSearchPathWithCustomDelimiter ";" CUDAToolkit_ROOT "${nvccExe%/bin/nvcc}"
+  fi
+
   # Use array form so semicolon-separated lists are passed safely.
   if [[ -n ${CUDAToolkit_INCLUDE_DIR-} ]]; then
     cmakeFlagsArray+=("-DCUDAToolkit_INCLUDE_DIR=${CUDAToolkit_INCLUDE_DIR}")
