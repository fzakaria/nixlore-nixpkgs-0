From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/82] swiftPackages.swift-foundation: migrate to `createToolchainStubsHook`
Date: Wed, 14 Oct 2026 12:57:48 +0000
Message-ID: <574002.patch.3769d83baac4@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/3769d83baac4d08c6add5dce22d81fec9769b9d0
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/swift/by-name/sw/swift-foundation/package.nix   | 4 ++++
 pkgs/development/compilers/swift/by-name/sw/swift/package.nix | 1 -
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-foundation/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-foundation/package.nix
index a4ae45aaf401..3b2bc93a6368 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-foundation/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-foundation/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   cmake,
+  createToolchainStubsHook,
   fetchFromGitHub,
   ninja,
   patchesForVersion,
@@ -54,6 +55,9 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     ninja
     swift-minimal
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isElf [
+    createToolchainStubsHook # Darwin only builds FoundationMacros, so it doesn’t need stubs.
   ];
 
   buildInputs = [
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift/package.nix
index 8b15b663e3c4..3c23cdd70224 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift/package.nix
@@ -68,7 +68,6 @@ let
         swift-corelibs-foundation.dev
         swift-foundation-icu.out
         swift-foundation.dev
-        swift-foundation.out
       ]
     );
   };
