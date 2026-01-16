From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] various: drop darwin workarounds for infrec
Date: Fri, 16 Jan 2026 04:33:17 +0000
Message-ID: <480591.patch.d3e61ea9b3c3@nixpkgs.nixlore.dev>
In-Reply-To: <480591@nixpkgs.nixlore.dev>
References: <480591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480591/commits/d3e61ea9b3c376157661d623154d3448bcd977e4
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't cause infinite recursion by dropping these workarounds, so I
conclude they're not necessary anymore.
---
 pkgs/development/libraries/libxml2/common.nix | 8 +-------
 pkgs/top-level/all-packages.nix               | 9 ++-------
 2 files changed, 3 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/libraries/libxml2/common.nix b/pkgs/development/libraries/libxml2/common.nix
index 61c40a95ffe3..04d4e6c2dc6e 100644
--- a/pkgs/development/libraries/libxml2/common.nix
+++ b/pkgs/development/libraries/libxml2/common.nix
@@ -1,6 +1,5 @@
 {
   stdenv,
-  darwin,
   lib,
   pkg-config,
   autoreconfHook,
@@ -27,12 +26,7 @@
   freezeUpdateScript ? false,
 }:
 
-let
-  # libxml2 is a dependency of xcbuild. Avoid an infinite recursion by using a bootstrap stdenv
-  # that does not propagate xcrun.
-  stdenv' = if stdenv.hostPlatform.isDarwin then darwin.bootstrapStdenv else stdenv;
-in
-stdenv'.mkDerivation (finalAttrs: {
+stdenv.mkDerivation (finalAttrs: {
   inherit
     version
     src
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 61307dd6bcd4..18742fd45a85 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7133,7 +7133,7 @@ with pkgs;
       null
     else
       callPackage ../development/libraries/ncurses {
-        # ncurses is included in the SDK. Avoid an infinite recursion by using a bootstrap stdenv.
+        # ncurses is included in the SDK. Avoid an infinite recursion with `pkgsStatic` by using a bootstrap stdenv.
         stdenv = if stdenv.hostPlatform.isDarwin then darwin.bootstrapStdenv else stdenv;
       };
 
@@ -7749,12 +7749,7 @@ with pkgs;
 
   xgboostWithCuda = xgboost.override { cudaSupport = true; };
 
-  zlib = callPackage ../development/libraries/zlib {
-    stdenv =
-      # zlib is a dependency of xcbuild. Avoid an infinite recursion by using a bootstrap stdenv
-      # that does not propagate xcrun.
-      if stdenv.hostPlatform.isDarwin then darwin.bootstrapStdenv else stdenv;
-  };
+  zlib = callPackage ../development/libraries/zlib { };
 
   inherit
     (rec {
