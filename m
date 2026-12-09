From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] ghc/bootstrap: add GHC 6.6
Date: Wed, 09 Dec 2026 16:32:17 +0000
Message-ID: <599909.patch.8e7118854edf@nixpkgs.nixlore.dev>
In-Reply-To: <599909@nixpkgs.nixlore.dev>
References: <599909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599909/commits/8e7118854edfae7f352f15397eb81d11c0d8c511
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 .../compilers/ghc/bootstrap/6.6/default.nix   | 29 ++++++
 .../bootstrap/6.6/fptools-make-errors.patch   | 55 ++++++++++++
 .../compilers/ghc/bootstrap/default.nix       |  5 +-
 .../compilers/ghc/bootstrap/make.nix          | 89 +++++++++++++++++++
 4 files changed, 177 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/6.6/default.nix
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/6.6/fptools-make-errors.patch
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/make.nix

diff --git a/pkgs/development/compilers/ghc/bootstrap/6.6/default.nix b/pkgs/development/compilers/ghc/bootstrap/6.6/default.nix
new file mode 100644
index 000000000000..192d00e50f61
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/6.6/default.nix
@@ -0,0 +1,29 @@
+# GHC 6.6 built by GHC 6.2.2: unregisterised via C, without GHCi, the native
+# code generator or profiling.
+#
+# The chain's patch lets configure accept a current Perl, passes -threaded
+# only with GHCi, gives the rts package's C options -std=gnu89 -fwrapv, and
+# adds a mk/build.mk with the configuration and the C flags a 2006 tree needs
+# from a current gcc.  The tarball's generated parsers and lexers are newer
+# than their grammars and are used as shipped, as for GHC 6.2.2, so neither
+# happy nor alex is needed.
+{
+  mkGhc,
+  ghc-bootstrap-src,
+  gmp,
+  ghc622,
+}:
+
+mkGhc {
+  version = "6.6";
+  hash = "sha256-ebKikTbVbIEgpSYYgpdgMwTcgNMJPNp2/ek5331NzH4=";
+  boot = ghc622;
+  configureCFlags = "-std=gnu89 -fpermissive -w";
+
+  patches = [
+    "${ghc-bootstrap-src}/ghc66/ghc-6.6-by-622.patch"
+    ./fptools-make-errors.patch
+  ];
+
+  buildInputs = [ gmp ];
+}
diff --git a/pkgs/development/compilers/ghc/bootstrap/6.6/fptools-make-errors.patch b/pkgs/development/compilers/ghc/bootstrap/6.6/fptools-make-errors.patch
new file mode 100644
index 000000000000..447e7cf52fcf
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/6.6/fptools-make-errors.patch
@@ -0,0 +1,55 @@
+fptools' make loops look for -i or -k in $(MFLAGS) to decide whether to stop
+at a failing subdirectory.  mk/boilerplate.mk adds --no-builtin-rules, so under
+GNU make 4 a sub-make's MFLAGS is "-r --no-print-directory", which the pattern
+*-r*[ik]* matches, and the loops carry on past every failure.  The
+single-letter flags are the first word of MAKEFLAGS.
+
+--- a/Makefile
++++ b/Makefile
+@@ -79,7 +79,7 @@
+ 
+ stage1 : check-packages
+ 	$(MAKE) -C utils/mkdependC boot
+-	@case '${MFLAGS}' in *-[ik]*) x_on_err=0;; *-r*[ik]*) x_on_err=0;; *) x_on_err=1;; esac; \
++	@case '$(firstword -$(MAKEFLAGS))' in *[ik]*) x_on_err=0;; *) x_on_err=1;; esac; \
+ 	for i in $(SUBDIRS_NOLIB); do \
+ 	  echo "------------------------------------------------------------------------"; \
+ 	  echo "== $(MAKE) boot $(MFLAGS);"; \
+@@ -130,7 +130,7 @@
+ 
+ # Same as default rule, but we pass $(INSTALL_STAGE) to $(MAKE) too
+ install :: check-packages
+-	@case '${MFLAGS}' in *-[ik]*) x_on_err=0;; *-r*[ik]*) x_on_err=0;; *) x_on_err=1;; esac; \
++	@case '$(firstword -$(MAKEFLAGS))' in *[ik]*) x_on_err=0;; *) x_on_err=1;; esac; \
+ 	for i in $(SUBDIRS); do \
+ 	  echo "------------------------------------------------------------------------"; \
+ 	  echo "== $(MAKE) $@ $(MFLAGS);"; \
+@@ -172,7 +172,7 @@
+ endif
+ 
+ install-docs ::
+-	@case '${MFLAGS}' in *-[ik]*) x_on_err=0;; *-r*[ik]*) x_on_err=0;; *) x_on_err=1;; esac; \
++	@case '$(firstword -$(MAKEFLAGS))' in *[ik]*) x_on_err=0;; *) x_on_err=1;; esac; \
+ 	for i in $(SUBDIRS); do \
+ 	  echo "------------------------------------------------------------------------"; \
+ 	  echo "== $(MAKE) $@ $(MFLAGS);"; \
+--- a/mk/target.mk
++++ b/mk/target.mk
+@@ -1081,7 +1081,7 @@
+ 	@echo "PWD = $(shell pwd)"
+ 	@echo "------------------------------------------------------------------------"
+ # Don't rely on -e working, instead we check exit return codes from sub-makes.
+-	case '${MFLAGS}' in *-[ik]*) x_on_err=0;; *-r*[ik]*) x_on_err=0;; *) x_on_err=1;; esac; \
++	case '$(firstword -$(MAKEFLAGS))' in *[ik]*) x_on_err=0;; *) x_on_err=1;; esac; \
+ 	for i in $(WAYS) ; do \
+ 	  echo "------------------------------------------------------------------------"; \
+ 	  echo "== $(MAKE) way=$$i $@;"; \
+@@ -1175,7 +1175,7 @@
+ 	@echo "PWD = $(shell pwd)"
+ 	@echo "------------------------------------------------------------------------"
+ # Don't rely on -e working, instead we check exit return codes from sub-makes.
+-	@case '${MFLAGS}' in *-[ik]*) x_on_err=0;; *-r*[ik]*) x_on_err=0;; *) x_on_err=1;; esac; \
++	@case '$(firstword -$(MAKEFLAGS))' in *[ik]*) x_on_err=0;; *) x_on_err=1;; esac; \
+ 	for i in $(SUBDIRS); do \
+ 	  echo "------------------------------------------------------------------------"; \
+ 	  echo "== $(MAKE) $@ $(MFLAGS);"; \
diff --git a/pkgs/development/compilers/ghc/bootstrap/default.nix b/pkgs/development/compilers/ghc/bootstrap/default.nix
index 13e5048a866a..934113342c80 100644
--- a/pkgs/development/compilers/ghc/bootstrap/default.nix
+++ b/pkgs/development/compilers/ghc/bootstrap/default.nix
@@ -1,7 +1,8 @@
 # GHC built from source, with no Haskell binary to start from.  Hugs (C) runs
 # MicroHs, MicroHs compiles GHC 6.2.2's compiler proper, and that compiler
 # then builds GHC 6.2.2's runtime and libraries and compiles itself until its
