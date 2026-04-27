From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] msolve: guard SIMD instructions
Date: Mon, 27 Apr 2026 07:21:06 +0000
Message-ID: <513891.patch.45eaa76051c3@nixpkgs.nixlore.dev>
In-Reply-To: <513891@nixpkgs.nixlore.dev>
References: <513891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513891/commits/45eaa76051c302a75401d23b887a6d29e72ed714
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit abce2860af381e6c63dd8803b4f32252b2df16c6)
---
 pkgs/by-name/ms/msolve/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/pkgs/by-name/ms/msolve/package.nix b/pkgs/by-name/ms/msolve/package.nix
index c22570ec6ce1..6320abc4615c 100644
--- a/pkgs/by-name/ms/msolve/package.nix
+++ b/pkgs/by-name/ms/msolve/package.nix
@@ -37,6 +37,35 @@ stdenv.mkDerivation (finalAttrs: {
     llvmPackages.openmp
   ];
 
+  configureFlags =
+    let
+      mkCpuFeatureFlag = acvar: cond: "ax_cv_have_${acvar}_cpu_ext=${lib.boolToYesNo cond}";
+    in
+    [
+      (mkCpuFeatureFlag "sse3" stdenv.hostPlatform.sse3Support)
+      (mkCpuFeatureFlag "ssse3" stdenv.hostPlatform.ssse3Support)
+      (mkCpuFeatureFlag "sse41" stdenv.hostPlatform.sse4_1Support)
+      (mkCpuFeatureFlag "sse42" stdenv.hostPlatform.sse4_2Support)
+      (mkCpuFeatureFlag "sse4a" stdenv.hostPlatform.sse4_aSupport)
+      (mkCpuFeatureFlag "avx" stdenv.hostPlatform.avxSupport)
+      (mkCpuFeatureFlag "avx2" stdenv.hostPlatform.avx2Support)
+    ]
+    ++ map (lib.flip mkCpuFeatureFlag stdenv.hostPlatform.avx512Support) [
+      "avx512f"
+      "avx512cd"
+      "avx512pf"
+      "avx512er"
+      "avx512vl"
+      "avx512bw"
+      "avx512dq"
+      "avx512ifma"
+      "avx512vbmi"
+    ]
+    ++ [
+      (mkCpuFeatureFlag "fma3" stdenv.hostPlatform.fmaSupport)
+      (mkCpuFeatureFlag "fma4" stdenv.hostPlatform.fma4Support)
+    ];
+
   doCheck = true;
 
   meta = {
