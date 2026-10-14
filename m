From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/82] swiftPackages.swift-corelibs-xctest: migrate to `createToolchainStubsHook`
Date: Wed, 14 Oct 2026 12:57:45 +0000
Message-ID: <574002.patch.03390688a4b6@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/03390688a4b613d22df1eb53ff37c13470a09d95
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../swift/by-name/sw/swift-corelibs-xctest/package.nix          | 2 ++
 pkgs/development/compilers/swift/by-name/sw/swift/package.nix   | 1 -
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-xctest/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-xctest/package.nix
index 7c5310b501cd..9d1841a4a44f 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-xctest/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-xctest/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   cmake,
+  createToolchainStubsHook,
   fetchFromGitHub,
   ninja,
   stdenv,
@@ -51,6 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
+    createToolchainStubsHook
     ninja
     swift
   ];
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift/package.nix
index 9f5156f440b8..8b15b663e3c4 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift/package.nix
@@ -45,7 +45,6 @@ let
     ]
     ++ lib.optionals includeTesting [
       swift-corelibs-xctest.dev
-      swift-corelibs-xctest.out
       swift-testing.dev
       swift-testing.out
     ]
