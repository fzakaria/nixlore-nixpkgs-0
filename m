From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] ghc/bootstrap: add GHC 8.8.4
Date: Wed, 09 Dec 2026 16:32:24 +0000
Message-ID: <599909.patch.34fadcf02bfd@nixpkgs.nixlore.dev>
In-Reply-To: <599909@nixpkgs.nixlore.dev>
References: <599909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599909/commits/34fadcf02bfdb300b7beaef3cf4182a18ea980e7
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 .../compilers/ghc/bootstrap/8.8.4/build.mk    | 30 +++++++++++++++++++
 .../compilers/ghc/bootstrap/8.8.4/default.nix | 25 ++++++++++++++++
 .../compilers/ghc/bootstrap/default.nix       |  1 +
 3 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/8.8.4/build.mk
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/8.8.4/default.nix

diff --git a/pkgs/development/compilers/ghc/bootstrap/8.8.4/build.mk b/pkgs/development/compilers/ghc/bootstrap/8.8.4/build.mk
new file mode 100644
index 000000000000..3fe29a8502e7
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/8.8.4/build.mk
@@ -0,0 +1,30 @@
+# A registerised compiler with the native code generator, GHCi and the
+# threaded runtime system, statically linked, without profiling or
+# documentation.  8.8.4's DynFlags.hs does not compile without GHCi, and the
+# Hadrian of later releases runs with -qg, which a runtime system without SMP
+# rejects.
+GhcUnregisterised = NO
+GhcWithNativeCodeGen = YES
+GhcWithInterpreter = YES
+GhcWithSMP = YES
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
diff --git a/pkgs/development/compilers/ghc/bootstrap/8.8.4/default.nix b/pkgs/development/compilers/ghc/bootstrap/8.8.4/default.nix
new file mode 100644
index 000000000000..42f95ef3ddad
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/8.8.4/default.nix
@@ -0,0 +1,25 @@
+# GHC 8.8.4 built by GHC 8.4.4: registerised with the native code generator,
+# GHCi and the threaded runtime system, statically linked, without profiling
+# (build.mk).  The tarball's generated parsers and lexers are used as shipped.
+{
+  mkGhc,
+  ncurses,
+  currentGmp,
+  ghc844,
+}:
+
+mkGhc {
+  version = "8.8.4";
+  hash = "sha256-8FBeOLIjX/nxCQtR9E1sjv03EGjlprtCoqbYtntf/C0=";
+  srcExtension = "xz";
+  boot = ghc844;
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
index 87c8e5ebca0a..464b371c8f91 100644
--- a/pkgs/development/compilers/ghc/bootstrap/default.nix
+++ b/pkgs/development/compilers/ghc/bootstrap/default.nix
@@ -51,4 +51,5 @@ lib.makeScope newScope (self: {
   ghc784 = self.callPackage ./7.8.4 { };
   ghc802 = self.callPackage ./8.0.2 { };
   ghc844 = self.callPackage ./8.4.4 { };
+  ghc884 = self.callPackage ./8.8.4 { };
 })
