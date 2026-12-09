From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] ghc/bootstrap: add GHC 6.12.3
Date: Wed, 09 Dec 2026 16:32:19 +0000
Message-ID: <599909.patch.e956d51bdacb@nixpkgs.nixlore.dev>
In-Reply-To: <599909@nixpkgs.nixlore.dev>
References: <599909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599909/commits/e956d51bdacb8d1105a924e2f49ebba4b48547fb
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 .../compilers/ghc/bootstrap/6.12.3/build.mk   | 25 +++++++++++++++++++
 .../ghc/bootstrap/6.12.3/default.nix          | 25 +++++++++++++++++++
 .../6.12.3/rts-gnuc-visibility.patch          | 16 ++++++++++++
 .../compilers/ghc/bootstrap/default.nix       |  1 +
 4 files changed, 67 insertions(+)
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/6.12.3/build.mk
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/6.12.3/default.nix
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/6.12.3/rts-gnuc-visibility.patch

diff --git a/pkgs/development/compilers/ghc/bootstrap/6.12.3/build.mk b/pkgs/development/compilers/ghc/bootstrap/6.12.3/build.mk
new file mode 100644
index 000000000000..1f5a758bf72f
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/6.12.3/build.mk
@@ -0,0 +1,25 @@
+# A registerised compiler with the native code generator, without GHCi,
+# profiling or documentation.  Stage 1 is compiled by the unregisterised boot
+# compiler via C, and everything stage 1 compiles is native code.
+GhcUnregisterised = NO
+GhcWithNativeCodeGen = YES
+GhcWithInterpreter = NO
+GhcWithSMP = NO
+GhcLibWays = v
+GhcRTSWays =
+SplitObjs = NO
+HADDOCK_DOCS = NO
+HSCOLOUR_SRCS = NO
+BUILD_DOCBOOK_HTML = NO
+BUILD_DOCBOOK_PS = NO
+BUILD_DOCBOOK_PDF = NO
+LATEX_DOCS = NO
+GhcStage1HcOpts = -O
+GhcStage2HcOpts = -O -fasm
+GhcLibHcOpts = -O -fasm
+
+# C flags for 2010 C, and -fwrapv for the C the unregisterised boot compiler
+# generates
+SRC_HC_OPTS = -H64m -O -optc-std=gnu89 -optc-fpermissive -optc-w -optc-fwrapv
+SRC_CC_OPTS += -std=gnu89 -fpermissive -w -fwrapv
+SRC_HSC2HS_OPTS += --cflag=-std=gnu89 --cflag=-fpermissive --cflag=-w
diff --git a/pkgs/development/compilers/ghc/bootstrap/6.12.3/default.nix b/pkgs/development/compilers/ghc/bootstrap/6.12.3/default.nix
new file mode 100644
index 000000000000..f08ffd15d724
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/6.12.3/default.nix
@@ -0,0 +1,25 @@
+# GHC 6.12.3 built by GHC 6.10.4, the first release of the ghc.mk build
+# system and the first registerised GHC of the chain: the native code
+# generator, without GHCi or profiling (build.mk).  The tarball's generated
+# parsers and lexers are used as shipped.
+{
+  mkGhc,
+  ncurses,
+  gmp,
+  ghc6104,
+}:
+
+mkGhc {
+  version = "6.12.3";
+  hash = "sha256-bL2+QVAR8sfRXk2FB1jY05P3Bhe4jLMjfSxgK7YOXmg=";
+  boot = ghc6104;
+  buildMk = ./build.mk;
+  configureCFlags = "-std=gnu89 -fpermissive -w";
+
+  patches = [ ./rts-gnuc-visibility.patch ];
+
+  buildInputs = [
+    gmp
+    ncurses
+  ];
+}
diff --git a/pkgs/development/compilers/ghc/bootstrap/6.12.3/rts-gnuc-visibility.patch b/pkgs/development/compilers/ghc/bootstrap/6.12.3/rts-gnuc-visibility.patch
new file mode 100644
index 000000000000..5d60f2440c46
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/6.12.3/rts-gnuc-visibility.patch
@@ -0,0 +1,16 @@
+Rts.h defines BEGIN_RTS_PRIVATE and END_RTS_PRIVATE as "#pragma GCC
+visibility" lines for gcc 5 and later, which did not exist in 2010.  A
+directive cannot come from a macro expansion, so every use fails to compile.
+Take the branch every gcc of the time took.
+
+--- a/includes/Rts.h
++++ b/includes/Rts.h
+@@ -57,7 +57,7 @@
+ #define RTS_PRIVATE  /* disabled: RTS_PRIVATE */
+ #endif
+ 
+-#if __GNUC__ > 4
++#if 0
+ #define BEGIN_RTS_PRIVATE #pragma GCC visibility push(hidden)
+ #define END_RTS_PRIVATE   #pragma GCC visibility pop
+ #else
diff --git a/pkgs/development/compilers/ghc/bootstrap/default.nix b/pkgs/development/compilers/ghc/bootstrap/default.nix
index 9b68811a200f..d22234775a79 100644
--- a/pkgs/development/compilers/ghc/bootstrap/default.nix
+++ b/pkgs/development/compilers/ghc/bootstrap/default.nix
@@ -43,4 +43,5 @@ lib.makeScope newScope (self: {
   mkGhc = self.callPackage ./make.nix { };
   ghc66 = self.callPackage ./6.6 { };
   ghc6104 = self.callPackage ./6.10.4 { };
+  ghc6123 = self.callPackage ./6.12.3 { };
 })
