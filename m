From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] calculix-ccx: 2.22 -> 2.23
Date: Mon, 03 Aug 2026 05:05:16 +0000
Message-ID: <548677.patch.438fe09e5c3c@nixpkgs.nixlore.dev>
In-Reply-To: <548677@nixpkgs.nixlore.dev>
References: <548677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548677/commits/438fe09e5c3c1269e30934fe4861295faaf4ceef
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calculix-ccx/calculix-ccx.patch | 12 ++++++------
 pkgs/by-name/ca/calculix-ccx/package.nix        |  5 +++--
 2 files changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ca/calculix-ccx/calculix-ccx.patch b/pkgs/by-name/ca/calculix-ccx/calculix-ccx.patch
index add650e1798b..64016a740458 100644
--- a/pkgs/by-name/ca/calculix-ccx/calculix-ccx.patch
+++ b/pkgs/by-name/ca/calculix-ccx/calculix-ccx.patch
@@ -1,5 +1,5 @@
---- old/ccx_2.22/src/Makefile	2024-08-06 01:13:21.031704000 +0800
-+++ new/ccx_2.22/src/Makefile	2024-12-19 00:27:06.848862592 +0800
+--- old/ccx_2.23/src/Makefile	2024-08-06 01:13:21.031704000 +0800
++++ new/ccx_2.23/src/Makefile	2024-12-19 00:27:06.848862592 +0800
 @@ -18,15 +18,10 @@
  OCCXC = $(SCCXC:.c=.o)
  OCCXMAIN = $(SCCXMAIN:.c=.o)
@@ -12,10 +12,10 @@
 -	../../../ARPACK/libarpack_INTEL.a \
 -       -lpthread -lm -lc
 -
--ccx_2.22: $(OCCXMAIN) ccx_2.22.a  $(LIBS)
--	./date.pl; $(CC) $(CFLAGS) -c ccx_2.22.c; $(FC)  -Wall -O2 -o $@ $(OCCXMAIN) ccx_2.22.a $(LIBS) -fopenmp
-+ccx_2.22: $(OCCXMAIN) ccx_2.22.a
-+	$(CC) $(CFLAGS) -c ccx_2.22.c; $(FC)  -Wall -O2 -o $@ $(OCCXMAIN) ccx_2.22.a $(LIBS) -fopenmp
+-ccx_2.23: $(OCCXMAIN) ccx_2.23.a  $(LIBS)
+-	./date.pl; $(CC) $(CFLAGS) -c ccx_2.23.c; $(FC)  -Wall -O2 -o $@ $(OCCXMAIN) ccx_2.23.a $(LIBS) -fopenmp
++ccx_2.23: $(OCCXMAIN) ccx_2.23.a
++	$(CC) $(CFLAGS) -c ccx_2.23.c; $(FC)  -Wall -O2 -o $@ $(OCCXMAIN) ccx_2.23.a $(LIBS) -fopenmp
  
  ccx_2.22.a: $(OCCXF) $(OCCXC)
  	ar vr $@ $?
diff --git a/pkgs/by-name/ca/calculix-ccx/package.nix b/pkgs/by-name/ca/calculix-ccx/package.nix
index 2726351b2a83..bba9c672ce6a 100644
--- a/pkgs/by-name/ca/calculix-ccx/package.nix
+++ b/pkgs/by-name/ca/calculix-ccx/package.nix
@@ -13,11 +13,11 @@ assert (blas.isILP64 == lapack.isILP64 && blas.isILP64 == arpack.isILP64 && !bla
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "calculix-ccx";
-  version = "2.22";
+  version = "2.23";
 
   src = fetchurl {
     url = "https://www.dhondt.de/ccx_${finalAttrs.version}.src.tar.bz2";
-    hash = "sha256-OpTcx3WjH1cCKXNLNB1rBjAevcdZhj35Aci5vxhUwLw=";
+    hash = "sha256-nIg4XBD7BPXcbE6YAnpRvr3YruOSDgUZDWwd0INX1uc=";
   };
 
   nativeBuildInputs = [ gfortran ];
@@ -32,6 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   env.NIX_CFLAGS_COMPILE = toString [
     "-I${spooles}/include/spooles"
     "-std=legacy"
+    "-Wno-return-mismatch"
   ];
 
   patches = [
