From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] truecrack: clean up gencode arch flags
Date: Sun, 04 Oct 2026 18:38:20 +0000
Message-ID: <570236.patch.fb4c91c1f58a@nixpkgs.nixlore.dev>
In-Reply-To: <570236@nixpkgs.nixlore.dev>
References: <570236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570236/commits/fb4c91c1f58a4bf2074d2ed6c612b617f57cb697
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also fixes cuda 13 build.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/tr/truecrack/package.nix         |  6 +++-
 .../by-name/tr/truecrack/set-cuda-archs.patch | 32 -------------------
 2 files changed, 5 insertions(+), 33 deletions(-)
 delete mode 100644 pkgs/by-name/tr/truecrack/set-cuda-archs.patch

diff --git a/pkgs/by-name/tr/truecrack/package.nix b/pkgs/by-name/tr/truecrack/package.nix
index 58d1d9a5e262..492991224d8e 100644
--- a/pkgs/by-name/tr/truecrack/package.nix
+++ b/pkgs/by-name/tr/truecrack/package.nix
@@ -30,7 +30,6 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     ./fix-empty-return.patch
     ./remove-opencc-options.patch
-    ./set-cuda-archs.patch
   ];
 
   configureFlags = (
@@ -71,6 +70,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  # upstream hardcodes a `-gencode` flags dropped by modern cuda versions
+  makeFlags = lib.optionals cudaSupport [
+    "GENCODE_FLAGS=${cudaPackages.flags.gencodeString}"
+  ];
+
   installFlags = [ "prefix=$(out)" ];
 
   doInstallCheck = false;
diff --git a/pkgs/by-name/tr/truecrack/set-cuda-archs.patch b/pkgs/by-name/tr/truecrack/set-cuda-archs.patch
deleted file mode 100644
index f46980d58db2..000000000000
--- a/pkgs/by-name/tr/truecrack/set-cuda-archs.patch
+++ /dev/null
@@ -1,32 +0,0 @@
-diff --git a/src/Makefile.am b/src/Makefile.am
-index e4cac89..599b7a3 100644
---- a/src/Makefile.am
-+++ b/src/Makefile.am
-@@ -30,10 +30,7 @@ OBJ_CUDA=Cuda.o
- CFLAGS += -D_GPU_
- COMPILER=$(NVCC)
- # CUDA code generation flags
--GENCODE_SM10= -gencode arch=compute_10,code=sm_10
--GENCODE_SM20= -gencode arch=compute_20,code=sm_20
--GENCODE_SM30= -gencode arch=compute_30,code=sm_30 -gencode arch=compute_35,code=sm_35
--GENCODE_FLAGS=  $(GENCODE_SM10) $(GENCODE_SM20) $(GENCODE_SM30)
-+GENCODE_FLAGS= -gencode arch=compute_60,code=sm_60 -gencode arch=compute_61,code=sm_61 -gencode arch=compute_70,code=sm_70 -gencode arch=compute_75,code=sm_75 -gencode arch=compute_80,code=sm_80 -gencode arch=compute_86,code=sm_86 -gencode arch=compute_89,code=sm_89 -gencode arch=compute_90,code=sm_90 -gencode arch=compute_90a,code=sm_90a
- CFLAGS += $(GENCODE_FLAGS) -ftz=true -use_fast_math
- endif
- 
-diff --git a/src/Makefile.in b/src/Makefile.in
-index 86f76ad..123255b 100644
---- a/src/Makefile.in
-+++ b/src/Makefile.in
-@@ -181,10 +181,7 @@ LFLAGS = -lm -O3
- @ENABLE_CPU_TRUE@COMPILER = $(CC)
- @ENABLE_CPU_FALSE@OBJ_CUDA = Cuda.o
- # CUDA code generation flags
--@ENABLE_CPU_FALSE@GENCODE_SM10 = -gencode arch=compute_10,code=sm_10
--@ENABLE_CPU_FALSE@GENCODE_SM20 = -gencode arch=compute_20,code=sm_20
--@ENABLE_CPU_FALSE@GENCODE_SM30 = -gencode arch=compute_30,code=sm_30 -gencode arch=compute_35,code=sm_35
--@ENABLE_CPU_FALSE@GENCODE_FLAGS = $(GENCODE_SM10) $(GENCODE_SM20) $(GENCODE_SM30)
-+@ENABLE_CPU_FALSE@GENCODE_FLAGS = -gencode arch=compute_60,code=sm_60 -gencode arch=compute_61,code=sm_61 -gencode arch=compute_70,code=sm_70 -gencode arch=compute_75,code=sm_75 -gencode arch=compute_80,code=sm_80 -gencode arch=compute_86,code=sm_86 -gencode arch=compute_89,code=sm_89 -gencode arch=compute_90,code=sm_90 -gencode arch=compute_90a,code=sm_90a
- truecrack_SOURCES = 
- truecrack_CFLAGS = $(CUDA_CFLAGS)
- truecrack_LDADD = $(CUDA_LIBS)
