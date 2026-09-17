From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xeve: fix build on aarch64
Date: Thu, 17 Sep 2026 21:25:02 +0000
Message-ID: <564347.patch.5ab05c046484@nixpkgs.nixlore.dev>
In-Reply-To: <564347@nixpkgs.nixlore.dev>
References: <564347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564347/commits/5ab05c0464844cb9e5e57c1f1d6e2642de9dfbcb
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xe/xeve/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/xe/xeve/package.nix b/pkgs/by-name/xe/xeve/package.nix
index 71153bc92fb0..6c178eefbd3d 100644
--- a/pkgs/by-name/xe/xeve/package.nix
+++ b/pkgs/by-name/xe/xeve/package.nix
@@ -25,11 +25,10 @@ stdenv.mkDerivation (finalAttrs: {
 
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
     ln $dev/include/xeve/* $dev/include/
@@ -50,6 +49,5 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "xeve_app";
     maintainers = with lib.maintainers; [ jopejoe1 ];
     platforms = lib.platforms.all;
-    broken = stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64;
   };
 })
