From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] haskell.compiler.ghc966DebianBinary: bootstrap natively on riscv64-linux
Date: Thu, 06 Aug 2026 09:40:00 +0000
Message-ID: <549823.patch.df802e1814c3@nixpkgs.nixlore.dev>
In-Reply-To: <549823@nixpkgs.nixlore.dev>
References: <549823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549823/commits/df802e1814c36203d924046b8ac1fde18e5461d9
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/ghc/9.6.6-debian-binary.nix     | 63 +++++++++++++++++--
 pkgs/top-level/haskell-packages.nix           |  6 ++
 2 files changed, 63 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/ghc/9.6.6-debian-binary.nix b/pkgs/development/compilers/ghc/9.6.6-debian-binary.nix
index e73d7b11dae2..1531bc4cf378 100644
--- a/pkgs/development/compilers/ghc/9.6.6-debian-binary.nix
+++ b/pkgs/development/compilers/ghc/9.6.6-debian-binary.nix
@@ -12,6 +12,8 @@
   libffi,
   coreutils,
   targetPackages,
+  llvmPackages,
+  replaceVarsWith,
 }:
 
 # Prebuilt only does native
@@ -20,10 +22,13 @@ assert stdenv.targetPlatform == stdenv.hostPlatform;
 let
   version = "9.6.6";
 
+  useLLVM = !(import ./common-have-ncg.nix { inherit lib stdenv version; });
+
   # GHC upstream doesn't release bindist tarballs for some platforms.
   # We're using Debian's binary package, and patching it into a usable-in-Nixpkgs state.
   ghcDebs = {
     powerpc64-linux = {
+      toolPrefix = "powerpc64-linux-gnu-";
       src = {
         urls = [
           "http://ftp.ports.debian.org/debian-ports/pool-ppc64/main/g/ghc/ghc_9.6.6-4_ppc64.deb"
@@ -51,6 +56,35 @@ let
         }
       ];
     };
+    riscv64-linux = {
+      toolPrefix = "riscv64-linux-gnu-";
+      src = {
+        urls = [
+          "https://deb.debian.org/debian/pool/main/g/ghc/ghc_9.6.6-4_riscv64.deb"
+          "https://snapshot.debian.org/archive/debian/20250218T211057Z/pool/main/g/ghc/ghc_9.6.6-4_riscv64.deb"
+        ];
+        sha256 = "01ff1fdec9e7581b05998b216399b316c41bdbbc813e3379c7f7a38223550ad0";
+      };
+      exePathForLibraryCheck = "ghc-debian-binary-9.6.6/usr/lib/ghc/bin/ghc-9.6.6";
+      archSpecificLibraries = [
+        {
+          nixPackage = gmp;
+          fileToCheckFor = null;
+        }
+        {
+          nixPackage = ncurses6;
+          fileToCheckFor = "libtinfo.so.6";
+        }
+        {
+          nixPackage = numactl;
+          fileToCheckFor = null;
+        }
+        {
+          nixPackage = libffi;
+          fileToCheckFor = null;
+        }
+      ];
+    };
   };
 
   debUsed =
@@ -66,6 +100,23 @@ let
     targetPackages.stdenv.cc
     targetPackages.stdenv.cc.bintools
     coreutils # for cat
+  ]
+  # GHC 9.6 has no NCG for riscv64, it uses LLVM.
+  ++ lib.optionals useLLVM [
+    (replaceVarsWith {
+      name = "subopt";
+      src = ./subopt.bash;
+      dir = "bin";
+      isExecutable = true;
+      preBuild = ''
+        name=opt
+      '';
+      replacements = {
+        inherit (stdenv) shell;
+        opt = lib.getExe' llvmPackages.llvm "opt";
+      };
+    })
+    (lib.getBin llvmPackages.llvm)
   ];
 
   extraLibraryMapping = {
@@ -191,11 +242,11 @@ stdenv.mkDerivation (finalAttrs: {
     # Patch ghc settings
     + ''
       substituteInPlace $out/lib/ghc/lib/settings \
-        --replace-fail powerpc64-linux-gnu-gcc gcc \
-        --replace-fail powerpc64-linux-gnu-g++ g++ \
-        --replace-fail powerpc64-linux-gnu-ld ld \
-        --replace-fail powerpc64-linux-gnu-ar ar \
-        --replace-fail powerpc64-linux-gnu-ranlib ranlib \
+        --replace-fail ${debUsed.toolPrefix}gcc gcc \
+        --replace-fail ${debUsed.toolPrefix}g++ g++ \
+        --replace-fail ${debUsed.toolPrefix}ld ld \
+        --replace-fail ${debUsed.toolPrefix}ar ar \
+        --replace-fail ${debUsed.toolPrefix}ranlib ranlib \
         --replace-fail llc-18 llc \
         --replace-fail opt-18 opt
     '';
@@ -247,7 +298,7 @@ stdenv.mkDerivation (finalAttrs: {
     targetPrefix = "";
     enableShared = true;
 
-    llvmPackages = null;
+    inherit llvmPackages;
 
     # Our Cabal compiler name
     haskellCompilerName = "ghc-${version}";
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index ac47671a24ad..a7603825fd28 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -121,6 +121,8 @@ in
           then
             # No bindist, "borrowing" the GHC from Debian
             bb.packages.ghc966DebianBinary
+          else if stdenv.buildPlatform.isRiscV64 then
+            bb.packages.ghc966DebianBinary
           else
             bb.packages.ghc948;
         inherit (buildPackages.python3Packages) sphinx;
@@ -136,6 +138,8 @@ in
           then
             # No bindist, "borrowing" the GHC from Debian
             bb.packages.ghc966DebianBinary
+          else if stdenv.buildPlatform.isRiscV64 then
+            bb.packages.ghc966DebianBinary
           else if stdenv.buildPlatform.isi686 then
             bb.packages.ghc948
           else
@@ -153,6 +157,8 @@ in
           then
             # No bindist, "borrowing" the GHC from Debian
             bb.packages.ghc966DebianBinary
+          else if stdenv.buildPlatform.isRiscV64 then
+            bb.packages.ghc966DebianBinary
           else if stdenv.buildPlatform.isi686 then
             bb.packages.ghc967
           else
