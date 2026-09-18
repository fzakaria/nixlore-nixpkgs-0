From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dotnetCorePackages.sigtool: fix splicing
Date: Fri, 18 Sep 2026 14:19:09 +0000
Message-ID: <564606.patch.45c1d8746c25@nixpkgs.nixlore.dev>
In-Reply-To: <564606@nixpkgs.nixlore.dev>
References: <564606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564606/commits/45c1d8746c2533fda75f6a739988e4338c6bb971
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/default.nix    | 2 ++
 pkgs/development/compilers/dotnet/source/vmr.nix | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
index a0b9455e0af5..ddce73e4becc 100644
--- a/pkgs/development/compilers/dotnet/default.nix
+++ b/pkgs/development/compilers/dotnet/default.nix
@@ -76,6 +76,8 @@ makeScopeWithSplicing' {
         mkNugetSource = callPackage ../../../build-support/dotnet/make-nuget-source { };
         mkNugetDeps = callPackage ../../../build-support/dotnet/make-nuget-deps { };
         addNuGetDeps = callPackage ../../../build-support/dotnet/add-nuget-deps { };
+
+        sigtool = callPackage ./sigtool.nix { };
       };
 
     in
diff --git a/pkgs/development/compilers/dotnet/source/vmr.nix b/pkgs/development/compilers/dotnet/source/vmr.nix
index 593047ef9b73..2051ff0aafc4 100644
--- a/pkgs/development/compilers/dotnet/source/vmr.nix
+++ b/pkgs/development/compilers/dotnet/source/vmr.nix
@@ -29,6 +29,7 @@
   unzip,
   yq,
   installShellFiles,
+  sigtool,
 
   baseName ? "dotnet",
   bootstrapSdk,
@@ -56,7 +57,6 @@ let
   targetRid = dotnetCorePackages.systemToDotnetRid targetPlatform.system;
   targetArch = lib.elemAt (lib.splitString "-" targetRid) 1;
 
-  sigtool = callPackage ../sigtool.nix { };
 
   _icu = if isDarwin then darwin.ICU else icu;
 
