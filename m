From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] go_1_{26,27}: drop useless dependency
Date: Mon, 21 Sep 2026 19:47:47 +0000
Message-ID: <565635.patch.2afd83708834@nixpkgs.nixlore.dev>
In-Reply-To: <565635@nixpkgs.nixlore.dev>
References: <565635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565635/commits/2afd837088347aac28f67d02721be01a588f03b3
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/go/1.26.nix | 7 -------
 pkgs/development/compilers/go/1.27.nix | 7 -------
 2 files changed, 14 deletions(-)

diff --git a/pkgs/development/compilers/go/1.26.nix b/pkgs/development/compilers/go/1.26.nix
index c85c19782f74..7fece112cbfb 100644
--- a/pkgs/development/compilers/go/1.26.nix
+++ b/pkgs/development/compilers/go/1.26.nix
@@ -7,7 +7,6 @@
   iana-etc,
   mailcap,
   buildPackages,
-  pkgsBuildTarget,
   targetPackages,
   # for testing
   buildGo126Module,
@@ -17,10 +16,6 @@
 let
   goBootstrap = buildPackages.callPackage ./bootstrap124.nix { };
 
-  # We need a target compiler which is still runnable at build time,
-  # to handle the cross-building case where build != host == target
-  targetCC = pkgsBuildTarget.targetPackages.stdenv.cc;
-
   isCross = !(lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform);
 in
 stdenv.mkDerivation (finalAttrs: {
@@ -38,8 +33,6 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals stdenv.hostPlatform.isLinux [ stdenv.cc.libc.out ]
     ++ lib.optionals (stdenv.hostPlatform.libc == "glibc") [ stdenv.cc.libc.static ];
 
-  depsBuildTarget = lib.optional isCross targetCC;
-
   depsTargetTarget = lib.optional stdenv.targetPlatform.isMinGW targetPackages.threads;
 
   postPatch = ''
diff --git a/pkgs/development/compilers/go/1.27.nix b/pkgs/development/compilers/go/1.27.nix
index 624d532cc9f2..0560cb881775 100644
--- a/pkgs/development/compilers/go/1.27.nix
+++ b/pkgs/development/compilers/go/1.27.nix
@@ -7,7 +7,6 @@
   iana-etc,
   mailcap,
   buildPackages,
-  pkgsBuildTarget,
   targetPackages,
   # for testing
   buildGo127Module,
@@ -17,10 +16,6 @@
 let
   goBootstrap = buildPackages.callPackage ./bootstrap124.nix { };
 
-  # We need a target compiler which is still runnable at build time,
-  # to handle the cross-building case where build != host == target
-  targetCC = pkgsBuildTarget.targetPackages.stdenv.cc;
-
   isCross = !(lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform);
 in
 stdenv.mkDerivation (finalAttrs: {
@@ -38,8 +33,6 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals stdenv.hostPlatform.isLinux [ stdenv.cc.libc.out ]
     ++ lib.optionals (stdenv.hostPlatform.libc == "glibc") [ stdenv.cc.libc.static ];
 
-  depsBuildTarget = lib.optional isCross targetCC;
-
   depsTargetTarget = lib.optional stdenv.targetPlatform.isMinGW targetPackages.threads;
 
   postPatch = ''
