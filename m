From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] ghc/bootstrap: add GHC 7.8.4
Date: Wed, 09 Dec 2026 16:32:21 +0000
Message-ID: <599909.patch.b8c6b2ea9cb5@nixpkgs.nixlore.dev>
In-Reply-To: <599909@nixpkgs.nixlore.dev>
References: <599909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599909/commits/b8c6b2ea9cb5f55d890fb0914f0713b54df20402
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 .../compilers/ghc/bootstrap/7.8.4/build.mk    | 27 +++++++++++++++++++
 .../compilers/ghc/bootstrap/7.8.4/default.nix | 24 +++++++++++++++++
 .../compilers/ghc/bootstrap/default.nix       |  1 +
 3 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/7.8.4/build.mk
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/7.8.4/default.nix

diff --git a/pkgs/development/compilers/ghc/bootstrap/7.8.4/build.mk b/pkgs/development/compilers/ghc/bootstrap/7.8.4/build.mk
new file mode 100644
index 000000000000..1342e79b1794
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/7.8.4/build.mk
@@ -0,0 +1,27 @@
+# A registerised compiler with the native code generator, without GHCi,
+# profiling or documentation
+GhcUnregisterised = NO
+GhcWithNativeCodeGen = YES
+GhcWithInterpreter = NO
+GhcWithSMP = NO
+GhcLibWays = v
+GhcRTSWays =
+# Static only, as the GHCs before 7.8
+DYNAMIC_BY_DEFAULT = NO
+DYNAMIC_GHC_PROGRAMS = NO
+DYNAMIC_TOO = NO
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
+# C flags for 2014 C, and -fwrapv for any C the compilers generate
+SRC_HC_OPTS = -H64m -O -optc-std=gnu89 -optc-fpermissive -optc-w -optc-fwrapv
+SRC_CC_OPTS += -std=gnu89 -fpermissive -w -fwrapv
+SRC_HSC2HS_OPTS += --cflag=-std=gnu89 --cflag=-fpermissive --cflag=-w
diff --git a/pkgs/development/compilers/ghc/bootstrap/7.8.4/default.nix b/pkgs/development/compilers/ghc/bootstrap/7.8.4/default.nix
new file mode 100644
index 000000000000..f22b1bce4054
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/7.8.4/default.nix
@@ -0,0 +1,24 @@
+# GHC 7.8.4 built by GHC 7.4.2: registerised with the native code generator,
+# statically linked, without GHCi or profiling (build.mk).  The last GHC of
+# the chain on GMP 6.1.2.  The tarball's generated parsers and lexers are used
+# as shipped.
+{
+  mkGhc,
+  ncurses,
+  gmp,
+  ghc742,
+}:
+
+mkGhc {
+  version = "7.8.4";
+  hash = "sha256-wxnNlK2yhBd+0ObSFUbtC5AK2EuGuHwGqZ6sNRUpgsQ=";
+  srcExtension = "xz";
+  boot = ghc742;
+  buildMk = ./build.mk;
+  configureCFlags = "-std=gnu89 -fpermissive -w";
+
+  buildInputs = [
+    gmp
+    ncurses
+  ];
+}
diff --git a/pkgs/development/compilers/ghc/bootstrap/default.nix b/pkgs/development/compilers/ghc/bootstrap/default.nix
index 145c8579d8c2..f43e80c60082 100644
--- a/pkgs/development/compilers/ghc/bootstrap/default.nix
+++ b/pkgs/development/compilers/ghc/bootstrap/default.nix
@@ -45,4 +45,5 @@ lib.makeScope newScope (self: {
   ghc6104 = self.callPackage ./6.10.4 { };
   ghc6123 = self.callPackage ./6.12.3 { };
   ghc742 = self.callPackage ./7.4.2 { };
+  ghc784 = self.callPackage ./7.8.4 { };
 })
