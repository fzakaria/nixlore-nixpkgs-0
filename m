From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/19] swiftPackages.swift-syntax: make the CMake modules configurable
Date: Tue, 22 Sep 2026 02:26:19 +0000
Message-ID: <565702.patch.1e5da112f882@nixpkgs.nixlore.dev>
In-Reply-To: <565702@nixpkgs.nixlore.dev>
References: <565702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565702/commits/1e5da112f882f15497518db1854241cedbdeaef9
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Newer versions of Swift Syntax have additional modules. We would
hardcode them, but we need Swift Syntax in the bootstrap toolchain.
---
 .../files/SwiftSyntaxConfig.cmake             | 15 +------------
 .../swift/by-name/sw/swift-syntax/package.nix | 21 +++++++++++++++++++
 2 files changed, 22 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-syntax/files/SwiftSyntaxConfig.cmake b/pkgs/development/compilers/swift/by-name/sw/swift-syntax/files/SwiftSyntaxConfig.cmake
index e388c685d3fe..a4f5c843f0fd 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-syntax/files/SwiftSyntaxConfig.cmake
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-syntax/files/SwiftSyntaxConfig.cmake
@@ -1,18 +1,5 @@
 set(SyntaxModules
-    SwiftBasicFormat
-    SwiftCompilerPlugin
-    SwiftCompilerPluginMessageHandling
-    SwiftDiagnostics
-    SwiftIDEUtils
-    SwiftIfConfig
-    SwiftLexicalLookup
-    SwiftOperators
-    SwiftParser
-    SwiftParserDiagnostics
-    SwiftSyntax
-    SwiftSyntaxBuilder
-    SwiftSyntaxMacroExpansion
-    SwiftSyntaxMacros
+    @syntaxModules@
 )
 
 foreach(SyntaxModule ${SyntaxModules})
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-syntax/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-syntax/package.nix
index 374874b08c7e..ab0fed88a91f 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-syntax/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-syntax/package.nix
@@ -12,6 +12,25 @@
   useToolchainLibraries ? true,
 }:
 
+let
+  syntaxModules = [
+    "SwiftBasicFormat"
+    "SwiftCompilerPlugin"
+    "SwiftCompilerPluginMessageHandling"
+    "SwiftDiagnostics"
+    "SwiftIDEUtils"
+    "SwiftIfConfig"
+    "SwiftLexicalLookup"
+    "SwiftOperators"
+    "SwiftParser"
+    "SwiftParserDiagnostics"
+    "SwiftSyntax"
+    "SwiftSyntaxBuilder"
+    "SwiftSyntaxMacroExpansion"
+    "SwiftSyntaxMacros"
+  ];
+in
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "swift-syntax";
   version = swift_release;
@@ -65,6 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
         # from the compiler.
         mkdir -p "''${!outputDev}/lib/cmake/SwiftSyntax"
         substitute ${./files/SwiftSyntaxConfig.cmake} "''${!outputDev}/lib/cmake/SwiftSyntax/SwiftSyntaxConfig.cmake" \
+          --replace-fail '@syntaxModules@' ${lib.escapeShellArg syntaxModules} \
           --replace-fail '@buildType@' ${if stdenv.hostPlatform.isStatic then "STATIC" else "SHARED"} \
           --replace-fail '@dev@' ${lib.escapeShellArg swift.swiftc.out} \
           --replace-fail '@lib@' ${lib.escapeShellArg swift.swiftc.out}
@@ -76,6 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
         # Install CMake config file for Swift Syntax.
         mkdir -p "''${!outputDev}/lib/cmake/SwiftSyntax"
         substitute ${./files/SwiftSyntaxConfig.cmake} "''${!outputDev}/lib/cmake/SwiftSyntax/SwiftSyntaxConfig.cmake" \
+          --replace-fail '@syntaxModules@' ${lib.escapeShellArg syntaxModules} \
           --replace-fail '@buildType@' ${if stdenv.hostPlatform.isStatic then "STATIC" else "SHARED"} \
           --replace-fail '@dev@' "''${!outputDev}" \
           --replace-fail '@lib@/lib/swift/host' "''${!outputLib}/lib"