-# output reaches a fixed point.
+# output reaches a fixed point.  Each later GHC is built by the one before it
+# with its own build system.
 #
 # The chain, its patches and the reasons for each step come from
 # https://github.com/andreabedini/ghc-bootstrap.  The derivations here follow
@@ -39,4 +40,6 @@ lib.makeScope newScope (self: {
   happy = self.callPackage ./happy.nix { };
   gmp = self.callPackage ./gmp.nix { };
   ghc622 = self.callPackage ./6.2.2 { };
+  mkGhc = self.callPackage ./make.nix { };
+  ghc66 = self.callPackage ./6.6 { };
 })
diff --git a/pkgs/development/compilers/ghc/bootstrap/make.nix b/pkgs/development/compilers/ghc/bootstrap/make.nix
new file mode 100644
index 000000000000..9369d30289af
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/make.nix
@@ -0,0 +1,89 @@
+# The configure and make build of each GHC after 6.2.2 that still has one,
+# with the GHC before it as the bootstrapping compiler.  A link passes its
+# version, tarball hash, boot compiler, mk/build.mk and the C flags for
+# configure's test programs, and any other mkDerivation arguments it needs.
+{
+  lib,
+  stdenv,
+  fetchurl,
+  perl,
+  versionCheckHook,
+  chainMeta,
+}:
+
+{
+  version,
+  hash,
+  boot,
+  srcExtension ? "bz2",
+  buildMk ? null,
+  # configure's test programs are C of the release's time, which a current
+  # gcc rejects
+  configureCFlags,
+  configureFlags ? [ ],
+  ...
+}@args:
+
+stdenv.mkDerivation (
+  {
+    pname = "ghc";
+    inherit version;
+
+    src = fetchurl {
+      url = "https://downloads.haskell.org/~ghc/${version}/ghc-${version}-src.tar.${srcExtension}";
+      inherit hash;
+    };
+
+    postPatch = ''
+      patchShebangs .
+    ''
+    + lib.optionalString (buildMk != null) ''
+      cp ${buildMk} mk/build.mk
+    '';
+
+    __structuredAttrs = true;
+    strictDeps = true;
+
+    nativeBuildInputs = [
+      perl
+      boot
+    ];
+    nativeInstallCheckInputs = [ versionCheckHook ];
+
+    # The boot compiler and the programs it links are non-PIE (6.2.2/boot.nix)
+    env = boot.nonPie;
+
+    # From 8.4, configure takes the C compiler as CC, and from 8.8 the boot
+    # compiler as GHC.  The installed compiler runs gcc by the path given.
+    configureFlags = [
+      ((if lib.versionOlder version "8.8" then "--with-ghc=" else "GHC=") + lib.getExe boot)
+      ((if lib.versionOlder version "8.4" then "--with-gcc=" else "CC=") + lib.getExe stdenv.cc)
+      "CFLAGS=${configureCFlags}"
+    ]
+    ++ configureFlags;
+
+    doInstallCheck = true;
+
+    versionCheckProgramArg = "--numeric-version";
+
+    passthru = {
+      inherit (boot) nonPie;
+      inherit boot;
+    };
+
+    meta = chainMeta // {
+      description = "Glasgow Haskell Compiler ${version}, bootstrapped from source through GHC 6.2.2";
+      license = lib.licenses.bsd3;
+      mainProgram = "ghc";
+    };
+  }
+  // removeAttrs args [
+    "version"
+    "hash"
+    "boot"
+    "srcExtension"
+    "buildMk"
+    "configureCFlags"
+    "configureFlags"
+  ]
+)
