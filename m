From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] cudaPackages.cuda_nvcc: patch math_functions.h signatures
Date: Sat, 31 Jan 2026 00:39:18 +0000
Message-ID: <485516.patch.eb6a294bd8a0@nixpkgs.nixlore.dev>
In-Reply-To: <485516@nixpkgs.nixlore.dev>
References: <485516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485516/commits/eb6a294bd8a0a292967214d1254debcc6e41220e
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix compatibility with glibc 2.42
---
 .../cuda-modules/packages/cuda_nvcc.nix       | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/pkgs/development/cuda-modules/packages/cuda_nvcc.nix b/pkgs/development/cuda-modules/packages/cuda_nvcc.nix
index dd2b85934b29..843736314013 100644
--- a/pkgs/development/cuda-modules/packages/cuda_nvcc.nix
+++ b/pkgs/development/cuda-modules/packages/cuda_nvcc.nix
@@ -6,6 +6,7 @@
   cudaAtLeast,
   cudaOlder,
   cuda_cccl,
+  glibc,
   lib,
   libnvvm,
   makeBinaryWrapper,
@@ -163,6 +164,32 @@ buildRedist (finalAttrs: {
           "''${!outputBin:?}/bin/nvcc" \
           --prefix PATH : ${lib.makeBinPath [ backendStdenv.cc ]}
       ''
+      # Fix compatibility with glibc 2.42:
+      # The cospi|sinpi|rsqrt function signatures in include/common/math_functions.h do not match
+      # glibc 2.42's.
+      # Indeed, there they are declared with noexcept(true) which is not the case in cuda_nvcc.
+      + lib.optionals (lib.versionAtLeast glibc.version "2.42") ''
+        nixLog "Patching math_functions.h signatures to match glibc's ones"
+        substituteInPlace "''${!outputInclude:?}/include/crt/math_functions.h" \
+          --replace-fail \
+            "sinpi(double x);" \
+            "sinpi(double x) noexcept (true);" \
+          --replace-fail \
+            "sinpif(float x);" \
+            "sinpif(float x) noexcept (true);" \
+          --replace-fail \
+            "cospi(double x);" \
+            "cospi(double x) noexcept (true);" \
+          --replace-fail \
+            "cospif(float x);" \
+            "cospif(float x) noexcept (true);" \
+          --replace-fail \
+            "rsqrt(double x);" \
+            "rsqrt(double x) noexcept (true);" \
+          --replace-fail \
+            "rsqrtf(float x);" \
+            "rsqrtf(float x) noexcept (true);"
+      ''
     );
 
   brokenAssertions = [
