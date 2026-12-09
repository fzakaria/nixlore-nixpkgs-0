From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] haskell.compiler.ghc902Bootstrap: init at 9.0.2
Date: Wed, 09 Dec 2026 16:32:25 +0000
Message-ID: <599909.patch.d423f2a57b96@nixpkgs.nixlore.dev>
In-Reply-To: <599909@nixpkgs.nixlore.dev>
References: <599909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599909/commits/d423f2a57b964437f4b2933a82f1505f3ea4c01d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 .../compilers/ghc/bootstrap/9.0.2/build.mk    | 28 +++++++++++++
 .../compilers/ghc/bootstrap/9.0.2/default.nix | 42 +++++++++++++++++++
 .../compilers/ghc/bootstrap/default.nix       |  1 +
 .../compilers/ghc/bootstrap/make.nix          |  4 ++
 pkgs/top-level/haskell-packages.nix           | 17 ++++++--
 5 files changed, 88 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/9.0.2/build.mk
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/9.0.2/default.nix

diff --git a/pkgs/development/compilers/ghc/bootstrap/9.0.2/build.mk b/pkgs/development/compilers/ghc/bootstrap/9.0.2/build.mk
new file mode 100644
index 000000000000..5dd8391e217b
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/9.0.2/build.mk
@@ -0,0 +1,28 @@
+# A registerised compiler with the native code generator, GHCi and the
+# threaded runtime system, statically linked, without profiling or
+# documentation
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
diff --git a/pkgs/development/compilers/ghc/bootstrap/9.0.2/default.nix b/pkgs/development/compilers/ghc/bootstrap/9.0.2/default.nix
new file mode 100644
index 000000000000..e461e2b93307
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/9.0.2/default.nix
@@ -0,0 +1,42 @@
+# GHC 9.0.2 built by GHC 8.8.4, the last release with the make build system:
+# registerised with the native code generator, GHCi and the threaded runtime
+# system, statically linked, without profiling (build.mk).  The tarball's
+# generated parsers and lexers are used as shipped.
+{
+  lib,
+  mkGhc,
+  ncurses,
+  currentGmp,
+  ghc884,
+}:
+
+mkGhc {
+  version = "9.0.2";
+  hash = "sha256-FA5CuWNGMi0aOesXYCvNx24pICitSmkoayMLqxiKkZc=";
+  srcExtension = "xz";
+  boot = ghc884;
+  buildMk = ./build.mk;
+  configureCFlags = "-std=gnu11 -w";
+
+  # The tarball comes with a build of containers by the release's own GHC
+  # (libraries/containers/containers/dist-install) and an object file in
+  # utils/hsc2hs.  Nothing uses them.
+  postUnpack = ''
+    rm -r "$sourceRoot/libraries/containers/containers/dist-install"
+    rm "$sourceRoot/utils/hsc2hs/test.o"
+  '';
+
+  # ghc-bignum records GMP's directories only when configure is given them,
+  # and programs the installed compiler links need them outside this build
+  configureFlags = [
+    "--with-gmp-includes=${lib.getDev currentGmp}/include"
+    "--with-gmp-libraries=${lib.getLib currentGmp}/lib"
+  ];
+
+  buildInputs = [
+    currentGmp
+    ncurses
+  ];
+
+  enableParallelBuilding = true;
+}
diff --git a/pkgs/development/compilers/ghc/bootstrap/default.nix b/pkgs/development/compilers/ghc/bootstrap/default.nix
index 464b371c8f91..c48089511cd0 100644
--- a/pkgs/development/compilers/ghc/bootstrap/default.nix
+++ b/pkgs/development/compilers/ghc/bootstrap/default.nix
@@ -52,4 +52,5 @@ lib.makeScope newScope (self: {
   ghc802 = self.callPackage ./8.0.2 { };
   ghc844 = self.callPackage ./8.4.4 { };
   ghc884 = self.callPackage ./8.8.4 { };
+  ghc902 = self.callPackage ./9.0.2 { };
 })
diff --git a/pkgs/development/compilers/ghc/bootstrap/make.nix b/pkgs/development/compilers/ghc/bootstrap/make.nix
index 9369d30289af..4001fec5b248 100644
--- a/pkgs/development/compilers/ghc/bootstrap/make.nix
+++ b/pkgs/development/compilers/ghc/bootstrap/make.nix
@@ -69,6 +69,10 @@ stdenv.mkDerivation (
     passthru = {
       inherit (boot) nonPie;
       inherit boot;
+      # What Nixpkgs' Haskell package sets ask of a compiler
+      targetPrefix = "";
+      haskellCompilerName = "ghc-${version}";
+      enableShared = false;
     };
 
     meta = chainMeta // {
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 6ca5ffff898e..4350fb8d3598 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -17,6 +17,7 @@ let
     "ghc966DebianBinary"
     "ghc984Binary"
     "ghc622Bootstrap" # GHCs bootstrapped from source
+    "ghc902Bootstrap"
   ];
 
   haskellLibUncomposable = import ../development/haskell-modules/lib {
@@ -93,6 +94,10 @@ in
   compiler = pkgs.lib.recurseIntoAttrs (
     let
       bb = pkgsBuildBuild.haskell;
+      # The chain of GHCs built from source through Hugs and MicroHs
+      ghcBootstrap = callPackage ../development/compilers/ghc/bootstrap {
+        inherit (bb.compiler) microhs;
+      };
     in
     {
       # Required to bootstrap 9.4.8.
@@ -105,10 +110,8 @@ in
       ghc984Binary = callPackage ../development/compilers/ghc/9.8.4-binary.nix { };
 
       # Built from source through Hugs and MicroHs, without a GHC binary
-      ghc622Bootstrap =
-        (callPackage ../development/compilers/ghc/bootstrap {
-          inherit (bb.compiler) microhs;
-        }).ghc622;
+      ghc622Bootstrap = ghcBootstrap.ghc622;
+      ghc902Bootstrap = ghcBootstrap.ghc902;
 
       ghc948 = callPackage ../development/compilers/ghc/9.4.8.nix {
         bootPkgs =
@@ -277,6 +280,12 @@ in
         compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-9.0.x.nix { };
         packageSetConfig = bootstrapPackageSet;
       };
+      ghc902Bootstrap = callPackage ../development/haskell-modules {
+        buildHaskellPackages = bh.packages.ghc902Bootstrap;
+        ghc = bh.compiler.ghc902Bootstrap;
+        compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-9.0.x.nix { };
+        packageSetConfig = bootstrapPackageSet;
+      };
       ghc966DebianBinary = callPackage ../development/haskell-modules {
         buildHaskellPackages = bh.packages.ghc966DebianBinary;
         ghc = bh.compiler.ghc966DebianBinary;
