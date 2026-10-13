From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/54] swiftPackages.swift-foundation: migrate to `createToolchainStubsHook`
Date: Tue, 13 Oct 2026 03:50:23 +0000
Message-ID: <573476.patch.4027cac8aa5b@nixpkgs.nixlore.dev>
In-Reply-To: <573476@nixpkgs.nixlore.dev>
References: <573476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573476/commits/4027cac8aa5b7700f6752b039a164295987ce540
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
