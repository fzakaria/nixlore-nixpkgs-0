From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] mumps: fix cross
Date: Thu, 10 Dec 2026 11:41:24 +0000
Message-ID: <600304.patch.6150b44e25bc@nixpkgs.nixlore.dev>
In-Reply-To: <600304@nixpkgs.nixlore.dev>
References: <600304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600304/commits/6150b44e25bc8d6abf5e922616ee9401dd88d7c9
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix:
```
$ nix build .#pkgsCross.aarch64-multiplatform.mumps
[…]
make FPIC="-fPIC" libmpiseq.so
gcc -I../include -O3  -fPIC -c gbipart.c -o gbipart.o
gcc -I../include -O3  -fPIC -c gbisect.c -o gbisect.o
gcc -I../include -O3  -fPIC -c ddcreate.c -o ddcreate.o
/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash: line 1: gcc: command not found
```
---
 pkgs/by-name/mu/mumps/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/mu/mumps/package.nix b/pkgs/by-name/mu/mumps/package.nix
index 39444a44a5fe..8e9f44042d71 100644
--- a/pkgs/by-name/mu/mumps/package.nix
+++ b/pkgs/by-name/mu/mumps/package.nix
@@ -76,6 +76,16 @@ stdenv.mkDerivation (finalAttrs: {
       "SONAME="
       "LIBEXT_SHARED=.dylib"
     ]
+    ++ lib.optionals mpiSupport [
+      "CC=${stdenv.cc.targetPrefix}mpicc"
+      "FC=${stdenv.cc.targetPrefix}mpif90"
+      "FL=${stdenv.cc.targetPrefix}mpif90"
+    ]
+    ++ lib.optionals (!mpiSupport) [
+      "CC=${stdenv.cc.targetPrefix}cc"
+      "FC=${stdenv.cc.targetPrefix}gfortran"
+      "FL=${stdenv.cc.targetPrefix}gfortran"
+    ]
     ++ [
       "ISCOTCH=-I${lib.getDev scotch'}/include"
       "LMETIS=${LMETIS}"
