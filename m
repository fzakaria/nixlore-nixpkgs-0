From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] onnxruntime: 1.22.2 -> 1.23.1
Date: Mon, 12 Jan 2026 08:32:40 +0000
Message-ID: <450587.c3737394750@nixpkgs.nixlore.dev>
In-Reply-To: <450587@nixpkgs.nixlore.dev>
References: <450587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450587#issuecomment-3737394750
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
index 6b5707153ead..5291f6c15214 100644
--- a/pkgs/by-name/on/onnxruntime/package.nix
+++ b/pkgs/by-name/on/onnxruntime/package.nix
@@ -201,6 +201,8 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     rocmPackages.hipfft
     rocmPackages.hiprand
     rocmPackages.hipsparse
+    rocmPackages.migraphx
+    rocmPackages.hipblaslt
     rocmPackages.rocblas
     rocmPackages.rocprim
     rocmPackages.rocrand
@@ -257,7 +259,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "onnxruntime_USE_FULL_PROTOBUF" withFullProtobuf)
     (lib.cmakeBool "onnxruntime_USE_CUDA" cudaSupport)
     (lib.cmakeBool "onnxruntime_USE_NCCL" (cudaSupport && ncclSupport))
-    (lib.cmakeBool "onnxruntime_USE_ROCM" rocmSupport)
+    (lib.cmakeBool "onnxruntime_USE_MIGRAPHX" rocmSupport)
     (lib.cmakeBool "onnxruntime_ENABLE_LTO" (!cudaSupport || cudaPackages.cudaOlder "12.8"))
   ]
   ++ lib.optionals (effectiveStdenv.cc.isClang || rocmSupport) [
@@ -293,6 +295,8 @@ effectiveStdenv.mkDerivation (finalAttrs: {
       rocmPackages.hipblas
       rocmPackages.hipcub
       rocmPackages.hiprand
+      rocmPackages.migraphx
+      rocmPackages.hipblaslt
       rocmPackages.hipsparse
       rocmPackages.rocblas
       rocmPackages.rocprim
```
Diff to a728e6771e7e048ce5ecf02043a4ec8777608390 is roughly the above but I'm taking notes from arch derivation. Best to see what LunNova suggests.
