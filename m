From: "flafflar" <flafflar@flafflar.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluespec: 2024.07 -> 2026.07.1
Date: Fri, 06 Nov 2026 15:49:12 +0000
Message-ID: <584061.patch.29954c388486@nixpkgs.nixlore.dev>
In-Reply-To: <584061@nixpkgs.nixlore.dev>
References: <584061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584061/commits/29954c388486c4ab67c631b5ea035699711ebf18
X-GitHub-Login: flafflar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bl/bluespec/libstp_stub_makefile.patch    | 28 ------------------
 pkgs/by-name/bl/bluespec/package.nix          | 29 +++++++------------
 2 files changed, 10 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/by-name/bl/bluespec/libstp_stub_makefile.patch

diff --git a/pkgs/by-name/bl/bluespec/libstp_stub_makefile.patch b/pkgs/by-name/bl/bluespec/libstp_stub_makefile.patch
deleted file mode 100644
index c714afc670c5..000000000000
--- a/pkgs/by-name/bl/bluespec/libstp_stub_makefile.patch
+++ /dev/null
@@ -1,28 +0,0 @@
-diff -ru bsc-orig/src/vendor/stp/Makefile bsc-new/src/vendor/stp/Makefile
---- bsc-orig/src/vendor/stp/Makefile	1969-12-31 16:00:01.000000000 -0800
-+++ bsc-new/src/vendor/stp/Makefile	2020-11-12 17:42:40.115143035 -0800
-@@ -9,12 +9,13 @@
- SRC = src
- else
- SRC = src_stub
-+SNAME += lib/libstp_stub.so
- endif
- 
- ifeq ($(OSTYPE), Darwin)
--SNAME=libstp.dylib
-+SNAME = lib/libstp.dylib
- else
--SNAME=libstp.so.1
-+SNAME += lib/libstp.so.1
- endif
- 
- all: install
-@@ -23,7 +24,7 @@
- 	$(MAKE) -C $(SRC) install
- 	ln -fsn HaskellIfc include_hs
- 	install -m 755 -d $(PREFIX)/lib/SAT
--	install -m 644 lib/$(SNAME) $(PREFIX)/lib/SAT
-+	install -m 644 $(SNAME) $(PREFIX)/lib/SAT
- 
- clean:
- 	$(MAKE) -C $(SRC) clean
diff --git a/pkgs/by-name/bl/bluespec/package.nix b/pkgs/by-name/bl/bluespec/package.nix
index 53dbfc6655a6..801180ed32a4 100644
--- a/pkgs/by-name/bl/bluespec/package.nix
+++ b/pkgs/by-name/bl/bluespec/package.nix
@@ -50,24 +50,25 @@ let
       regex-compat
       syb
       split
