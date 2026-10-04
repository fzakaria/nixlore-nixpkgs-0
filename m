From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfp: properly use cudaCapabilities
Date: Sun, 04 Oct 2026 19:10:25 +0000
Message-ID: <570243.patch.fc715bb710a0@nixpkgs.nixlore.dev>
In-Reply-To: <570243@nixpkgs.nixlore.dev>
References: <570243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570243/commits/fc715bb710a06d42181a76069347565263651d70
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build for cuda 13

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/zf/zfp/package.nix | 15 +--------------
 1 file changed, 1 insertion(+), 14 deletions(-)

diff --git a/pkgs/by-name/zf/zfp/package.nix b/pkgs/by-name/zf/zfp/package.nix
index 5ccc3858259c..ed5f50601099 100644
--- a/pkgs/by-name/zf/zfp/package.nix
+++ b/pkgs/by-name/zf/zfp/package.nix
@@ -72,21 +72,8 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "BUILD_UTILITIES" enableUtilities)
     (lib.cmakeBool "ZFP_WITH_CUDA" enableCuda)
   ]
-  # compile CUDA code for all extant GPUs so the binary will work with any GPU
-  # and driver combination. to be ultimately solved upstream:
-  # https://github.com/LLNL/zfp/issues/178
   ++ lib.optionals enableCuda [
-    (lib.cmakeFeature "CMAKE_CUDA_FLAGS" (toString [
-      "-gencode=arch=compute_52,code=sm_52"
-      "-gencode=arch=compute_60,code=sm_60"
-      "-gencode=arch=compute_61,code=sm_61"
-      "-gencode=arch=compute_70,code=sm_70"
-      "-gencode=arch=compute_75,code=sm_75"
-      "-gencode=arch=compute_80,code=sm_80"
-      "-gencode=arch=compute_86,code=sm_86"
-      "-gencode=arch=compute_87,code=sm_87"
-      "-gencode=arch=compute_86,code=compute_86"
-    ]))
+    (lib.cmakeFeature "CMAKE_CUDA_ARCHITECTURES" cudaPackages.flags.cmakeCudaArchitecturesString)
   ]
   ++ lib.optionals (bitStreamWordSize != 64) [
     (lib.cmakeFeature "ZFP_BIT_STREAM_WORD_SIZE" (toString bitStreamWordSize))
