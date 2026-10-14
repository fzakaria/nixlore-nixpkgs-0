From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/82] swiftPackages: exclude the REPL from toolchain builds
Date: Wed, 14 Oct 2026 12:57:12 +0000
Message-ID: <574002.patch.748e8604d9e8@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/748e8604d9e810faae011bb0f29ebb07b5c9ba1f
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While including the REPL is harmless, it’s not needed in toolchain
builds. Disabling also allows us to avoid building LLDB for the
bootstrap toolchain’s LLVM, which will allow simplifying its patches.
---
 .../compilers/swift/by-name/sw/swift-asn1/package.nix     | 8 +++++++-
 .../compilers/swift/by-name/sw/swift-build/package.nix    | 6 +++++-
 .../swift/by-name/sw/swift-certificates/package.nix       | 8 +++++++-
 .../compilers/swift/by-name/sw/swift-crypto/package.nix   | 6 +++++-
 .../compilers/swift/by-name/sw/swift-syntax/package.nix   | 6 +++++-
 .../compilers/swift/by-name/sw/swift-system/package.nix   | 8 +++++++-
 .../compilers/swift/by-name/sw/swift-testing/package.nix  | 5 ++++-
 .../swift/by-name/sw/swift-tools-protocols/package.nix    | 6 +++++-
 .../compilers/swift/by-name/sw/swiftpm/package.nix        | 6 +++++-
 9 files changed, 50 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-asn1/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-asn1/package.nix
index 3ea0c9da51d9..fc36b2615b6f 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-asn1/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-asn1/package.nix
@@ -8,6 +8,12 @@
   swift,
 }:
 
+let
+  swift' = swift.override {
+    enableRepl = false;
+  };
+in
+
 # Swift-ASN1 is a dependency of SwiftPM. It must be built with CMake to avoid dependency cycles.
 stdenv.mkDerivation (finalAttrs: {
   pname = "swift-asn1";
@@ -42,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     ninja
-    swift
+    swift'
   ];
 
   postInstall = ''
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix
index fc8f658dbf12..3f29008aa839 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix
@@ -29,6 +29,10 @@
 
 let
   swiftPlatform = stdenv.hostPlatform.swift.platform;
+
+  swift' = swift.override {
+    enableRepl = false;
+  };
 in
 
 # Swift Build is a dependency of SwiftPM. It must be built with CMake to avoid dependency cycles.
@@ -100,7 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     ninja
-    swift
+    swift'
   ];
 
   buildInputs = [
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-certificates/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-certificates/package.nix
index ebddcd2528ef..ba22beed5140 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-certificates/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-certificates/package.nix
@@ -10,6 +10,12 @@
   swift-crypto,
 }:
 
+let
+  swift' = swift.override {
+    enableRepl = false;
+  };
+in
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "swift-certificates";
   version = "1.21.0";
@@ -44,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     ninja
-    swift
+    swift'
   ];
 
   buildInputs = [
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-crypto/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-crypto/package.nix
index 24d87ecbb4ee..977ddd8df55d 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-crypto/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-crypto/package.nix
@@ -11,6 +11,10 @@
 
 let
   swiftPlatform = stdenv.hostPlatform.swift.platform;
+
+  swift' = swift.override {
+    enableRepl = false;
+  };
 in
 
 stdenv.mkDerivation (finalAttrs: {
@@ -55,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     ninja
-    swift
+    swift'
   ];
 
   buildInputs = [ (lib.getInclude swift-asn1) ];
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-syntax/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-syntax/package.nix
index 46bb7cbd06eb..977284fcd748 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-syntax/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-syntax/package.nix
@@ -30,6 +30,10 @@ let
     "SwiftSyntaxMacros"
   ]
   ++ lib.optionals (lib.versionAtLeast swift_release "6.3") [ "SwiftRefactor" ];
+
+  swift' = swift.override {
+    enableRepl = false;
+  };
 in
 
 stdenv.mkDerivation (finalAttrs: {
@@ -59,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = lib.optionals (!useToolchainLibraries) [
     cmake
     ninja
-    swift
+    swift'
   ];
 
   dontConfigure = useToolchainLibraries;
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-system/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-system/package.nix
index 86b008c41746..b050bd716a9a 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-system/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-system/package.nix
@@ -8,6 +8,12 @@
   swift,
 }:
 
+let
+  swift' = swift.override {
+    enableRepl = false;
+  };
+in
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "swift-system";
   version = "1.8.1";
@@ -36,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     ninja
-    swift
+    swift'
   ];
 
   postInstall = ''
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-testing/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-testing/package.nix
index 8b52585f905c..a78c960c8ce2 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-testing/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-testing/package.nix
@@ -16,7 +16,10 @@ let
 
   # Can’t use `swift-minimal`. Swift Testing fails to build using the classic Swift frontend.
   # It requires the new Swift compiler driver.
-  swift' = swift.override { swift-testing = null; };
+  swift' = swift.override {
+    swift-testing = null;
+    enableRepl = false;
+  };
 in
 
 stdenv.mkDerivation (finalAttrs: {
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-tools-protocols/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-tools-protocols/package.nix
index 29848cc8ba47..9d0d2b5efb2e 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-tools-protocols/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-tools-protocols/package.nix
@@ -12,6 +12,10 @@
 
 let
   swiftPlatform = stdenv.hostPlatform.swift.platform;
+
+  swift' = swift.override {
+    enableRepl = false;
+  };
 in
 
 # The version of swift-tools-protocols comes from Swift’s `update_checkout` script. It is unfortunately not tagged
@@ -49,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     ninja
-    swift
+    swift'
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ llvm_libtool ];
 
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpm/package.nix b/pkgs/development/compilers/swift/by-name/sw/swiftpm/package.nix
index 12c91307b5b5..6d6cc2be089d 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swiftpm/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftpm/package.nix
@@ -45,6 +45,10 @@ let
     swift-tools-protocols
     swift-tools-support-core
   ];
+
+  swift' = swift.override {
+    enableRepl = false;
+  };
 in
 
 stdenv.mkDerivation (finalAttrs: {
@@ -122,7 +126,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     ninja
-    swift
+    swift'
   ];
 
   propagatedBuildInputs = [ swiftpmHook ];
