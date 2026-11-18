From: "81reap" <prayag.bhakar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xmrig-cuda-mo: fix build with CUDA 13
Date: Wed, 18 Nov 2026 01:40:46 +0000
Message-ID: <589722.patch.d73c62633b9f@nixpkgs.nixlore.dev>
In-Reply-To: <589722@nixpkgs.nixlore.dev>
References: <589722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589722/commits/d73c62633b9f3476781d6366b4d1315971e1e117
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The MoneroOcean fork has the same CUDA 13 failures as xmrig-cuda: [it builds for compute capability 5.0 and up by default](https://github.com/MoneroOcean/xmrig-cuda/blob/afeb39312b2bfbab2f9484f0ba3e5448429bf510/cmake/CUDA.cmake#L17-L61), and [reads `cudaDeviceProp::clockRate` and `memoryClockRate`](https://github.com/MoneroOcean/xmrig-cuda/blob/afeb39312b2bfbab2f9484f0ba3e5448429bf510/src/cuda_extra.cu#L607-L608).

Now we apply upstream's fix from xmrig/xmrig-cuda#216, which applies cleanly to the fork, and pass `cudaPackages.flags.cmakeCudaArchitecturesString` as `CUDA_ARCH`.

Assisted-By: Claude Opus 5.5

Ref: #587421
---
 pkgs/by-name/xm/xmrig-cuda-mo/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/xm/xmrig-cuda-mo/package.nix b/pkgs/by-name/xm/xmrig-cuda-mo/package.nix
index 8d9f6a688a4d..e70f66409725 100644
--- a/pkgs/by-name/xm/xmrig-cuda-mo/package.nix
+++ b/pkgs/by-name/xm/xmrig-cuda-mo/package.nix
@@ -27,6 +27,11 @@ cudaPackages.backendStdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/xmrig/xmrig-cuda/commit/d0065c315779b28f12944a74694f81e13fb01ece.patch";
       hash = "sha256-8lU3s2b1eh7fvcMze/FIiaURFrkypVGJisrE7w0aDM4=";
     })
+    # CUDA 13 support, on the dev branch after v6.22.1
+    (fetchpatch {
+      url = "https://github.com/xmrig/xmrig-cuda/commit/ac1556cb6b0bd3c78f8bd92d87e9b0be9171804f.patch";
+      hash = "sha256-oZsZyMCEM5GqefPRJgiZru6qQgEv2sRA7X/NMB3n7eY=";
+    })
   ];
   postPatch = ''
     substituteInPlace cmake/flags.cmake \
@@ -40,6 +45,7 @@ cudaPackages.backendStdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     "-DLIBCUDA_LIBRARY_DIR=${lib.getLib cudaPackages.cuda_cudart}/lib/stubs/"
+    (lib.cmakeFeature "CUDA_ARCH" cudaPackages.flags.cmakeCudaArchitecturesString)
   ];
 
   nativeBuildInputs = [
