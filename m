From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/82] swiftPackages.swift-testing: migrate to `createToolchainStubsHook`
Date: Wed, 14 Oct 2026 12:57:54 +0000
Message-ID: <574002.patch.8b0603c67eaa@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/8b0603c67eaa8154567ece0c55ba698f0d443076
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/swift/by-name/sw/swift-testing/package.nix        | 2 ++
 pkgs/development/compilers/swift/by-name/sw/swift/package.nix   | 1 -
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-testing/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-testing/package.nix
index a78c960c8ce2..96d7f75b637f 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-testing/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-testing/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   cmake,
+  createToolchainStubsHook,
   fetchFromGitHub,
   ninja,
   stdenv,
@@ -56,6 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
+    createToolchainStubsHook
     ninja
     swift'
   ];
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift/package.nix
index 3c23cdd70224..63c71cd97a61 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift/package.nix
@@ -46,7 +46,6 @@ let
     ++ lib.optionals includeTesting [
       swift-corelibs-xctest.dev
       swift-testing.dev
-      swift-testing.out
     ]
     ++ lib.optionals (stdlib != null) [
       stdlib.dev
