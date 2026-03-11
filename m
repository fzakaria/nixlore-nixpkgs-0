From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] onnxruntime: enable ROCm/HIP execution provider
Date: Wed, 11 Mar 2026 19:35:09 +0000
Message-ID: <499005.patch.9b11309ff407@nixpkgs.nixlore.dev>
In-Reply-To: <499005@nixpkgs.nixlore.dev>
References: <499005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499005/commits/9b11309ff407955c65a1538437d81d2d293a1889
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously only the MIGraphX execution provider was built when
`rocmSupport = true`. This adds `onnxruntime_USE_ROCM` to also build
the ROCm/HIP execution provider (`libonnxruntime_providers_rocm.so`).

The MIGraphX EP has a known LLVM symbol conflict with Mesa's VA-API
driver, making it unusable in applications that combine GPU video
decoding with ONNX inference. The ROCm EP provides a direct HIP-based
inference path without this issue.

Both providers are now built, letting users choose at runtime.
---
 pkgs/by-name/on/onnxruntime/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
index 097e54955b37..67feff7a4b62 100644
--- a/pkgs/by-name/on/onnxruntime/package.nix
+++ b/pkgs/by-name/on/onnxruntime/package.nix
@@ -270,6 +270,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "onnxruntime_USE_FULL_PROTOBUF" withFullProtobuf)
     (lib.cmakeBool "onnxruntime_USE_CUDA" cudaSupport)
     (lib.cmakeBool "onnxruntime_USE_NCCL" (cudaSupport && ncclSupport))
+    (lib.cmakeBool "onnxruntime_USE_ROCM" rocmSupport)
     (lib.cmakeBool "onnxruntime_USE_MIGRAPHX" rocmSupport)
     (lib.cmakeBool "onnxruntime_ENABLE_LTO" (!cudaSupport || cudaPackages.cudaOlder "12.8"))
   ]
