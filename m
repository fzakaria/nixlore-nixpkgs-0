From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] zfp: enable __structuredAttrs
Date: Wed, 26 Aug 2026 06:27:00 +0000
Message-ID: <556635.patch.52c318ed546e@nixpkgs.nixlore.dev>
In-Reply-To: <556635@nixpkgs.nixlore.dev>
References: <556635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556635/commits/52c318ed546e17dcf80b7f38486cb54a39fd8874
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/zf/zfp/package.nix | 28 +++++++++++++---------------
 1 file changed, 13 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/zf/zfp/package.nix b/pkgs/by-name/zf/zfp/package.nix
index 2a25bb109ffa..4b799f4063f9 100644
--- a/pkgs/by-name/zf/zfp/package.nix
+++ b/pkgs/by-name/zf/zfp/package.nix
@@ -28,10 +28,12 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "zfp";
   version = "1.0.1";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "LLNL";
     repo = "zfp";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-iZxA4lIviZQgaeHj6tEQzEFSKocfgpUyf4WvUykb9qk=";
   };
 
@@ -59,21 +61,17 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     llvmPackages.openmp
   ];
 
-  # compile CUDA code for all extant GPUs so the binary will work with any GPU
-  # and driver combination. to be ultimately solved upstream:
-  # https://github.com/LLNL/zfp/issues/178
-  # NB: not in cmakeFlags due to https://github.com/NixOS/nixpkgs/issues/114044
-  preConfigure = lib.optionalString enableCuda ''
-    cmakeFlagsArray+=(
-      "-DCMAKE_CUDA_FLAGS=-gencode=arch=compute_52,code=sm_52 -gencode=arch=compute_60,code=sm_60 -gencode=arch=compute_61,code=sm_61 -gencode=arch=compute_70,code=sm_70 -gencode=arch=compute_75,code=sm_75 -gencode=arch=compute_80,code=sm_80 -gencode=arch=compute_86,code=sm_86 -gencode=arch=compute_87,code=sm_87 -gencode=arch=compute_86,code=compute_86"
-    )
-  '';
-
   cmakeFlags = [
   ]
   ++ lib.optional (bitStreamWordSize != 64) "-DZFP_BIT_STREAM_WORD_SIZE=${toString bitStreamWordSize}"
   ++ lib.optional enableCfp "-DBUILD_CFP=ON"
-  ++ lib.optional enableCuda "-DZFP_WITH_CUDA=ON"
+  # compile CUDA code for all extant GPUs so the binary will work with any GPU
+  # and driver combination. to be ultimately solved upstream:
+  # https://github.com/LLNL/zfp/issues/178
+  ++ lib.optionals enableCuda [
+    "-DZFP_WITH_CUDA=ON"
+    "-DCMAKE_CUDA_FLAGS=-gencode=arch=compute_52,code=sm_52 -gencode=arch=compute_60,code=sm_60 -gencode=arch=compute_61,code=sm_61 -gencode=arch=compute_70,code=sm_70 -gencode=arch=compute_75,code=sm_75 -gencode=arch=compute_80,code=sm_80 -gencode=arch=compute_86,code=sm_86 -gencode=arch=compute_87,code=sm_87 -gencode=arch=compute_86,code=compute_86"
+  ]
   ++ lib.optional enableFortran "-DBUILD_ZFORP=ON"
   ++ lib.optional enableOpenMP "-DZFP_WITH_OPENMP=ON"
   ++ lib.optional enablePython "-DBUILD_ZFPY=ON"
@@ -82,9 +80,9 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   doCheck = true;
 
   # the testzfp regression test only supports the default 64-bit bitstream word
-  preCheck = lib.optionalString (bitStreamWordSize != 64) ''
-    checkFlagsArray+=(ARGS="--exclude-regex testzfp")
-  '';
+  checkFlags = lib.optionals (bitStreamWordSize != 64) [
+    "ARGS=\"--exclude-regex testzfp\""
+  ];
 
   passthru.tests = {
     cmake-config = testers.hasCmakeConfigModules {
