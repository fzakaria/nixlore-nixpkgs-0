From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] ghc/bootstrap: add GHC 6.10.4
Date: Wed, 09 Dec 2026 16:32:18 +0000
Message-ID: <599909.patch.5ad41939cf31@nixpkgs.nixlore.dev>
In-Reply-To: <599909@nixpkgs.nixlore.dev>
References: <599909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599909/commits/5ad41939cf31d5c33c3d43b189db4ce4eb2fb3ea
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 .../compilers/ghc/bootstrap/6.10.4/build.mk   | 19 +++++++
 .../ghc/bootstrap/6.10.4/default.nix          | 29 ++++++++++
 .../6.10.4/fptools-make-errors.patch          | 57 +++++++++++++++++++
 .../ghc/bootstrap/6.10.4/libffi-ar.patch      | 15 +++++
 .../compilers/ghc/bootstrap/default.nix       |  1 +
 5 files changed, 121 insertions(+)
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/6.10.4/build.mk
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/6.10.4/default.nix
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/6.10.4/fptools-make-errors.patch
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/6.10.4/libffi-ar.patch

diff --git a/pkgs/development/compilers/ghc/bootstrap/6.10.4/build.mk b/pkgs/development/compilers/ghc/bootstrap/6.10.4/build.mk
new file mode 100644
index 000000000000..ccf0a425effd
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/6.10.4/build.mk
@@ -0,0 +1,19 @@
+# An unregisterised compiler via C, without GHCi, the native code generator,
+# profiling or documentation
+GhcUnregisterised = YES
+GhcWithNativeCodeGen = NO
+GhcWithInterpreter = NO
+GhcWithSMP = NO
+GhcLibWays =
+GhcRTSWays =
+SplitObjs = NO
+HADDOCK_DOCS = NO
+BUILD_DOCBOOK_HTML = NO
+BUILD_DOCBOOK_PS = NO
+BUILD_DOCBOOK_PDF = NO
+XMLDocWays =
+
+# C flags for 2009 C, and -fwrapv for the generated C
+SRC_CC_OPTS += -std=gnu89 -fpermissive -w -fwrapv
+SRC_HC_OPTS += -optc-std=gnu89 -optc-fpermissive -optc-w -optc-fwrapv
+SRC_HSC2HS_OPTS += --cflag=-std=gnu89 --cflag=-fpermissive --cflag=-w
diff --git a/pkgs/development/compilers/ghc/bootstrap/6.10.4/default.nix b/pkgs/development/compilers/ghc/bootstrap/6.10.4/default.nix
new file mode 100644
index 000000000000..e527f6b81fd1
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/6.10.4/default.nix
@@ -0,0 +1,29 @@
+# GHC 6.10.4 built by GHC 6.6: unregisterised via C, without GHCi, the native
+# code generator or profiling (build.mk).  6.10.4 is the newest release whose
+# configure accepts GHC 6.6 as the bootstrapping compiler.  The tarball's
+# generated parsers and lexers are used as shipped.
+{
+  mkGhc,
+  ncurses,
+  gmp,
+  ghc66,
+}:
+
+mkGhc {
+  version = "6.10.4";
+  hash = "sha256-1mqOUlcvT/gZ/lxONMbdHoSndj4lw/rcwiJFPAvYU00=";
+  boot = ghc66;
+  buildMk = ./build.mk;
+  configureCFlags = "-std=gnu89 -fpermissive -w";
+
+  patches = [
+    ./fptools-make-errors.patch
+    ./libffi-ar.patch
+  ];
+
+  # ncurses for the terminfo library
+  buildInputs = [
+    gmp
+    ncurses
+  ];
+}
diff --git a/pkgs/development/compilers/ghc/bootstrap/6.10.4/fptools-make-errors.patch b/pkgs/development/compilers/ghc/bootstrap/6.10.4/fptools-make-errors.patch
new file mode 100644
index 000000000000..243eb3e073c1
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/6.10.4/fptools-make-errors.patch
@@ -0,0 +1,57 @@
+fptools' make loops look for -i or -k in $(MFLAGS) to decide whether to stop
+at a failing subdirectory.  mk/boilerplate.mk adds --no-builtin-rules, so under
+GNU make 4 a sub-make's MFLAGS is "-r --no-print-directory", which the pattern
+*-r*[ik]* matches, and the loops carry on past every failure.  The
+single-letter flags are the first word of MAKEFLAGS.
+
+--- a/Makefile
++++ b/Makefile
+@@ -120,7 +120,7 @@
+ 	$(MAKE) -C libffi    all
+ 	$(MAKE) -C utils/mkdependC boot
+ 	$(MAKE) -C utils with-bootstrapping-compiler
+-	@case '${MFLAGS}' in *-[ik]*) x_on_err=0;; *-r*[ik]*) x_on_err=0;; *) x_on_err=1;; esac; \
++	@case '$(firstword -$(MAKEFLAGS))' in *[ik]*) x_on_err=0;; *) x_on_err=1;; esac; \
+ 	for i in $(SUBDIRS_BUILD); do \
+ 	  echo "------------------------------------------------------------------------"; \
+ 	  echo "== $(MAKE) boot $(MFLAGS);"; \
+@@ -211,7 +211,7 @@
+ install :: check-packages
+ 	$(MKDIRHIER) $(DESTDIR)$(datadir)
+ 	echo "[]" > $(DESTDIR)$(datadir)/package.conf
+-	@case '${MFLAGS}' in *-[ik]*) x_on_err=0;; *-r*[ik]*) x_on_err=0;; *) x_on_err=1;; esac; \
++	@case '$(firstword -$(MAKEFLAGS))' in *[ik]*) x_on_err=0;; *) x_on_err=1;; esac; \
+ 	for i in $(SUBDIRS); do \
+ 	  echo "------------------------------------------------------------------------"; \
+ 	  echo "== $(MAKE) $@ $(MFLAGS);"; \
+@@ -258,7 +258,7 @@
+ 	$(INSTALL_DATA) $(INSTALL_OPTS) extra-gcc-opts $(DESTDIR)$(libdir)
+ 
+ install-docs ::
+-	@case '${MFLAGS}' in *-[ik]*) x_on_err=0;; *-r*[ik]*) x_on_err=0;; *) x_on_err=1;; esac; \
++	@case '$(firstword -$(MAKEFLAGS))' in *[ik]*) x_on_err=0;; *) x_on_err=1;; esac; \
+ 	for i in $(SUBDIRS); do \
+ 	  echo "------------------------------------------------------------------------"; \
+ 	  echo "== $(MAKE) $@ $(MFLAGS);"; \
+--- a/mk/recurse.mk
++++ b/mk/recurse.mk
+@@ -67,7 +67,7 @@
+ 	@echo "PWD = $(shell pwd)"
+ 	@echo "------------------------------------------------------------------------"
+ # Don't rely on -e working, instead we check exit return codes from sub-makes.
+-	@case '${MFLAGS}' in *-[ik]*) x_on_err=0;; *-r*[ik]*) x_on_err=0;; *) x_on_err=1;; esac; \
++	@case '$(firstword -$(MAKEFLAGS))' in *[ik]*) x_on_err=0;; *) x_on_err=1;; esac; \
+ 	if [ $$x_on_err -eq 0 ]; \
+ 	    then echo "Won't exit on error due to MFLAGS: ${MFLAGS}"; \
+ 	fi; \
+--- a/mk/target.mk
++++ b/mk/target.mk
+@@ -667,7 +667,7 @@
+ 	@echo "PWD = $(shell pwd)"
+ 	@echo "------------------------------------------------------------------------"
+ # Don't rely on -e working, instead we check exit return codes from sub-makes.
+-	case '${MFLAGS}' in *-[ik]*) x_on_err=0;; *-r*[ik]*) x_on_err=0;; *) x_on_err=1;; esac; \
++	case '$(firstword -$(MAKEFLAGS))' in *[ik]*) x_on_err=0;; *) x_on_err=1;; esac; \
+ 	for i in $(WAYS) ; do \
+ 	  echo "------------------------------------------------------------------------"; \
+ 	  echo "== $(MAKE) way=$$i $@;"; \
diff --git a/pkgs/development/compilers/ghc/bootstrap/6.10.4/libffi-ar.patch b/pkgs/development/compilers/ghc/bootstrap/6.10.4/libffi-ar.patch
new file mode 100644
index 000000000000..faf47cc0e0c5
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/6.10.4/libffi-ar.patch
@@ -0,0 +1,15 @@
+mk/config.mk sets AR to "ar q".  stdenv already exports AR, so make exports
+its own value to the commands it runs, and libffi's libtool then runs
+"ar q cru".  libffi's configure gets a plain ar.
+
+--- a/libffi/Makefile
++++ b/libffi/Makefile
+@@ -84,7 +84,7 @@
+ 	    PATH=`pwd`:$$PATH; \
+ 	    export PATH; \
+ 	    cd build && \
+-	    CC=$(WhatGccIsCalled) $(SHELL) configure \
++	    CC=$(WhatGccIsCalled) AR=ar RANLIB=ranlib $(SHELL) configure \
+ 		  --enable-static=yes \
+ 	          --enable-shared=$(EnableShared) \
+ 		  --host=$(PLATFORM) --build=$(PLATFORM)
diff --git a/pkgs/development/compilers/ghc/bootstrap/default.nix b/pkgs/development/compilers/ghc/bootstrap/default.nix
index 934113342c80..9b68811a200f 100644
--- a/pkgs/development/compilers/ghc/bootstrap/default.nix
+++ b/pkgs/development/compilers/ghc/bootstrap/default.nix
@@ -42,4 +42,5 @@ lib.makeScope newScope (self: {
   ghc622 = self.callPackage ./6.2.2 { };
   mkGhc = self.callPackage ./make.nix { };
   ghc66 = self.callPackage ./6.6 { };
+  ghc6104 = self.callPackage ./6.10.4 { };
 })
