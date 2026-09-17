From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xevd: fix build on aarch64
Date: Thu, 17 Sep 2026 21:25:01 +0000
Message-ID: <564347.patch.807248391f3d@nixpkgs.nixlore.dev>
In-Reply-To: <564347@nixpkgs.nixlore.dev>
References: <564347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564347/commits/807248391f3dbf38b247dec9408d7ae2868c7cb4
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xe/xevd/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/xe/xevd/package.nix b/pkgs/by-name/xe/xevd/package.nix
index feb0b45430ce..dfb5934bf191 100644
--- a/pkgs/by-name/xe/xevd/package.nix
+++ b/pkgs/by-name/xe/xevd/package.nix
@@ -26,11 +26,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags =
     let
-      inherit (lib) cmakeBool cmakeFeature optional;
-      inherit (stdenv.hostPlatform) isAarch64 isDarwin;
+      inherit (lib) cmakeFeature optional;
+      inherit (stdenv.hostPlatform) isDarwin;
     in
-    optional isAarch64 (cmakeBool "ARM" true)
-    ++ optional isDarwin (cmakeFeature "CMAKE_SYSTEM_NAME" "Darwin");
+    optional isDarwin (cmakeFeature "CMAKE_SYSTEM_NAME" "Darwin");
 
   postInstall = ''
     ln $dev/include/xevd/* $dev/include/
@@ -53,6 +52,5 @@ stdenv.mkDerivation (finalAttrs: {
     pkgConfigModules = [ "xevd" ];
     maintainers = with lib.maintainers; [ jopejoe1 ];
     platforms = lib.platforms.all;
-    broken = stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64;
   };
 })
