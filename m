From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fftwMpi: link explicitly against -lmpi
Date: Fri, 21 Nov 2025 17:04:53 +0000
Message-ID: <463809.patch.01c82ddd1579@nixpkgs.nixlore.dev>
In-Reply-To: <463809@nixpkgs.nixlore.dev>
References: <463809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463809/commits/01c82ddd15790d54ff3bc1c12c408944159e26a5
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ff/fftw/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ff/fftw/package.nix b/pkgs/by-name/ff/fftw/package.nix
index 4c34f1c330af..c0d2ddcfde9d 100644
--- a/pkgs/by-name/ff/fftw/package.nix
+++ b/pkgs/by-name/ff/fftw/package.nix
@@ -69,7 +69,15 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional (
     stdenv.hostPlatform.isx86_64 && (precision == "single" || precision == "double")
   ) "--enable-sse2 --enable-avx --enable-avx2 --enable-avx512 --enable-avx128-fma"
-  ++ lib.optional enableMpi "--enable-mpi"
+  ++ lib.optionals enableMpi [
+    "--enable-mpi"
+    # link libfftw3_mpi explicitly with -lmpi
+    # linker on darwin requires all symbols to be resolvable at link time
+    # see
+    #   https://github.com/FFTW/fftw3/issues/274
+    #   https://github.com/spack/spack/pull/29279
+    "MPILIBS=-lmpi"
+  ]
   # doc generation causes Fortran wrapper generation which hard-codes gcc
   ++ lib.optional (!withDoc) "--disable-doc";
 
