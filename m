From: "Glib Shpychka" <23005347+gshpychka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ctranslate2: pass gencode flags to the CUDA build
Date: Wed, 01 Jul 2026 16:48:18 +0000
Message-ID: <537495.patch.e7992b5c96b0@nixpkgs.nixlore.dev>
In-Reply-To: <537495@nixpkgs.nixlore.dev>
References: <537495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537495/commits/e7992b5c96b00944dd78cd224f45d15dc9b49ed3
X-GitHub-Login: gshpychka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package uses CMake's legacy FindCUDA module, whose cuda_add_library
reads GPU arch flags only from CUDA_NVCC_FLAGS and ignores the
CMAKE_CUDA_ARCHITECTURES set by setupCudaHook. Since #536525 stopped
populating CUDA_NVCC_FLAGS, nvcc falls back to its default (sm_52 on
CUDA 12) and the fp16 AWQ kernels fail ptxas (need sm_53+). Feed the
configured gencode flags directly.
---
 pkgs/by-name/ct/ctranslate2/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ct/ctranslate2/package.nix b/pkgs/by-name/ct/ctranslate2/package.nix
index 35e175647aaf..721f02cb8720 100644
--- a/pkgs/by-name/ct/ctranslate2/package.nix
+++ b/pkgs/by-name/ct/ctranslate2/package.nix
@@ -84,6 +84,11 @@ stdenv'.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals (stdenv.hostPlatform.gcc.arch or null != null) [
     (lib.cmakeBool "ENABLE_CPU_DISPATCH" false)
+  ]
+  ++ lib.optionals withCUDA [
+    # The legacy FindCUDA path reads arch flags only from CUDA_NVCC_FLAGS, not
+    # setupCudaHook's CMAKE_CUDA_ARCHITECTURES; otherwise nvcc defaults to sm_52.
+    (lib.cmakeFeature "CUDA_NVCC_FLAGS" (lib.concatStringsSep ";" cudaPackages.flags.gencode))
   ];
 
   buildInputs =
