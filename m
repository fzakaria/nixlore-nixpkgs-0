From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/54] swiftPackages.swift-corelibs-libdispatch: migrate to `fixUnhelpfulCmakeRpathsHook`
Date: Tue, 13 Oct 2026 03:50:19 +0000
Message-ID: <573476.patch.6588f2496da9@nixpkgs.nixlore.dev>
In-Reply-To: <573476@nixpkgs.nixlore.dev>
References: <573476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573476/commits/6588f2496da9dff4c5dc0cb9e10c5314e598ff91
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../swift/by-name/sw/swift-corelibs-libdispatch/package.nix     | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-libdispatch/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-libdispatch/package.nix
index 2b68d7455f7f..e98c8ffb4f7f 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-libdispatch/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-libdispatch/package.nix
@@ -3,6 +3,7 @@
   cmake,
   createToolchainStubsHook,
   fetchFromGitHub,
+  fixUnhelpfulCmakeRpathsHook,
   lld,
   ninja,
   patchesForVersion,
@@ -71,6 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
+    fixUnhelpfulCmakeRpathsHook
     ninja
   ]
   ++ lib.optionals useSwift [
