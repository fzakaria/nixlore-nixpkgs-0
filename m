From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] dotnetCorePackages.sigtool: fix splicing
Date: Wed, 28 Oct 2026 16:14:04 +0000
Message-ID: <580113.patch.ef106c145d8e@nixpkgs.nixlore.dev>
In-Reply-To: <580113@nixpkgs.nixlore.dev>
References: <580113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580113/commits/ef106c145d8e5f91a40c4e33dbcdc2f623e964ce
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 45c1d8746c2533fda75f6a739988e4338c6bb971)
---
 pkgs/development/compilers/dotnet/default.nix    | 2 ++
 pkgs/development/compilers/dotnet/source/vmr.nix | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
index 6657e0d96e73..fa79bb2de3dd 100644
--- a/pkgs/development/compilers/dotnet/default.nix
+++ b/pkgs/development/compilers/dotnet/default.nix
@@ -77,6 +77,8 @@ makeScopeWithSplicing' {
         mkNugetSource = callPackage ../../../build-support/dotnet/make-nuget-source { };
         mkNugetDeps = callPackage ../../../build-support/dotnet/make-nuget-deps { };
         addNuGetDeps = callPackage ../../../build-support/dotnet/add-nuget-deps { };
+
+        sigtool = callPackage ./sigtool.nix { };
       };
 
     in
diff --git a/pkgs/development/compilers/dotnet/source/vmr.nix b/pkgs/development/compilers/dotnet/source/vmr.nix
index 083076e8c03b..ecaf066c67fa 100644
--- a/pkgs/development/compilers/dotnet/source/vmr.nix
+++ b/pkgs/development/compilers/dotnet/source/vmr.nix
@@ -29,6 +29,7 @@
   unzip,
   yq,
   installShellFiles,
+  sigtool,
 
   baseName ? "dotnet",
   bootstrapSdk,
@@ -58,7 +59,6 @@ let
   targetRid = dotnetCorePackages.systemToDotnetRid targetPlatform.system;
   targetArch = lib.elemAt (lib.splitString "-" targetRid) 1;
 
-  sigtool = callPackage ../sigtool.nix { };
 
   _icu = if isDarwin then darwin.ICU else icu;
 
