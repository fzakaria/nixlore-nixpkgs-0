From: "81reap" <prayag.bhakar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xmrig-cuda: fix build with CUDA 13
Date: Wed, 18 Nov 2026 01:40:45 +0000
Message-ID: <589722.patch.afe2f28f7ae0@nixpkgs.nixlore.dev>
In-Reply-To: <589722@nixpkgs.nixlore.dev>
References: <589722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589722/commits/afe2f28f7ae05a57c1f93a6d392f95fe97692b37
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CUDA 13 removed compute capabilities below 7.5, but [xmrig-cuda builds for 5.0 and up by default](https://github.com/xmrig/xmrig-cuda/blob/861e49d24797dce63e6eb8590c86ddd2eb5e81ab/cmake/CUDA.cmake#L17-L61). It also removed [`cudaDeviceProp::clockRate` and `memoryClockRate`](https://github.com/xmrig/xmrig-cuda/blob/861e49d24797dce63e6eb8590c86ddd2eb5e81ab/src/cuda_extra.cu#L554-L555).

Now we apply upstream's fix for CUDA 13 from xmrig/xmrig-cuda#216 and pass `cudaPackages.flags.cmakeCudaArchitecturesString` as `CUDA_ARCH`, so the plugin builds for `cudaCapabilities`.

Assisted-By: Claude Opus 5.5

Ref: #587421
---
 pkgs/by-name/xm/xmrig-cuda/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/xm/xmrig-cuda/package.nix b/pkgs/by-name/xm/xmrig-cuda/package.nix
index f08d2171dccb..50da7c7233b9 100644
--- a/pkgs/by-name/xm/xmrig-cuda/package.nix
+++ b/pkgs/by-name/xm/xmrig-cuda/package.nix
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
@@ -36,6 +41,7 @@ cudaPackages.backendStdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     "-DLIBCUDA_LIBRARY_DIR=${lib.getLib cudaPackages.cuda_cudart}/lib/stubs/"
+    (lib.cmakeFeature "CUDA_ARCH" cudaPackages.flags.cmakeCudaArchitecturesString)
   ];
 
   nativeBuildInputs = [
