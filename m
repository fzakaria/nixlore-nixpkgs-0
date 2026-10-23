From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openvfs: run tests
Date: Fri, 23 Oct 2026 12:45:51 +0000
Message-ID: <577837.patch.27fc4c63b18e@nixpkgs.nixlore.dev>
In-Reply-To: <577837@nixpkgs.nixlore.dev>
References: <577837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577837/commits/27fc4c63b18ec4a868b8ad88f8bb071ca242f389
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openvfs/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openvfs/package.nix b/pkgs/by-name/op/openvfs/package.nix
index db4dabceb0eb..b6eb4fec56fa 100644
--- a/pkgs/by-name/op/openvfs/package.nix
+++ b/pkgs/by-name/op/openvfs/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   cmake,
+  ctestCheckHook,
   fetchFromGitHub,
   fuse3,
   kdePackages,
@@ -10,7 +11,7 @@
   qt6,
 }:
 #
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "openvfs";
   version = "0-unstable-2026-10-21";
 
@@ -34,6 +35,13 @@ stdenv.mkDerivation {
     cmake
   ];
 
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doCheck)
+  ];
+
+  doCheck = true;
+  nativeCheckInputs = [ ctestCheckHook ];
+
   buildInputs = [
     fuse3
     kdePackages.extra-cmake-modules
@@ -60,4 +68,4 @@ stdenv.mkDerivation {
     maintainers = with lib.maintainers; [ SuperSandro2000 ];
     platforms = lib.platforms.linux;
   };
-}
+})
