From: "Julian Stecklina" <julian.stecklina@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cc-wrapper: don't hardcode C++ compiler name
Date: Mon, 02 Feb 2026 14:49:35 +0000
Message-ID: <486298.patch.9e4426c5c14d@nixpkgs.nixlore.dev>
In-Reply-To: <486298@nixpkgs.nixlore.dev>
References: <486298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486298/commits/9e4426c5c14db7324af764bf6aa9efdb8c7a86b6
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/default.nix      | 18 ++++++------------
 pkgs/development/compilers/gcc/default.nix     |  2 ++
 .../compilers/llvm/common/clang/default.nix    |  1 +
 pkgs/stdenv/linux/bootstrap-tools/glibc.nix    |  1 +
 pkgs/stdenv/linux/bootstrap-tools/musl.nix     |  1 +
 5 files changed, 11 insertions(+), 12 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 9bb07456e8f2..551c79031de8 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -32,6 +32,7 @@
   gnugrep ? null,
   expand-response-params,
   libcxx ? null,
+  cxxName ? cc.cxxName or null,
 
   # Whether or not to add `-B` and `-L` to `nix-support/cc-{c,ld}flags`
   useCcForLibs ?
@@ -523,32 +524,25 @@ stdenvNoCC.mkDerivation {
   # version.
   + ''
     export named_cc=${targetPrefix}cc
-    export named_cxx=${targetPrefix}c++
+    export named_cxx=${targetPrefix}${if cxxName != null then cxxName else "c++"}
 
     if [ -e $ccPath/${targetPrefix}gcc${exeSuffix} ]; then
       wrap ${targetPrefix}gcc $wrapper $ccPath/${targetPrefix}gcc${exeSuffix}
       ln -s ${targetPrefix}gcc $out/bin/${targetPrefix}cc
       export named_cc=${targetPrefix}gcc
-      export named_cxx=${targetPrefix}g++
     elif [ -e $ccPath/clang${exeSuffix} ]; then
       wrap ${targetPrefix}clang $wrapper $ccPath/clang${exeSuffix}
       ln -s ${targetPrefix}clang $out/bin/${targetPrefix}cc
       export named_cc=${targetPrefix}clang
-      export named_cxx=${targetPrefix}clang++
     elif [ -e $ccPath/arocc${exeSuffix} ]; then
       wrap ${targetPrefix}arocc $wrapper $ccPath/arocc${exeSuffix}
       ln -s ${targetPrefix}arocc $out/bin/${targetPrefix}cc
       export named_cc=${targetPrefix}arocc
     fi
-
-    if [ -e $ccPath/${targetPrefix}g++${exeSuffix} ]; then
-      wrap ${targetPrefix}g++ $wrapper $ccPath/${targetPrefix}g++${exeSuffix}
-      ln -s ${targetPrefix}g++ $out/bin/${targetPrefix}c++
-    elif [ -e $ccPath/clang++${exeSuffix} ]; then
-      wrap ${targetPrefix}clang++ $wrapper $ccPath/clang++${exeSuffix}
-      ln -s ${targetPrefix}clang++ $out/bin/${targetPrefix}c++
-    fi
-
+  '' + lib.optionalString (cxxName != null) ''
+      wrap ${targetPrefix}${cxxName} $wrapper $ccPath/${if isGNU then targetPrefix else ""}${cxxName}${exeSuffix}
+      ln -s ${targetPrefix}${cxxName} $out/bin/${targetPrefix}c++
+  '' + ''
     if [ -e $ccPath/${targetPrefix}cpp${exeSuffix} ]; then
       wrap ${targetPrefix}cpp $wrapper $ccPath/${targetPrefix}cpp${exeSuffix}
     elif [ -e $ccPath/cpp${exeSuffix} ]; then
diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
index f7a19a73673b..74b1aee8fd37 100644
--- a/pkgs/development/compilers/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/default.nix
@@ -408,6 +408,8 @@ pipe
             "fortify"
             "format"
           ];
+      } // lib.optionalAttrs langCC {
+        cxxName = "g++";
       };
 
       enableParallelBuilding = true;
diff --git a/pkgs/development/compilers/llvm/common/clang/default.nix b/pkgs/development/compilers/llvm/common/clang/default.nix
index aca810bce2bc..a0cf5734b2f1 100644
--- a/pkgs/development/compilers/llvm/common/clang/default.nix
+++ b/pkgs/development/compilers/llvm/common/clang/default.nix
@@ -188,6 +188,7 @@ stdenv.mkDerivation (
     passthru = {
       inherit libllvm;
       isClang = true;
+      cxxName = "clang++";
       hardeningUnsupportedFlagsByTargetPlatform =
         targetPlatform:
         [ "fortify3" ]
diff --git a/pkgs/stdenv/linux/bootstrap-tools/glibc.nix b/pkgs/stdenv/linux/bootstrap-tools/glibc.nix
index a4cc15fb4e0d..f9a25f82b9b4 100644
--- a/pkgs/stdenv/linux/bootstrap-tools/glibc.nix
+++ b/pkgs/stdenv/linux/bootstrap-tools/glibc.nix
@@ -24,6 +24,7 @@ derivation (
     langC = true;
     langCC = true;
     isGNU = true;
+    cxxName = "g++";
     hardeningUnsupportedFlags = [
       "fortify3"
       "shadowstack"
diff --git a/pkgs/stdenv/linux/bootstrap-tools/musl.nix b/pkgs/stdenv/linux/bootstrap-tools/musl.nix
index cc892451b62e..01d33586ec3e 100644
--- a/pkgs/stdenv/linux/bootstrap-tools/musl.nix
+++ b/pkgs/stdenv/linux/bootstrap-tools/musl.nix
@@ -24,6 +24,7 @@ derivation (
     langC = true;
     langCC = true;
     isGNU = true;
+    cxxName = "g++";
     hardeningUnsupportedFlags = [
       "fortify3"
       "shadowstack"
