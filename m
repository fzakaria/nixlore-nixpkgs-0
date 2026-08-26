From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] zfp: cleanup cmake flags
Date: Wed, 26 Aug 2026 06:27:02 +0000
Message-ID: <556635.patch.54908eb75ec6@nixpkgs.nixlore.dev>
In-Reply-To: <556635@nixpkgs.nixlore.dev>
References: <556635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556635/commits/54908eb75ec6a52e8788e5643e21ddf54c774e90
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zf/zfp/package.nix | 30 ++++++++++++++++++++----------
 1 file changed, 20 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/zf/zfp/package.nix b/pkgs/by-name/zf/zfp/package.nix
index c094f9f40a62..2682e785bf5a 100644
--- a/pkgs/by-name/zf/zfp/package.nix
+++ b/pkgs/by-name/zf/zfp/package.nix
@@ -62,22 +62,32 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
+    (lib.cmakeBool "BUILD_CFP" enableCfp)
+    (lib.cmakeBool "BUILD_ZFORP" enableFortran)
+    (lib.cmakeBool "ZFP_WITH_OPENMP" enableOpenMP)
+    (lib.cmakeBool "BUILD_ZFPY" enablePython)
+    (lib.cmakeBool "BUILD_UTILITIES" enableUtilities)
+    (lib.cmakeBool "ZFP_WITH_CUDA" enableCuda)
   ]
-  ++ lib.optionals (bitStreamWordSize != 64) [
-    "-DZFP_BIT_STREAM_WORD_SIZE=${toString bitStreamWordSize}"
-  ]
-  ++ lib.optionals enableCfp [ "-DBUILD_CFP=ON" ]
   # compile CUDA code for all extant GPUs so the binary will work with any GPU
   # and driver combination. to be ultimately solved upstream:
   # https://github.com/LLNL/zfp/issues/178
   ++ lib.optionals enableCuda [
-    "-DZFP_WITH_CUDA=ON"
-    "-DCMAKE_CUDA_FLAGS=-gencode=arch=compute_52,code=sm_52 -gencode=arch=compute_60,code=sm_60 -gencode=arch=compute_61,code=sm_61 -gencode=arch=compute_70,code=sm_70 -gencode=arch=compute_75,code=sm_75 -gencode=arch=compute_80,code=sm_80 -gencode=arch=compute_86,code=sm_86 -gencode=arch=compute_87,code=sm_87 -gencode=arch=compute_86,code=compute_86"
+    (lib.cmakeFeature "CMAKE_CUDA_FLAGS" (toString [
+      "-gencode=arch=compute_52,code=sm_52"
+      "-gencode=arch=compute_60,code=sm_60"
+      "-gencode=arch=compute_61,code=sm_61"
+      "-gencode=arch=compute_70,code=sm_70"
+      "-gencode=arch=compute_75,code=sm_75"
+      "-gencode=arch=compute_80,code=sm_80"
+      "-gencode=arch=compute_86,code=sm_86"
+      "-gencode=arch=compute_87,code=sm_87"
+      "-gencode=arch=compute_86,code=compute_86"
+    ]))
   ]
-  ++ lib.optionals enableFortran [ "-DBUILD_ZFORP=ON" ]
-  ++ lib.optionals enableOpenMP [ "-DZFP_WITH_OPENMP=ON" ]
-  ++ lib.optionals enablePython [ "-DBUILD_ZFPY=ON" ]
-  ++ [ "-DBUILD_UTILITIES=${if enableUtilities then "ON" else "OFF"}" ];
+  ++ lib.optionals (bitStreamWordSize != 64) [
+    (lib.cmakeFeature "ZFP_BIT_STREAM_WORD_SIZE" (toString bitStreamWordSize))
+  ];
 
   doCheck = true;
 
