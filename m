From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/19] swiftPackages.swiftc: build backtracing support in the stage 1 compiler
Date: Tue, 22 Sep 2026 02:26:20 +0000
Message-ID: <565702.patch.ecef0a41dd8f@nixpkgs.nixlore.dev>
In-Reply-To: <565702@nixpkgs.nixlore.dev>
References: <565702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565702/commits/ecef0a41dd8f1e758dbe32c6ae16006ae55bf6b2
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will be needed to build the Swift 6.3 stage 1 compiler with the
Swift 6.2.4 stage 2 bootstrap compiler.
---
 .../compilers/swift/by-name/sw/swiftc/package.nix      | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix b/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
index 3e237e12ae2d..74c61c0300b0 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
@@ -267,6 +267,15 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "SWIFT_ENABLE_EXPERIMENTAL_STRING_PROCESSING" true)
     # Synchronization is required to build Foundation.
     (lib.cmakeBool "SWIFT_ENABLE_SYNCHRONIZATION" true)
+    # The stage 1 compiler needs to support backtracing to link against a stdlib with backtracing support.
+    #
+    # When building the stdlib, Swift first builds itself using the stdlib from the bootstrap compiler, then it builds
+    # the stdlib using that compiler. This is necessary because Swift does not support building the stdlib with a
+    # different compiler version than the stdlib version.
+    #
+    # This isn’t necessary when building the stage 1 compiler for Swift 6.2.4 because it uses the stage 0 C++ bootstrap
+    # compiler, but newer versions of Swift use a fully-featured Swift 6.2.4 to build their stage 1 compilers.
+    (lib.cmakeBool "SWIFT_ENABLE_BACKTRACING" true)
   ]
   ++ lib.optionals (bootstrapStage >= 2) (
     [
@@ -275,7 +284,6 @@ stdenv.mkDerivation (finalAttrs: {
       # LTO is slow with ld64. Only use it for targets that benefit from LTO.
       (lib.cmakeBool "SWIFT_TOOLS_LD64_LTO_CODEGEN_ONLY_FOR_SUPPORTING_TARGETS" stdenv.hostPlatform.isDarwin)
       # Enable the remaining features.
-      (lib.cmakeBool "SWIFT_ENABLE_BACKTRACING" true)
       (lib.cmakeBool "SWIFT_ENABLE_EXPERIMENTAL_CXX_INTEROP" true)
       (lib.cmakeBool "SWIFT_ENABLE_EXPERIMENTAL_DIFFERENTIABLE_PROGRAMMING" true)
       (lib.cmakeBool "SWIFT_ENABLE_EXPERIMENTAL_DISTRIBUTED" true)
