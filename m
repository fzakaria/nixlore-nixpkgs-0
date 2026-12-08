From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] swiftPackages.swift: add additional, optional tools to the toolchain
Date: Tue, 08 Dec 2026 15:48:34 +0000
Message-ID: <599390.patch.c0b57c117ccd@nixpkgs.nixlore.dev>
In-Reply-To: <599390@nixpkgs.nixlore.dev>
References: <599390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599390/commits/c0b57c117ccd85b718684f84ab510ca9c24574c7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package adds a toolchain for end-users to use. It is intended to
provide the same binaries as upstrema Swift distributions.

(cherry picked from commit dd5d0c85e40be111e9bd41bc532c0ce04034ecb8)
---
 .../swift/by-name/sw/swift/package.nix        | 43 ++++++++++++++++++-
 1 file changed, 42 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift/package.nix
index 936f730c5d7f..d2cfc494e6e3 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift/package.nix
@@ -15,15 +15,24 @@
   swift-corelibs-foundation,
   swift-corelibs-libdispatch,
   swift-corelibs-xctest,
+  swift-docc,
   swift-driver,
+  swift-format,
   swift-foundation,
   swift-foundation-icu,
   swift-testing,
   swiftc,
+  swiftpm,
   symlinkJoin,
   swift_release,
   enableRepl ? true, # Whether to build and include LLDB for the Swift REPL.
-  enableSourceKitLSP ? true, # Whether to include sourcekit-lsp, which is expected to be in the toolchain.
+  # Toolchain options.
+  enableClangTools ? false,
+  enableDocC ? false,
+  enableLlvmTools ? false,
+  enableSourceKitLSP ? true,
+  enableSwiftFormat ? false,
+  enableSwiftPM ? false,
 }:
 
 let
@@ -51,10 +60,16 @@ let
       # LLDB is used by `swift repl` to provide the REPL.
       llvmPackages.lldb.out
     ]
+    ++ lib.optionals enableDocC [
+      swift-docc.out
+    ]
     ++ lib.optionals enableSourceKitLSP [
       sourcekit-lsp.out
       indexstore-db.out
     ]
+    ++ lib.optionals enableSwiftFormat [
+      swift-format.out
+    ]
     ++ lib.optionals includeTesting [
       swift-corelibs-xctest.dev
       swift-testing.dev
@@ -113,6 +128,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
+  # SwiftPM can’t be symlinked into the toolchain. Deployment targets on Darwin don’t work correctly when it is.
+  propagatedBuildInputs = lib.optionals enableSwiftPM [ swiftpm.out ];
+
   # Will effectively be `buildInputs` when swift is put in `nativeBuildInputs`.
   depsTargetTargetPropagated =
     lib.optionals stdenv.targetPlatform.isDarwin [ propagated-sdk ]
@@ -120,6 +138,7 @@ stdenv.mkDerivation (finalAttrs: {
       # Propagate the stdlib to make sure the linker wrapper will pick up the dynamic and static libraries.
       stdlib
     ]
+    ++ lib.optionals enableSwiftPM [ swiftpm ]
     ++ lib.optionals includeTesting [
       swift-corelibs-xctest.out
       swift-testing.out
@@ -195,6 +214,28 @@ stdenv.mkDerivation (finalAttrs: {
 
     recordPropagatedDependencies
 
+    ${lib.optionalString enableClangTools ''
+      # Use the Swift LLVM version of Clang to match the version the version of clangd.
+      rm "$out/bin/clang" "$out/bin/clang++"
+      ln -s ${lib.escapeShellArg (lib.getExe' llvmPackages.clang "clang")} "$out/bin/clang"
+      ln -s ${lib.escapeShellArg (lib.getExe' llvmPackages.clang "clang++")} "$out/bin/clang++"
+      ln -s ${lib.escapeShellArg (lib.getExe' llvmPackages.clang-tools "clangd")} "$out/bin/clangd"
+    ''}
+    ${lib.optionalString enableLlvmTools ''
+      declare -a llvmTools=(
+        llvm-ar
+        llvm-cov
+        llvm-nm
+        llvm-objcopy
+        llvm-objdump
+        llvm-profdata
+        llvm-symbolizer
+      )
+      for tool in "''${llvmTools[@]}"; do
+        ln -s ${lib.escapeShellArg llvmPackages.llvm}/bin/$tool "$out/bin/$(basename "$tool")"
+      done
+      ln -s llvm-ar "$out/bin/llvm-ranlib"
+    ''}
     ${lib.optionalString (stdlib != null) ''
       # Can’t use `replaceVars` because it needs to substitute $out.
       substitute ${./setup-hook.sh} "$out/nix-support/setup-hook" \
