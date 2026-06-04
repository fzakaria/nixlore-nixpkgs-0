From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "libkrunfw: fix build failure when cross compiling to aarch64-linux"
Date: Thu, 04 Jun 2026 16:05:55 +0000
Message-ID: <528016.patch.6d2f29b8022d@nixpkgs.nixlore.dev>
In-Reply-To: <528016@nixpkgs.nixlore.dev>
References: <528016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528016/commits/6d2f29b8022d5747ab1e6653ba6cb2e3f2f239f5
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libkrunfw/package.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/by-name/li/libkrunfw/package.nix b/pkgs/by-name/li/libkrunfw/package.nix
index 8060cae59360..aa5c19c4a513 100644
--- a/pkgs/by-name/li/libkrunfw/package.nix
+++ b/pkgs/by-name/li/libkrunfw/package.nix
@@ -10,7 +10,6 @@
   perl,
   elfutils,
   python3,
-  buildPackages,
   variant ? null,
 }:
 
@@ -58,7 +57,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   makeFlags = [
     "PREFIX=${placeholder "out"}"
-    "STRIP=${stdenv.cc.targetPrefix}strip"
   ]
   ++ lib.optionals (variant == "sev") [
     "SEV=1"
@@ -67,14 +65,9 @@ stdenv.mkDerivation (finalAttrs: {
     "TDX=1"
   ];
 
-  depsBuildBuild = [
-    elfutils
-    buildPackages.stdenv.cc
-  ];
-
   # Fixes https://github.com/containers/libkrunfw/issues/55
   env = lib.optionalAttrs stdenv.targetPlatform.isAarch64 {
-    NIX_CFLAGS_COMPILE_FOR_TARGET = "-march=armv8-a+crypto";
+    NIX_CFLAGS_COMPILE = "-march=armv8-a+crypto";
   };
 
   enableParallelBuilding = true;
