From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] zfp: drop lib.optional
Date: Wed, 26 Aug 2026 06:27:01 +0000
Message-ID: <556635.patch.c65a92e8524a@nixpkgs.nixlore.dev>
In-Reply-To: <556635@nixpkgs.nixlore.dev>
References: <556635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556635/commits/c65a92e8524aeeb51fa01d79f73442b05f831cdb
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zf/zfp/package.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/zf/zfp/package.nix b/pkgs/by-name/zf/zfp/package.nix
index 4b799f4063f9..c094f9f40a62 100644
--- a/pkgs/by-name/zf/zfp/package.nix
+++ b/pkgs/by-name/zf/zfp/package.nix
@@ -46,8 +46,8 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ cmake ];
 
   buildInputs =
-    lib.optional enableCuda cudatoolkit
-    ++ lib.optional enableFortran gfortran
+    lib.optionals enableCuda [ cudatoolkit ]
+    ++ lib.optionals enableFortran [ gfortran ]
     ++ lib.optionals enablePython (
       with python3Packages;
       [
@@ -63,8 +63,10 @@ effectiveStdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
   ]
-  ++ lib.optional (bitStreamWordSize != 64) "-DZFP_BIT_STREAM_WORD_SIZE=${toString bitStreamWordSize}"
-  ++ lib.optional enableCfp "-DBUILD_CFP=ON"
+  ++ lib.optionals (bitStreamWordSize != 64) [
+    "-DZFP_BIT_STREAM_WORD_SIZE=${toString bitStreamWordSize}"
+  ]
+  ++ lib.optionals enableCfp [ "-DBUILD_CFP=ON" ]
   # compile CUDA code for all extant GPUs so the binary will work with any GPU
   # and driver combination. to be ultimately solved upstream:
   # https://github.com/LLNL/zfp/issues/178
@@ -72,9 +74,9 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     "-DZFP_WITH_CUDA=ON"
     "-DCMAKE_CUDA_FLAGS=-gencode=arch=compute_52,code=sm_52 -gencode=arch=compute_60,code=sm_60 -gencode=arch=compute_61,code=sm_61 -gencode=arch=compute_70,code=sm_70 -gencode=arch=compute_75,code=sm_75 -gencode=arch=compute_80,code=sm_80 -gencode=arch=compute_86,code=sm_86 -gencode=arch=compute_87,code=sm_87 -gencode=arch=compute_86,code=compute_86"
   ]
-  ++ lib.optional enableFortran "-DBUILD_ZFORP=ON"
-  ++ lib.optional enableOpenMP "-DZFP_WITH_OPENMP=ON"
-  ++ lib.optional enablePython "-DBUILD_ZFPY=ON"
+  ++ lib.optionals enableFortran [ "-DBUILD_ZFORP=ON" ]
+  ++ lib.optionals enableOpenMP [ "-DZFP_WITH_OPENMP=ON" ]
+  ++ lib.optionals enablePython [ "-DBUILD_ZFPY=ON" ]
   ++ [ "-DBUILD_UTILITIES=${if enableUtilities then "ON" else "OFF"}" ];
 
   doCheck = true;
