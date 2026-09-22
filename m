From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/19] swiftPackages.stdlib: change bitcode compilation method
Date: Tue, 22 Sep 2026 02:26:18 +0000
Message-ID: <565702.patch.16292472ae0c@nixpkgs.nixlore.dev>
In-Reply-To: <565702@nixpkgs.nixlore.dev>
References: <565702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565702/commits/16292472ae0c9218c6af8027c280e1a702d27aa8
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Splitting the compilation this way works better with newer versions of
the Swift LLVM fork (i.e., `llc` crashes while this approach doesn’t).
---
 .../compilers/swift/by-name/st/stdlib/package.nix     | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/st/stdlib/package.nix b/pkgs/development/compilers/swift/by-name/st/stdlib/package.nix
index be9c1cf8fdd5..e25b0241e6c7 100644
--- a/pkgs/development/compilers/swift/by-name/st/stdlib/package.nix
+++ b/pkgs/development/compilers/swift/by-name/st/stdlib/package.nix
@@ -1,8 +1,10 @@
 {
   lib,
+  llvmPackages,
   llvmPackages_upstream,
   stdenv,
   swiftc,
+  swift_release,
 }:
 
 let
@@ -70,10 +72,15 @@ in
       moveToOutput lib/swift/${swiftPlatform}/${stdenv.hostPlatform.swift.arch} "''${!outputDev}"
     ''
     # Convert LLVM bitcode files into native code to avoid requiring LTO for C++ interop.
+    # Note: This could be done with llc, but it crashes when converting object files from the Swift 6.3.3 stdlib.
     + lib.optionalString stdenv.hostPlatform.isElf ''
-      ${lib.escapeShellArg (lib.getExe' llvmPackages_upstream.llvm "llc")} stdlib/public/Cxx/${lib.toUpper stdenv.hostPlatform.swift.platform}/${stdenv.hostPlatform.swift.arch}/Cxx.o -o Cxx.o -filetype=obj
+      LLVM_DIS=${lib.escapeShellArg (lib.getExe' llvmPackages.llvm "llvm-dis")}
+      CLANG=${lib.escapeShellArg (lib.getExe' llvmPackages.clang.cc "clang")}
+      "$LLVM_DIS" stdlib/public/Cxx/${lib.toUpper stdenv.hostPlatform.swift.platform}/${stdenv.hostPlatform.swift.arch}/Cxx.o -o Cxx.ll
+      "$CLANG" -c Cxx.ll -o Cxx.o
       "$AR" Drs "''${!outputDev}/lib/libswiftCxx.a" Cxx.o
-      ${lib.escapeShellArg (lib.getExe' llvmPackages_upstream.llvm "llc")} stdlib/public/Cxx/std/${lib.toUpper stdenv.hostPlatform.swift.platform}/${stdenv.hostPlatform.swift.arch}/CxxStdlib.o -o CxxStdlib.o -filetype=obj
+      "$LLVM_DIS" stdlib/public/Cxx/std/${lib.toUpper stdenv.hostPlatform.swift.platform}/${stdenv.hostPlatform.swift.arch}/CxxStdlib.o -o CxxStdlib.ll
+      "$CLANG" -c CxxStdlib.ll -o CxxStdlib.o
       "$AR" Drs "''${!outputDev}/lib/libswiftCxxStdlib.a" CxxStdlib.o
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
