From: "gen740" <54583542+gen740@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cc-wrapper: wrap clang-scan-deps
Date: Tue, 28 Apr 2026 06:06:04 +0000
Message-ID: <514323.patch.f1be15e82a1c@nixpkgs.nixlore.dev>
In-Reply-To: <514323@nixpkgs.nixlore.dev>
References: <514323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514323/commits/f1be15e82a1c0c639291286ce3965cc072cbb7b2
X-GitHub-Login: gen740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the `wrap` function with a dedicated wrapper script that extends
C_INCLUDE_PATH and CPLUS_INCLUDE_PATH from NIX_CFLAGS_COMPILE and the
cc-wrapper's nix-support files, so that clang-scan-deps can find Nix
headers when scanning C++ module dependencies.
---
 pkgs/build-support/cc-wrapper/default.nix                 | 8 ++++++++
 .../compilers/llvm/common/clang-tools/default.nix         | 3 +++
 .../development/compilers/llvm/common/clang-tools/wrapper | 8 ++++----
 3 files changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 8576ad7d9d14..aab3613ef33a 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -556,6 +556,14 @@ stdenvNoCC.mkDerivation {
     fi
   ''
 
+  # This is used by C++20 modules support in cmake.
+  + optionalString isClang ''
+    if [ -e $ccPath/clang-scan-deps${exeSuffix} ]; then
+      export clang="$out"
+      wrap ${targetPrefix}clang-scan-deps ${../../development/compilers/llvm/common/clang-tools/wrapper} $ccPath/clang-scan-deps${exeSuffix}
+    fi
+  ''
+
   # No need to wrap gnat, gnatkr, gnatname or gnatprep; we can just symlink them in
   + optionalString cc.langAda or false ''
     for cmd in gnatbind gnatchop gnatclean gnatlink gnatls gnatmake; do
diff --git a/pkgs/development/compilers/llvm/common/clang-tools/default.nix b/pkgs/development/compilers/llvm/common/clang-tools/default.nix
index 5d11dd05276f..c38a8c710872 100644
--- a/pkgs/development/compilers/llvm/common/clang-tools/default.nix
+++ b/pkgs/development/compilers/llvm/common/clang-tools/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   runCommand,
   writeText,
+  runtimeShell,
   clang-unwrapped,
   clang,
   libcxxClang,
@@ -17,6 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = lib.getVersion clang-unwrapped;
   dontUnpack = true;
   clang = if enableLibcxx then libcxxClang else clang;
+  shell = runtimeShell;
 
   installPhase = ''
     runHook preInstall
@@ -38,6 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
       fi
 
       cp $toolPath $out/bin/$toolName-unwrapped
+      export prog="$out/bin/$toolName-unwrapped"
       substituteAll ${./wrapper} $out/bin/$toolName
       chmod +x $out/bin/$toolName
     done
diff --git a/pkgs/development/compilers/llvm/common/clang-tools/wrapper b/pkgs/development/compilers/llvm/common/clang-tools/wrapper
index 6601d6875f8e..0319f100108a 100755
--- a/pkgs/development/compilers/llvm/common/clang-tools/wrapper
+++ b/pkgs/development/compilers/llvm/common/clang-tools/wrapper
@@ -1,4 +1,4 @@
-#!/bin/sh
+#! @shell@
 
 buildcpath() {
   local path after
@@ -15,7 +15,7 @@ buildcpath() {
     esac
     shift
   done
-  echo $path${after:+':'}$after
+  printf "%s" "$path${after:+:}$after"
 }
 
 buildcpluspath() {
@@ -33,7 +33,7 @@ buildcpluspath() {
     esac
     shift
   done
-  echo $path${after:+':'}$after
+  printf "%s" "$path${after:+:}$after"
 }
 
 # When user passes `--query-driver`, avoid extending `CPATH` et al, since we
@@ -55,4 +55,4 @@ if [ "$extendcpath" = true ]; then
                                                                                             $(<@clang@/nix-support/libc-cflags))
 fi
 
-@out@/bin/$(basename $0)-unwrapped "$@"
+exec @prog@ "$@"
