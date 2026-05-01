From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/top-level: remove unused let bindings
Date: Fri, 01 May 2026 21:43:37 +0000
Message-ID: <515627.patch.61d753a276ec@nixpkgs.nixlore.dev>
In-Reply-To: <515627@nixpkgs.nixlore.dev>
References: <515627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515627/commits/61d753a276ecdc3e5d8c1208c72b5e21207147a2
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generated using deadnix; split from #514611.
---
 pkgs/top-level/haxe-packages.nix |  8 --------
 pkgs/top-level/linux-kernels.nix | 14 --------------
 pkgs/top-level/perl-packages.nix |  2 +-
 pkgs/top-level/release-cross.nix |  1 -
 pkgs/top-level/release-lib.nix   |  3 ---
 pkgs/top-level/release.nix       |  1 -
 pkgs/top-level/variants.nix      | 10 ----------
 7 files changed, 1 insertion(+), 38 deletions(-)

diff --git a/pkgs/top-level/haxe-packages.nix b/pkgs/top-level/haxe-packages.nix
index 609a13602b17..6c86c2f90525 100644
--- a/pkgs/top-level/haxe-packages.nix
+++ b/pkgs/top-level/haxe-packages.nix
@@ -12,14 +12,6 @@
 let
   withCommas = lib.replaceStrings [ "." ] [ "," ];
 
-  # simulate "haxelib dev $libname ."
-  simulateHaxelibDev = libname: ''
-    devrepo=$(mktemp -d)
-    mkdir -p "$devrepo/${withCommas libname}"
-    echo $(pwd) > "$devrepo/${withCommas libname}/.dev"
-    export HAXELIB_PATH="$HAXELIB_PATH:$devrepo"
-  '';
-
   installLibHaxe =
     {
       libname,
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index a2752b27a94a..fb5e3498c376 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -27,20 +27,6 @@ let
     vanillaPackages
     rpiPackages
     ;
-
-  markBroken =
-    drv:
-    drv.overrideAttrs (
-      {
-        meta ? { },
-        ...
-      }:
-      {
-        meta = meta // {
-          broken = true;
-        };
-      }
-    );
 in
 {
   kernelPatches = callPackage ../os-specific/linux/kernel/patches.nix { };
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 7a721c264822..ffa9b81a9663 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -28,7 +28,7 @@ self:
 # cpan2nix assumes that perl-packages.nix will be used only with perl 5.30.3 or above
 assert lib.versionAtLeast perl.version "5.30.3";
 let
-  inherit (lib) maintainers teams;
+  inherit (lib) maintainers;
 
 in
 with self;
diff --git a/pkgs/top-level/release-cross.nix b/pkgs/top-level/release-cross.nix
index 5aa0829e2cf1..e264d1cf8590 100644
--- a/pkgs/top-level/release-cross.nix
+++ b/pkgs/top-level/release-cross.nix
@@ -47,7 +47,6 @@ let
     linux
     mapTestOnCross
     pkgsForCross
-    unix
     ;
 
   inherit (release-lib.lib)
diff --git a/pkgs/top-level/release-lib.nix b/pkgs/top-level/release-lib.nix
index e1ee81dc258c..6bbcc48ee651 100644
--- a/pkgs/top-level/release-lib.nix
+++ b/pkgs/top-level/release-lib.nix
@@ -20,7 +20,6 @@ let
   inherit (lib)
     addMetaAttrs
     any
-    derivations
     filter
     flip
     genAttrs
@@ -28,8 +27,6 @@ let
     hydraJob
     id
     isDerivation
-    lists
-    maintainers
     mapAttrs
     mapAttrs'
     mapAttrsRecursive
diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index 4c02d11a9169..c8b59f37e0ae 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -86,7 +86,6 @@ let
     id
     isDerivation
     optionals
-    recursiveUpdate
     ;
 
   inherit (release-lib.lib.attrsets) unionOfDisjoint;
diff --git a/pkgs/top-level/variants.nix b/pkgs/top-level/variants.nix
index 2ade962e5d85..28b7ae323956 100644
--- a/pkgs/top-level/variants.nix
+++ b/pkgs/top-level/variants.nix
@@ -11,16 +11,6 @@
   nixpkgsFun,
   overlays,
 }:
-let
-  makeLLVMParsedPlatform =
-    parsed:
-    (
-      parsed
-      // {
-        abi = lib.systems.parse.abis.llvm;
-      }
-    );
-in
 self: super: {
   pkgsLLVM = nixpkgsFun {
     overlays = [
