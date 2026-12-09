From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] ghc/bootstrap: add GHC 7.4.2
Date: Wed, 09 Dec 2026 16:32:20 +0000
Message-ID: <599909.patch.a4d4a1c9becb@nixpkgs.nixlore.dev>
In-Reply-To: <599909@nixpkgs.nixlore.dev>
References: <599909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599909/commits/a4d4a1c9becb7781fbd5df1d63719e480773faa5
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 .../compilers/ghc/bootstrap/7.4.2/build.mk    | 23 +++++++++++++++
 .../compilers/ghc/bootstrap/7.4.2/default.nix | 29 +++++++++++++++++++
 .../compilers/ghc/bootstrap/default.nix       |  1 +
 3 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/7.4.2/build.mk
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/7.4.2/default.nix

diff --git a/pkgs/development/compilers/ghc/bootstrap/7.4.2/build.mk b/pkgs/development/compilers/ghc/bootstrap/7.4.2/build.mk
new file mode 100644
index 000000000000..318d7ce352e1
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/7.4.2/build.mk
@@ -0,0 +1,23 @@
+# A registerised compiler with the native code generator, without GHCi,
+# profiling or documentation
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
+# C flags for 2012 C, and -fwrapv for any C the compilers generate
+SRC_HC_OPTS = -H64m -O -optc-std=gnu89 -optc-fpermissive -optc-w -optc-fwrapv
+SRC_CC_OPTS += -std=gnu89 -fpermissive -w -fwrapv
+SRC_HSC2HS_OPTS += --cflag=-std=gnu89 --cflag=-fpermissive --cflag=-w
diff --git a/pkgs/development/compilers/ghc/bootstrap/7.4.2/default.nix b/pkgs/development/compilers/ghc/bootstrap/7.4.2/default.nix
new file mode 100644
index 000000000000..fc894058cf95
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/7.4.2/default.nix
@@ -0,0 +1,29 @@
+# GHC 7.4.2 built by GHC 6.12.3: registerised with the native code generator,
+# without GHCi or profiling (build.mk).  7.4.2 asks for a 6.12 or later as the
+# bootstrapping compiler, so 7.0 and 7.2 are skipped.  The tarball's
+# generated parsers and lexers are used as shipped.
+{
+  mkGhc,
+  ncurses,
+  gmp,
+  ghc6123,
+}:
+
+mkGhc {
+  version = "7.4.2";
+  hash = "sha256-8u4SiaM8xwU5KHEphBrMfq8WESu2DFm1pu6RiHv9g20=";
+  boot = ghc6123;
+  buildMk = ./build.mk;
+  configureCFlags = "-std=gnu89 -fpermissive -w";
+
+  # The tarball comes with utils/ghc-pwd/dist-boot, a ghc-pwd binary built by
+  # the release's own GHC.  configure rebuilds it anyway.
+  postUnpack = ''
+    rm -r "$sourceRoot/utils/ghc-pwd/dist-boot"
+  '';
+
+  buildInputs = [
+    gmp
+    ncurses
+  ];
+}
diff --git a/pkgs/development/compilers/ghc/bootstrap/default.nix b/pkgs/development/compilers/ghc/bootstrap/default.nix
index d22234775a79..145c8579d8c2 100644
--- a/pkgs/development/compilers/ghc/bootstrap/default.nix
+++ b/pkgs/development/compilers/ghc/bootstrap/default.nix
@@ -44,4 +44,5 @@ lib.makeScope newScope (self: {
   ghc66 = self.callPackage ./6.6 { };
   ghc6104 = self.callPackage ./6.10.4 { };
   ghc6123 = self.callPackage ./6.12.3 { };
+  ghc742 = self.callPackage ./7.4.2 { };
 })
