From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] swiftPackages_ng.swift: init stage 1 at 6.2.4
Date: Sun, 30 Aug 2026 03:42:35 +0000
Message-ID: <557896.patch.40e846c2b0a8@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/40e846c2b0a8381cd90c0420c67230b5e3ca2efc
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The stage 1 compiler supports macros, which are needed by the 26.x SDK
and to build Swift Foundation on Linux.
---
 .../swift_ng/by-name/sw/swiftc/package.nix    | 63 ++++++++++++++++++-
 ...y-on-_StringProcessing-during-stage-.patch | 59 +++++++++++++++++
 .../compilers/swift_ng/sources-6.2.json       |  3 +
 pkgs/top-level/swift-packages.nix             | 17 ++++-
 4 files changed, 138 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swiftc/patches/0010-Remove-dependency-on-_StringProcessing-during-stage-.patch

diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/package.nix b/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/package.nix
index f5e04b7f479f..88cc7853afd5 100644
--- a/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/package.nix
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/package.nix
@@ -17,9 +17,11 @@
   perl,
   python3,
   replaceVars,
+  srcOnly,
   stdenv,
   swift-cmark,
   swift-corelibs-libdispatch,
+  swift-syntax,
   xcbuild,
   xz,
   zlib,
@@ -72,11 +74,35 @@ let
 
   dylibExt = stdenv.hostPlatform.extensions.sharedLibrary;
 
-  swiftComponents' = swiftComponents;
+  isNotSwiftSyntax = if bootstrapStage == 0 then c: !lib.hasInfix "swift-syntax" c else _: true;
+
+  swiftComponents' = lib.filter isNotSwiftSyntax swiftComponents;
+
+  srcs = {
+    swift-experimental-string-processing = fetchFromGitHub {
+      owner = "swiftlang";
+      repo = "swift-experimental-string-processing";
+      tag = "swift-${swift_release}-RELEASE";
+      inherit (swift_sources.swift-experimental-string-processing) hash;
+    };
+
+    swift-syntax = srcOnly {
+      inherit (swift-syntax)
+        name
+        version
+        src
+        patches
+        stdenv
+        ;
+    };
+  };
 in
 
 stdenv.mkDerivation (finalAttrs: {
-  pname = "swiftc" + lib.optionalString (bootstrapStage == 0) "-cxx_bootstrap";
+  pname =
+    "swiftc"
+    + lib.optionalString (bootstrapStage == 0) "-cxx_bootstrap"
+    + lib.optionalString (bootstrapStage == 1) "-bootstrap";
   version = swift_release;
 
   outputs = [
@@ -93,6 +119,11 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (swift_sources.swift) hash;
   };
 
+  postUnpack = lib.optionalString (bootstrapStage >= 1) ''
+    ln -s ${lib.escapeShellArg srcs.swift-experimental-string-processing} "$NIX_BUILD_TOP/swift-experimental-string-processing"
+    ln -s ${lib.escapeShellArg srcs.swift-syntax} "$NIX_BUILD_TOP/swift-syntax"
+  '';
+
   patches = [
     # ClangImporter needs help finding the location of libc and libc++ (and using it).
     ./patches/0001-Read-C-and-C-stdlib-flags-from-the-wrapped-compiler.patch
@@ -124,12 +155,19 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/swiftlang/swift/commit/cfbe70db5d1e65bed2388f97ee52f65719c812b3.patch?full_index=1";
       hash = "sha256-XxdP3Qs2YfT20d5E216cOQy+fUgYQpwMDWSyl77NQHw=";
     })
+  ]
+  ++ lib.optionals (bootstrapStage == 0) [
     # Revert optimizer changes that cause the C++-based bootstrap compiler to be unable to compile functions with
     # infinite loops that return from the loop. This doesn’t affect the later stages, so it’s applied conditionally.
     # https://github.com/swiftlang/swift/pull/79186
     ./patches/0008-revert-optimizer-changes.patch
     # Work around a compiler crash by partially reverting https://github.com/swiftlang/swift/pull/80920.
     ./patches/0009-siloptimizer-bootstrap-workaround.patch
+  ]
+  ++ lib.optionals (bootstrapStage == 1) [
+    # Stage 1 doesn’t have a compiler that supports _StringProcessing.
+    # This isn’t a problem on Darwin, but it fails on Linux.
+    ./patches/0010-Remove-dependency-on-_StringProcessing-during-stage-.patch
   ];
 
   postPatch = ''
