From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] ghc/bootstrap: add GHC 8.4.4
Date: Wed, 09 Dec 2026 16:32:23 +0000
Message-ID: <599909.patch.a0a385d3dc67@nixpkgs.nixlore.dev>
In-Reply-To: <599909@nixpkgs.nixlore.dev>
References: <599909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599909/commits/a0a385d3dc677b1487520753012e408a1214ecf4
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 .../compilers/ghc/bootstrap/8.4.4/build.mk    | 28 +++++++++++++++++++
 .../compilers/ghc/bootstrap/8.4.4/default.nix | 25 +++++++++++++++++
 .../compilers/ghc/bootstrap/default.nix       |  1 +
 3 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/8.4.4/build.mk
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/8.4.4/default.nix

diff --git a/pkgs/development/compilers/ghc/bootstrap/8.4.4/build.mk b/pkgs/development/compilers/ghc/bootstrap/8.4.4/build.mk
new file mode 100644
index 000000000000..b3aa703acf15
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/8.4.4/build.mk
@@ -0,0 +1,28 @@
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
+SplitSections = NO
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
diff --git a/pkgs/development/compilers/ghc/bootstrap/8.4.4/default.nix b/pkgs/development/compilers/ghc/bootstrap/8.4.4/default.nix
new file mode 100644
index 000000000000..313902031602
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/8.4.4/default.nix
@@ -0,0 +1,25 @@
+# GHC 8.4.4 built by GHC 8.0.2: registerised with the native code generator,
+# statically linked, without GHCi or profiling (build.mk).  The tarball's
+# generated parsers and lexers are used as shipped.
+{
+  mkGhc,
+  ncurses,
+  currentGmp,
+  ghc802,
+}:
+
+mkGhc {
+  version = "8.4.4";
+  hash = "sha256-ERF3NaWOUHxIHAnz85rloxTp+/SfwxCVKPmep5WQBLI=";
+  srcExtension = "xz";
+  boot = ghc802;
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
index d04b5832cba8..87c8e5ebca0a 100644
--- a/pkgs/development/compilers/ghc/bootstrap/default.nix
+++ b/pkgs/development/compilers/ghc/bootstrap/default.nix
@@ -50,4 +50,5 @@ lib.makeScope newScope (self: {
   ghc742 = self.callPackage ./7.4.2 { };
   ghc784 = self.callPackage ./7.8.4 { };
   ghc802 = self.callPackage ./8.0.2 { };
+  ghc844 = self.callPackage ./8.4.4 { };
 })