+      strict-concurrency
     ])
   );
 
 in
 stdenv.mkDerivation rec {
   pname = "bluespec";
-  version = "2024.07";
+  version = "2026.07.1";
 
   src = fetchFromGitHub {
     owner = "B-Lang-org";
     repo = "bsc";
     tag = version;
-    sha256 = "sha256-gA/vfAkkM2cuArN99JZVYEWTIJqg82HlC+BHNVS5Ot0=";
+    sha256 = "sha256-Pq5hECWEDCcqdNpP1Y+fgveEn06pcQXX8YNHQQejblI=";
   };
 
   yices-src = fetchurl {
     url = "https://github.com/B-Lang-org/bsc/releases/download/${version}/yices-src-for-bsc-${version}.tar.gz";
-    sha256 = "sha256-pyEdCJvmgwOYPMZEtw7aro76tSn/Y/2GcKTyARmIh4E=";
+    sha256 = "sha256-pRFMjx4Ep1oGWYrJdjki+RhlVLbxMmwUVLLgber9VXU=";
   };
 
   enableParallelBuilding = true;
@@ -79,10 +80,6 @@ stdenv.mkDerivation rec {
     "doc"
   ];
 
-  # https://github.com/B-Lang-org/bsc/pull/278 is still applicable, but will probably not be applied as such
-  # there is work ongoing: https://github.com/B-Lang-org/bsc/issues/595 https://github.com/B-Lang-org/bsc/pull/600
-  patches = [ ./libstp_stub_makefile.patch ];
-
   postUnpack = ''
     tar -C $sourceRoot/ -xf ${yices-src}
     chmod -R +rwX $sourceRoot/src/vendor/yices/v2.6/yices2
@@ -117,9 +114,9 @@ stdenv.mkDerivation rec {
       scripts/tool-find.sh \
       testsuite/bsc.bluetcl/packages/expandPorts/compareOutput.pl \
       testsuite/bsc.bsv_examples/AES/funcit.pl \
-      testsuite/bsc.bsv_examples/AES/makeVecs.pl \
       testsuite/bsc.bsv_examples/AES/makeVecs192.pl \
       testsuite/bsc.bsv_examples/AES/makeVecs256.pl \
+      testsuite/bsc.bsv_examples/AES/makeVecs.pl \
       testsuite/bsc.if/split/canonicalize.pl \
       testsuite/bsc.interra/operators/Arith/generate/gen.pl \
       testsuite/bsc.interra/operators/Arith/generate/sort.pl \
@@ -127,8 +124,8 @@ stdenv.mkDerivation rec {
       testsuite/bsc.interra/operators/BitSel/generate/sort.pl \
       testsuite/bsc.interra/operators/Logic/generate/gen.pl \
       testsuite/bsc.interra/operators/Logic/generate/sort.pl \
-      testsuite/bsc.preprocessor/ifdef/iftestcase-perl.pl \
-      testsuite/bsc.verilog/filter/basicinout.pl \
+      testsuite/bsc.preprocessor/ifdef/iftestcase-perl.pl  \
+      testsuite/bsc.verilog/filter/renamefire.pl \
       testsuite/scripts/collapse.pl \
       testsuite/scripts/double-directory.pl \
       testsuite/scripts/process-summary-file.pl \
@@ -137,12 +134,9 @@ stdenv.mkDerivation rec {
   '';
 
   preBuild = ''
-    # allow running bsc to bootstrap
-    export LD_LIBRARY_PATH=$PWD/inst/lib/SAT
-
     # use more cores for GHC building, 44 causes heap overflows in ghc, and
     # there is not much speedup after 8..
-    if [[ $NIX_BUILD_CORES -gt 8 ]] ; then export GHCJOBS=8; else export GHCJOBS=$NIX_BUILD_CORES; fi
+    if [[ $NIX_BUILD_CORES -gt 8 ]]; then export GHCJOBS=8; else export GHCJOBS=$NIX_BUILD_CORES; fi
   '';
 
   buildInputs = yices.buildInputs ++ [
@@ -190,8 +184,6 @@ stdenv.mkDerivation rec {
     };
 
   makeFlags = [
-    "NO_DEPS_CHECKS=1" # skip the subrepo check (this deriviation uses yices-src instead of the subrepo)
-    "NOGIT=1" # https://github.com/B-Lang-org/bsc/issues/12
     "LDCONFIG=ldconfig" # https://github.com/SRI-CSL/yices2/blob/fda0a325ea7923f152ea9f9a5d20eddfd1d96224/Makefile.build#L66
     (if withDocs then "release" else "install-src")
   ]
@@ -238,7 +230,7 @@ stdenv.mkDerivation rec {
   # FAIL: `mkArgImpConnect3.v.filtered' differs from `mkArgImpConnect3.v.expected.filtered'
   # ```
 
-  checkTarget = if withSuiteCheck then "checkparallel" else "check-smoke"; # this is the shortest check but "check-suite" tests much more
+  checkTarget = if withSuiteCheck then "check-suite-parallel" else "check-smoke";
 
   nativeCheckInputs = [
     gmp-static
@@ -256,12 +248,11 @@ stdenv.mkDerivation rec {
 
   checkPhase = lib.optionalString withSuiteCheck ''
     (
-      cd testsuite
       set +e # disable exit on error
       make -j $NIX_BUILD_CORES $checkTarget
       test_exit_code=$?
       set -e
-      failures=$(./findfailures.csh)
+      failures=$(./testsuite/findfailures.csh)
       echo "$failures"
       for failure in $failures; do
         logpath="''${failure/%sum/log}"
