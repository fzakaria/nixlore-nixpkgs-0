From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fflas-ffpack: remove unneeded SIMD instruction flags
Date: Sun, 29 Mar 2026 16:08:30 +0000
Message-ID: <504738.patch.55bca99b03d7@nixpkgs.nixlore.dev>
In-Reply-To: <504738@nixpkgs.nixlore.dev>
References: <504738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504738/commits/55bca99b03d741d2c6f6c573a271cec74427d331
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

--without-archnative is now enough
see https://github.com/linbox-team/fflas-ffpack/pull/293
---
 pkgs/by-name/ff/fflas-ffpack/package.nix | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/pkgs/by-name/ff/fflas-ffpack/package.nix b/pkgs/by-name/ff/fflas-ffpack/package.nix
index 78633811a2a3..07c425bb387d 100644
--- a/pkgs/by-name/ff/fflas-ffpack/package.nix
+++ b/pkgs/by-name/ff/fflas-ffpack/package.nix
@@ -55,21 +55,6 @@ stdenv.mkDerivation rec {
     "--with-blas-libs=-lcblas"
     "--with-lapack-libs=-llapacke"
     "--without-archnative"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isx86_64 [
-    # disable SIMD instructions (which are enabled *when available* by default)
-    # for now we need to be careful to disable *all* relevant versions of an instruction set explicitly (https://github.com/linbox-team/fflas-ffpack/issues/284)
-    "--${if stdenv.hostPlatform.sse3Support then "enable" else "disable"}-sse3"
-    "--${if stdenv.hostPlatform.ssse3Support then "enable" else "disable"}-ssse3"
-    "--${if stdenv.hostPlatform.sse4_1Support then "enable" else "disable"}-sse41"
-    "--${if stdenv.hostPlatform.sse4_2Support then "enable" else "disable"}-sse42"
-    "--${if stdenv.hostPlatform.avxSupport then "enable" else "disable"}-avx"
-    "--${if stdenv.hostPlatform.avx2Support then "enable" else "disable"}-avx2"
-    "--${if stdenv.hostPlatform.avx512Support then "enable" else "disable"}-avx512f"
-    "--${if stdenv.hostPlatform.avx512Support then "enable" else "disable"}-avx512dq"
-    "--${if stdenv.hostPlatform.avx512Support then "enable" else "disable"}-avx512vl"
-    "--${if stdenv.hostPlatform.fmaSupport then "enable" else "disable"}-fma"
-    "--${if stdenv.hostPlatform.fma4Support then "enable" else "disable"}-fma4"
   ];
   doCheck = true;
 
