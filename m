From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] swiftPackages_ng.swift: enable the REPL
Date: Sun, 30 Aug 2026 03:42:55 +0000
Message-ID: <557896.patch.eef51f196ca5@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/eef51f196ca556156312ade5ef1fca063b632f5b
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LLDB needs to be symlinked into the toolchain for the REPL to work. It
needs to be able to find both the Swift shared libraries and modules.
---
 .../swift_ng/by-name/sw/swift/package.nix     | 25 +++++++++++++++++++
 pkgs/top-level/swift-packages.nix             |  2 ++
 2 files changed, 27 insertions(+)

diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift/package.nix b/pkgs/development/compilers/swift_ng/by-name/sw/swift/package.nix
index 5216918eec0f..0a7167b77fc7 100644
--- a/pkgs/development/compilers/swift_ng/by-name/sw/swift/package.nix
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift/package.nix
@@ -2,6 +2,7 @@
   lib,
   apple-sdk_14,
   apple-sdk_26,
+  llvmPackages,
   llvmPackages_upstream,
   patchelf,
   stdenv,
@@ -14,6 +15,7 @@
   swiftc,
   symlinkJoin,
   swift_release,
+  enableRepl ? true, # Whether to build and include LLDB for the Swift REPL.
 }:
 
 let
@@ -31,6 +33,10 @@ let
       swiftc.out
       swiftc.dev
     ]
+    ++ lib.optionals enableRepl [
+      # LLDB is used by `swift repl` to provide the REPL.
+      llvmPackages.lldb.out
+    ]
     ++ lib.optionals (stdlib != null) [
       stdlib.dev
       stdlib.out
@@ -173,6 +179,25 @@ stdenv.mkDerivation (finalAttrs: {
         --replace-fail @swiftPath@ "$out" \
         --replace-fail @swiftPlatform@ ${stdenv.hostPlatform.swift.platform}
     ''}
+    ${lib.optionalString enableRepl ''
+      # LLDB expects to find Swift relative to its location. Both the wrapper and its binary need copied,
+      # and the wrapper needs updated to find the binary in the new location.
+      lldbBinPath=$(dirname $(readlink "$out/bin/lldb"))
+      for lldbExe in lldb .lldb-wrapped; do
+        rm "$out/bin/$lldbExe"
+        cp "$lldbBinPath/$lldbExe" "$out/bin/$lldbExe"
+      done
+      substituteInPlace "$out/bin/lldb" \
+        --replace-fail "$lldbBinPath" "$out/bin"
+      ${lib.optionalString stdenv.hostPlatform.isElf ''
+        # LLDB tries to find the Swift resource folder relative to where it finds `liblldb.so` via RPATH.
+        oldRpaths=$(patchelf --print-rpath "$out/bin/.lldb-wrapped")
+        lldbRpath=${lib.escapeShellArg llvmPackages.lldb.out}
+
+        chmod u+w "$out/bin/.lldb-wrapped"
+        patchelf --set-rpath "''${oldRpaths/$lldbRpath/$out}" "$out/bin/.lldb-wrapped"
+      ''}
+    ''}
     chmod -R u-w "$out/bin" "$out/lib" "$out/nix-support"
 
     # Have to invoke manually because of `buildCommand`.
diff --git a/pkgs/top-level/swift-packages.nix b/pkgs/top-level/swift-packages.nix
index dcb87adbced3..5d38c7082f20 100644
--- a/pkgs/top-level/swift-packages.nix
+++ b/pkgs/top-level/swift-packages.nix
@@ -22,6 +22,7 @@ let
           {
             swift-corelibs-libdispatch = null;
             swift-foundation = null;
+            enableRepl = false;
           }
           # Swift Driver is required when building the compiler’s Swift Syntax in the final toolchain.
           # Otherwise, symbols are stripped from it that are needed to build Swift Testing.
@@ -100,6 +101,7 @@ makeScopeWithSplicing' {
         swift-corelibs-libdispatch = null;
         swift-driver = null;
         swift-foundation = null;
+        enableRepl = false;
       };
 
       swift_sources = swift_sources_6_2;