@@ -192,6 +230,21 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "SWIFT_HOST_TRIPLE" stdenv.hostPlatform.swift.triple)
     # Tests should only be built when building a regular compiler. The bootstrap compiler is not functional enough.
     (lib.cmakeBool "SWIFT_INCLUDE_TESTS" false)
+    # Swift Concurrency is needed to build the stage 1 compiler on Linux.
+    (lib.cmakeBool "SWIFT_ENABLE_EXPERIMENTAL_CONCURRENCY" true)
+  ]
+  ++ lib.optionals (bootstrapStage == 1) [
+    # Work around crashes in ownership verifier in the bootstrap compiler.
+    # See https://github.com/swiftlang/swift/issues/84552#issuecomment-3409245634
+    "-DCMAKE_Swift_FLAGS=-Xfrontend -disable-sil-ownership-verifier"
+  ]
+  ++ lib.optionals (bootstrapStage >= 1) [
+    # These features are needed for the final build due to using unguarded macros in the SDK required to build it.
+    (lib.cmakeBool "SWIFT_BUILD_SWIFT_SYNTAX" true)
+    (lib.cmakeBool "SWIFT_ENABLE_EXPERIMENTAL_OBSERVATION" true)
+    (lib.cmakeBool "SWIFT_ENABLE_EXPERIMENTAL_STRING_PROCESSING" true)
+    # Synchronization is required to build Foundation.
+    (lib.cmakeBool "SWIFT_ENABLE_SYNCHRONIZATION" true)
   ];
 
   env = {
@@ -210,6 +263,10 @@ stdenv.mkDerivation (finalAttrs: {
       if [ $NIX_APPLE_SDK_VERSION -lt 260000 ]; then
         NIX_LDFLAGS+=" -undefined dynamic_lookup"
       fi
+    ''
+    + lib.optionalString (bootstrapStage >= 1) ''
+      appendToVar cmakeFlags "-DSWIFT_PATH_TO_STRING_PROCESSING_SOURCE:PATH=$NIX_BUILD_TOP/swift-experimental-string-processing"
+      appendToVar cmakeFlags "-DSWIFT_PATH_TO_SWIFT_SYNTAX_SOURCE:PATH=$NIX_BUILD_TOP/swift-syntax"
     '';
 
   postConfigure =
@@ -271,6 +328,8 @@ stdenv.mkDerivation (finalAttrs: {
       done < <(find "$out" -type f -print0)
     '';
 
+  passthru.supportsMacros = bootstrapStage >= 1;
+
   __structuredAttrs = true;
 
   meta = {
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/patches/0010-Remove-dependency-on-_StringProcessing-during-stage-.patch b/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/patches/0010-Remove-dependency-on-_StringProcessing-during-stage-.patch
new file mode 100644
index 000000000000..d1a1b7b4dd76
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/patches/0010-Remove-dependency-on-_StringProcessing-during-stage-.patch
@@ -0,0 +1,59 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Sat, 4 Jul 2026 12:34:17 -0400
+Subject: [PATCH 10/10] Remove dependency on _StringProcessing during stage 1
+ bootstrap
+
+---
+ .../SwiftMacros/DebugDescriptionMacro.swift   | 25 ++++++++-----------
+ 1 file changed, 10 insertions(+), 15 deletions(-)
+
+diff --git a/lib/Macros/Sources/SwiftMacros/DebugDescriptionMacro.swift b/lib/Macros/Sources/SwiftMacros/DebugDescriptionMacro.swift
+index 4483bf7a0c9..7dbc301a1d0 100644
+--- a/lib/Macros/Sources/SwiftMacros/DebugDescriptionMacro.swift
++++ b/lib/Macros/Sources/SwiftMacros/DebugDescriptionMacro.swift
+@@ -13,7 +13,6 @@
+ import SwiftSyntax
+ import SwiftSyntaxMacros
+ import SwiftDiagnostics
+-import _StringProcessing
+ 
+ public enum DebugDescriptionMacro {}
+ public enum _DebugDescriptionPropertyMacro {}
+@@ -515,23 +514,19 @@ extension String {
+ 
+ extension String {
+   fileprivate func escapedForLLDB() -> String {
+-    guard #available(macOS 13, *) else {
+-      guard self.firstIndex(of: "$") != nil else {
+-        return self
+-      }
++    guard self.firstIndex(of: "$") != nil else {
++      return self
++    }
+ 
+-      var result = ""
+-      for char in self {
+-        if char == "$" {
+-          result.append("\\$")
+-        } else {
+-          result.append(char)
+-        }
++    var result = ""
++    for char in self {
++      if char == "$" {
++        result.append("\\$")
++      } else {
++        result.append(char)
+       }
+-      return result
+     }
+-
+-    return self.replacing("$", with: "\\$")
++    return result
+   }
+ }
+ 
+-- 
+2.54.0
+
diff --git a/pkgs/development/compilers/swift_ng/sources-6.2.json b/pkgs/development/compilers/swift_ng/sources-6.2.json
index 47419f861fb2..416f3d9168e2 100644
--- a/pkgs/development/compilers/swift_ng/sources-6.2.json
+++ b/pkgs/development/compilers/swift_ng/sources-6.2.json
@@ -8,6 +8,9 @@
   "swift-corelibs-libdispatch": {
     "hash": "sha256-Tu2G9FAP4q1xgM1n9q17T6VrqJ3tv8RezyUex38yNds="
   },
+  "swift-experimental-string-processing": {
+    "hash": "sha256-WtLLqdvYTmLWSS5q42b8yXFrJcC+dUy4uTuCeIflRFs="
+  },
   "swift-syntax": {
     "hash": "sha256-DMMVJQj590RGGBkTgA89u01ZP2B8kbJTmfu+oxzYPds="
   }
diff --git a/pkgs/top-level/swift-packages.nix b/pkgs/top-level/swift-packages.nix
index 172141aac597..97098af645b0 100644
--- a/pkgs/top-level/swift-packages.nix
+++ b/pkgs/top-level/swift-packages.nix
@@ -36,6 +36,19 @@ in
   otherSplices ? generateSplicesForMkScope "swiftPackages_ng",
 }:
 
+let
+  # Swift requires three bootstrap stages:
+  # - Stage 0 builds a minimal Swift compiler using only C++.
+  # - Stage 1 builds a Swift compiler using the stage 0 Swift compiler. Features needed to build macros are enabled.
+  # - Stage 2 builds a full Swift compiler and stdlib using the stage 1 compiler.
+  bootstrapStage0SwiftPackages = mkBootstrapSwiftPackages {
+    inherit lib;
+    swiftPackages = swiftPackages_ng;
+    bootstrapStage = 0;
+    buildSwiftPackages = swiftPackages_ng.overrideScope (_: _: { swift = null; });
+  };
+in
+
 makeScopeWithSplicing' {
   inherit otherSplices;
   extra =
@@ -52,9 +65,9 @@ makeScopeWithSplicing' {
       };
     in
     {
-      bootstrapStage = 0;
+      bootstrapStage = 1;
 
-      buildSwiftPackages = swiftPackages_ng.overrideScope (_: _: { swift = null; });
+      buildSwiftPackages = bootstrapStage0SwiftPackages;
 
       inherit llvm_libtool;
 
