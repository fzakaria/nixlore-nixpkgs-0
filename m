From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fflas-ffpack: fix OpenMP detection
Date: Sun, 29 Mar 2026 16:08:29 +0000
Message-ID: <504738.patch.7edc697b0c80@nixpkgs.nixlore.dev>
In-Reply-To: <504738@nixpkgs.nixlore.dev>
References: <504738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504738/commits/7edc697b0c80911dbdcc579550a90dcd27930485
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see
https://github.com/linbox-team/fflas-ffpack/commit/833bb2fa4e87e51e3f7fa1d97f3b4372c1ee4200
---
 pkgs/by-name/ff/fflas-ffpack/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ff/fflas-ffpack/package.nix b/pkgs/by-name/ff/fflas-ffpack/package.nix
index 44a6371b9c0e..78633811a2a3 100644
--- a/pkgs/by-name/ff/fflas-ffpack/package.nix
+++ b/pkgs/by-name/ff/fflas-ffpack/package.nix
@@ -8,6 +8,7 @@
   blas,
   lapack,
   gmpxx,
+  fetchpatch2,
 }:
 
 assert (!blas.isILP64) && (!lapack.isILP64);
@@ -23,6 +24,15 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-Eztc2jUyKRVUiZkYEh+IFHkDuPIy+Gx3ZW/MsuOVaMc=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      name = "detect-openmp.patch";
+      url = "https://github.com/linbox-team/fflas-ffpack/commit/833bb2fa4e87e51e3f7fa1d97f3b4372c1ee4200.patch?full_index=1";
+      hash = "sha256-COJxb1Y47rLBogJuXzznKHOSs9gAX1BtN+j8pEqOhLY=";
+      excludes = [ "benchmarks/*" ];
+    })
+  ];
+
   nativeCheckInputs = [
     gmpxx
   ];
