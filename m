From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glibc: update patch for darwin-to-linux cross compilation
Date: Tue, 27 Jan 2026 02:51:11 +0000
Message-ID: <484266.patch.f133167cf817@nixpkgs.nixlore.dev>
In-Reply-To: <484266@nixpkgs.nixlore.dev>
References: <484266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484266/commits/f133167cf81752b1eefddd0d7e8bae7d108d2984
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/glibc/darwin-cross-build.patch  | 25 ++++++++++++-------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/glibc/darwin-cross-build.patch b/pkgs/development/libraries/glibc/darwin-cross-build.patch
index b746e6369a07..d5c8d59708ff 100644
--- a/pkgs/development/libraries/glibc/darwin-cross-build.patch
+++ b/pkgs/development/libraries/glibc/darwin-cross-build.patch
@@ -3,26 +3,33 @@ enable cross-compilation of glibc on Darwin (build=Darwin, host=Linux)
 * use host version of ar, which is given by environment variable
 * build system uses stamp.os and stamp.oS files, which only differ in case;
   this fails on macOS, so replace .oS with .o_S
---- glibc-2.32/Makefile.in	2018-02-01 17:17:18.000000000 +0100
-+++ glibc-2.32/Makefile.in	2020-12-27 18:21:30.000000000 +0100
-@@ -6,9 +6,11 @@
+diff --git a/Makefile.in b/Makefile.in
+index e40dcbbc78..0815b79164 100644
+--- a/Makefile.in
++++ b/Makefile.in
+@@ -17,7 +17,8 @@ test-supported-fortify = @libc_cv_test_supported_fortify_source@
  .PHONY: all install bench
- 
+
  all .DEFAULT:
 -	$(MAKE) -r PARALLELMFLAGS="$(PARALLELMFLAGS)" -C $(srcdir) objdir=`pwd` $@
 +	ulimit -n 1024; \
 +	$(MAKE) -r AR=$$AR PARALLELMFLAGS="$(PARALLELMFLAGS)" -C $(srcdir) objdir=`pwd` $@
- 
+
+ check xcheck test:
+ 	$(MAKE) -r PARALLELMFLAGS="$(PARALLELMFLAGS)" -C $(srcdir) \
+@@ -33,6 +34,7 @@ check xcheck test:
+ 		objdir=`pwd` $@
+
  install:
 +	ulimit -n 1024; \
  	LC_ALL=C; export LC_ALL; \
  	$(MAKE) -r PARALLELMFLAGS="$(PARALLELMFLAGS)" -C $(srcdir) objdir=`pwd` $@
- 
+
 --- glibc-2.32/Makerules	2018-02-01 17:17:18.000000000 +0100
 +++ glibc-2.32/Makerules	2020-12-27 18:21:30.000000000 +0100
 @@ -847,8 +847,8 @@
  ifndef objects
- 
+
  # Create the stamp$o files to keep the parent makefile happy.
 -subdir_lib: $(foreach o,$(object-suffixes-for-libc),$(objpfx)stamp$o)
 -$(foreach o,$(object-suffixes-for-libc),$(objpfx)stamp$o):
@@ -64,7 +71,7 @@ enable cross-compilation of glibc on Darwin (build=Darwin, host=Linux)
 -libobjs: $(foreach o,$(object-suffixes-for-libc),$(objpfx)stamp$o)
 +libobjs: $(foreach o,$(object-suffixes-for-libc),$(objpfx)stamp$(subst .oS,.o_S,$o))
  extra-objs: $(addprefix $(objpfx),$(extra-objs))
- 
+
  # Canned sequence for building an extra library archive.
 @@ -1499,7 +1499,7 @@
  	$(rmobjs)
@@ -73,5 +80,5 @@ enable cross-compilation of glibc on Darwin (build=Darwin, host=Linux)
 --rm -f $(objpfx)stamp$o $(o-objects))
 +-rm -f $(objpfx)stamp$(subst .oS,.o_S,$o) $(o-objects))
  endef
- 
+
  # Also remove the dependencies and generated source files.
