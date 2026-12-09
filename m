From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] ghc/bootstrap: add GHC 8.0.2
Date: Wed, 09 Dec 2026 16:32:22 +0000
Message-ID: <599909.patch.c4cf0ad348c7@nixpkgs.nixlore.dev>
In-Reply-To: <599909@nixpkgs.nixlore.dev>
References: <599909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599909/commits/c4cf0ad348c72a7ca332029864528d28904f9242
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 .../compilers/ghc/bootstrap/8.0.2/build.mk    | 27 +++++++++++++++++++
 .../compilers/ghc/bootstrap/8.0.2/default.nix | 27 +++++++++++++++++++
 .../compilers/ghc/bootstrap/default.nix       |  4 +++
 3 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/8.0.2/build.mk
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/8.0.2/default.nix

diff --git a/pkgs/development/compilers/ghc/bootstrap/8.0.2/build.mk b/pkgs/development/compilers/ghc/bootstrap/8.0.2/build.mk
new file mode 100644
index 000000000000..734d317a40d1
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/8.0.2/build.mk
@@ -0,0 +1,27 @@
+# A registerised compiler with the native code generator, statically linked,
+# without GHCi, profiling or documentation.  The threaded runtime system is
+# built for iserv, which links against it.
+GhcUnregisterised = NO
+GhcWithNativeCodeGen = YES
+GhcWithInterpreter = NO
+GhcWithSMP = NO
+GhcLibWays = v
+GhcRTSWays = thr
+DYNAMIC_BY_DEFAULT = NO
+DYNAMIC_GHC_PROGRAMS = NO
+DYNAMIC_TOO = NO
+BUILD_PROF_LIBS = NO
+SplitObjs = NO
+HADDOCK_DOCS = NO
+HSCOLOUR_SRCS = NO
+BUILD_SPHINX_HTML = NO
+BUILD_SPHINX_PDF = NO
+BUILD_MAN = NO
+GhcStage1HcOpts = -O
+GhcStage2HcOpts = -O -fasm
+GhcLibHcOpts = -O -fasm
+
+# C flags for C99, which integer-gmp needs
+SRC_HC_OPTS = -H64m -O -optc-std=gnu11 -optc-w
+SRC_CC_OPTS += -std=gnu11 -w
+SRC_HSC2HS_OPTS += --cflag=-std=gnu11 --cflag=-w
diff --git a/pkgs/development/compilers/ghc/bootstrap/8.0.2/default.nix b/pkgs/development/compilers/ghc/bootstrap/8.0.2/default.nix
new file mode 100644
index 000000000000..9dde36f75364
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/8.0.2/default.nix
@@ -0,0 +1,27 @@
+# GHC 8.0.2 built by GHC 7.8.4: registerised with the native code generator,
+# statically linked, without GHCi or profiling (build.mk).  The first GHC of
+# the chain on the current GMP: from 8.0, integer-gmp works on limbs and does
+# not meet GMP 6.2's lazy mpz_init.  The tarball's generated parsers and
+# lexers are used as shipped.
+{
+  mkGhc,
+  ncurses,
+  currentGmp,
+  ghc784,
+}:
+
+mkGhc {
+  version = "8.0.2";
+  hash = "sha256-EWJUU+HQaGs/pnOZiPcOysg2ytwwufDItJ75CR1hGLE=";
+  srcExtension = "xz";
+  boot = ghc784;
+  buildMk = ./build.mk;
+  configureCFlags = "-std=gnu11 -w";
+
+  buildInputs = [
+    currentGmp
+    ncurses
+  ];
+
+  enableParallelBuilding = true;
+}
diff --git a/pkgs/development/compilers/ghc/bootstrap/default.nix b/pkgs/development/compilers/ghc/bootstrap/default.nix
index f43e80c60082..d04b5832cba8 100644
--- a/pkgs/development/compilers/ghc/bootstrap/default.nix
+++ b/pkgs/development/compilers/ghc/bootstrap/default.nix
@@ -13,6 +13,7 @@
   newScope,
   fetchFromGitHub,
   microhs,
+  gmp,
 }:
 
 lib.makeScope newScope (self: {
@@ -39,6 +40,8 @@ lib.makeScope newScope (self: {
 
   happy = self.callPackage ./happy.nix { };
   gmp = self.callPackage ./gmp.nix { };
+  # The current GMP, for GHC 8.0.2 and later
+  currentGmp = gmp;
   ghc622 = self.callPackage ./6.2.2 { };
   mkGhc = self.callPackage ./make.nix { };
   ghc66 = self.callPackage ./6.6 { };
@@ -46,4 +49,5 @@ lib.makeScope newScope (self: {
   ghc6123 = self.callPackage ./6.12.3 { };
   ghc742 = self.callPackage ./7.4.2 { };
   ghc784 = self.callPackage ./7.8.4 { };
+  ghc802 = self.callPackage ./8.0.2 { };
 })
