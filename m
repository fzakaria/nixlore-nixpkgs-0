From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/82] swiftPackages.swift-corelibs-foundation: migrate to `createToolchainStubsHook`
Date: Wed, 14 Oct 2026 12:57:37 +0000
Message-ID: <574002.patch.92c331d7071d@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/92c331d7071de6016741d5b8d723b8205aa747dd
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../swift/by-name/sw/swift-corelibs-foundation/package.nix      | 2 ++
 pkgs/development/compilers/swift/by-name/sw/swift/package.nix   | 1 -
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-foundation/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-foundation/package.nix
index 3e544bb2cbcd..b95d9de2145b 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-foundation/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-foundation/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   cmake,
+  createToolchainStubsHook,
   curl,
   fetchFromGitHub,
   libxml2,
@@ -43,6 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
+    createToolchainStubsHook
     ninja
     swift-minimal
   ];
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift/package.nix
index 283dfc34d5fb..e471ca886379 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift/package.nix
@@ -68,7 +68,6 @@ let
         swift-corelibs-libdispatch-no-overlay.dev
       ]
       ++ lib.optionals (swift-foundation != null) [
-        swift-corelibs-foundation.out
         swift-corelibs-foundation.dev
         swift-foundation-icu.out
         swift-foundation.dev
