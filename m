From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] WIP: bootstrap riscv64
Date: Fri, 02 Oct 2026 16:37:56 +0000
Message-ID: <569501.patch.d91023f5726a@nixpkgs.nixlore.dev>
In-Reply-To: <569501@nixpkgs.nixlore.dev>
References: <569501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569501/commits/d91023f5726a0bc6120588297522ce86780621d6
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/dotnet/source/default.nix       | 15 +++++++-
 .../compilers/dotnet/source/stage1.nix        | 35 ++++++++++++-------
 .../compilers/dotnet/source/vmr.nix           |  1 +
 3 files changed, 37 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/source/default.nix b/pkgs/development/compilers/dotnet/source/default.nix
index 2f721ba39ca9..84fdc151de6a 100644
--- a/pkgs/development/compilers/dotnet/source/default.nix
+++ b/pkgs/development/compilers/dotnet/source/default.nix
@@ -13,6 +13,7 @@
   bootstrapSdk ? null,
   depsFile ? dir + "/deps.json",
   pkgsBuildBuild,
+  pkgsReverseCross,
   buildDotnetSdk,
   withBinary ? true,
   combinePackages,
@@ -76,7 +77,19 @@ let
           depsFile
           ;
         bootstrapSdk =
-          (pkgsBuildBuild.dotnetCorePackages.buildDotnetSdk bootstrapSdkFile).sdk.overrideAttrs
+          (
+            (
+              if
+                # TODO: clean this mess up
+                lib.meta.availableOn stdenvNoCC.buildPlatform
+                  (pkgsBuildBuild.dotnetCorePackages.buildDotnetSdk bootstrapSdkFile).sdk
+              then
+                pkgsBuildBuild
+              else
+                pkgsReverseCross.gnu64.pkgsBuildBuild
+            ).dotnetCorePackages.buildDotnetSdk
+              bootstrapSdkFile
+          ).sdk.overrideAttrs
             (old: {
               passthru = old.passthru or { } // {
                 inherit artifacts;
diff --git a/pkgs/development/compilers/dotnet/source/stage1.nix b/pkgs/development/compilers/dotnet/source/stage1.nix
index 8124cb003853..be41b66800c3 100644
--- a/pkgs/development/compilers/dotnet/source/stage1.nix
+++ b/pkgs/development/compilers/dotnet/source/stage1.nix
@@ -8,24 +8,33 @@
   depsFile,
   bootstrapSdk,
   pkgsBuildBuild,
+  pkgsReverseCross,
 }@args:
 
 let
   mkVMR = callPackage ./vmr.nix;
 
-  stage0 = pkgsBuildBuild.dotnetCorePackages.callPackage ./stage0.nix (
-    {
-      inherit (args)
-        releaseManifestFile
-        tarballHash
-        depsFile
-        bootstrapSdk
-        ;
-    }
-    // {
-      baseName = "dotnet-stage0";
-    }
-  );
+  stage0 =
+    (
+      if lib.meta.availableOn stdenv.buildPlatform bootstrapSdk then
+        pkgsBuildBuild
+      else
+        pkgsReverseCross.gnu64
+    ).dotnetCorePackages.callPackage
+      ./stage0.nix
+      (
+        {
+          inherit (args)
+            releaseManifestFile
+            tarballHash
+            depsFile
+            bootstrapSdk
+            ;
+        }
+        // {
+          baseName = "dotnet-stage0";
+        }
+      );
 
 in
 (mkVMR {
diff --git a/pkgs/development/compilers/dotnet/source/vmr.nix b/pkgs/development/compilers/dotnet/source/vmr.nix
index 541f7a406881..b02514707c7c 100644
--- a/pkgs/development/compilers/dotnet/source/vmr.nix
+++ b/pkgs/development/compilers/dotnet/source/vmr.nix
@@ -597,6 +597,7 @@ stdenv.mkDerivation {
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
+      "riscv64-linux"
       "aarch64-darwin"
     ];
   };
