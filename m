From: "David McFarland" <corngood@corngood.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dotnet-{sdk,runtime,aspnetcore}: 8 -> 10
Date: Fri, 11 Dec 2026 05:36:06 +0000
Message-ID: <600635.patch.e7e470a370b3@nixpkgs.nixlore.dev>
In-Reply-To: <600635@nixpkgs.nixlore.dev>
References: <600635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600635/commits/e7e470a370b3888c70d3c9305e56792161ede61e
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b8b5a6b9d676c3817343a657fc700d496a956d84)
---
 doc/release-notes/rl-2611.section.md                   |  2 ++
 pkgs/by-name/ci/ciderpress2/package.nix                |  3 +++
 pkgs/by-name/cr/crosspatch/package.nix                 |  2 ++
 pkgs/by-name/li/liborbispkg-pkgtool/package.nix        |  3 +++
 pkgs/by-name/ob/obj2tiles/package.nix                  |  2 ++
 pkgs/by-name/ol/olympus-unwrapped/package.nix          |  1 +
 .../compilers/dotnet/binary/build-dotnet.nix           |  2 +-
 pkgs/development/compilers/dotnet/default.nix          | 10 +++++-----
 pkgs/top-level/all-packages.nix                        |  6 +++---
 9 files changed, 22 insertions(+), 9 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 172459283779..7705fc84ae12 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -488,6 +488,8 @@
 
   See [dotnet docs](#dependencies-on-sdk-packages) for details.
 
+- `dotnet-{sdk,runtime,aspnetcore}` have been updated from version 8 to 10, to match the current LTS release.
+
 ## Other Notable Changes {#sec-nixpkgs-release-26.11-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/pkgs/by-name/ci/ciderpress2/package.nix b/pkgs/by-name/ci/ciderpress2/package.nix
index fe4d0662c82f..91ec8c8ec7e8 100644
--- a/pkgs/by-name/ci/ciderpress2/package.nix
+++ b/pkgs/by-name/ci/ciderpress2/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildDotnetModule,
   fetchFromGitHub,
+  dotnet-sdk_8,
 }:
 
 buildDotnetModule rec {
@@ -15,6 +16,8 @@ buildDotnetModule rec {
     hash = "sha256-nzCuKCntqYVhjSHljPkY5ziAjYH/qGUqukRPrHzhOzo=";
   };
 
+  dotnet-sdk = dotnet-sdk_8;
+
   projectFile = [ "cp2/cp2.csproj" ];
 
   executables = [ "cp2" ];
diff --git a/pkgs/by-name/cr/crosspatch/package.nix b/pkgs/by-name/cr/crosspatch/package.nix
index 744608aede3b..1e30f6f030b1 100644
--- a/pkgs/by-name/cr/crosspatch/package.nix
+++ b/pkgs/by-name/cr/crosspatch/package.nix
@@ -1,5 +1,6 @@
 {
   buildDotnetModule,
+  dotnet-sdk_8,
   copyDesktopItems,
   fetchFromGitHub,
   lib,
@@ -32,6 +33,7 @@ let
     inherit version src;
     pname = "crosspatch-parser";
     sourceRoot = "${src.name}/tools/CrossPatchParser";
+    dotnet-sdk = dotnet-sdk_8;
     nugetDeps = ./dependencies.json;
     meta.mainProgram = "CrossPatchParser";
   };
diff --git a/pkgs/by-name/li/liborbispkg-pkgtool/package.nix b/pkgs/by-name/li/liborbispkg-pkgtool/package.nix
index daf7db94e7d4..d67996d5ae42 100644
--- a/pkgs/by-name/li/liborbispkg-pkgtool/package.nix
+++ b/pkgs/by-name/li/liborbispkg-pkgtool/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildDotnetModule,
   fetchFromGitHub,
+  dotnet-sdk_8,
 }:
 buildDotnetModule {
   pname = "liborbispkg-pkgtool";
@@ -14,6 +15,8 @@ buildDotnetModule {
     hash = "sha256-bCnaWooLHmUK5Say4fQINUuzTAmXr8qULmkD8bVVUjU=";
   };
 
+  dotnet-sdk = dotnet-sdk_8;
+
   projectFile = "PkgTool.Core/PkgTool.Core.csproj";
 
   postFixup = ''
diff --git a/pkgs/by-name/ob/obj2tiles/package.nix b/pkgs/by-name/ob/obj2tiles/package.nix
index 7ee5817026c2..81a0b2abeead 100644
--- a/pkgs/by-name/ob/obj2tiles/package.nix
+++ b/pkgs/by-name/ob/obj2tiles/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   versionCheckHook,
   nix-update-script,
+  dotnet-sdk_8,
 }:
 
 buildDotnetModule (finalAttrs: {
@@ -15,6 +16,7 @@ buildDotnetModule (finalAttrs: {
     tag = "v${finalAttrs.version}";
     hash = "sha256-GLMLBmkVhuh8iYAxjD2XXnOvkw8dMuKTH49vvvSNHBI=";
   };
+  dotnet-sdk = dotnet-sdk_8;
   projectFile = "Obj2Tiles/Obj2Tiles.csproj";
   nugetDeps = ./deps.json;
   nativeInstallCheckInputs = [ versionCheckHook ];
diff --git a/pkgs/by-name/ol/olympus-unwrapped/package.nix b/pkgs/by-name/ol/olympus-unwrapped/package.nix
index c8f84ab275fd..ad1e24109d1b 100644
--- a/pkgs/by-name/ol/olympus-unwrapped/package.nix
+++ b/pkgs/by-name/ol/olympus-unwrapped/package.nix
@@ -45,6 +45,7 @@ buildDotnetModule {
   ];
 
   nugetDeps = ./deps.json;
+  dotnet-sdk = dotnetCorePackages.sdk_8_0;
   projectFile = "sharp/Olympus.Sharp.csproj";
   executables = [ ];
   installPath = "${placeholder "out"}/lib/olympus/sharp";
diff --git a/pkgs/development/compilers/dotnet/binary/build-dotnet.nix b/pkgs/development/compilers/dotnet/binary/build-dotnet.nix
index 73f9af2a0643..690fc59dc8e5 100644
--- a/pkgs/development/compilers/dotnet/binary/build-dotnet.nix
+++ b/pkgs/development/compilers/dotnet/binary/build-dotnet.nix
@@ -246,7 +246,7 @@ mkWrapper type (
             "7"
           ])
           [
-            "Dotnet SDK ${version} is EOL, please use 8.0 (LTS) or 9.0 (Current)"
+            "Dotnet SDK ${version} is EOL, please use 10.0 (LTS) or 11.0 (Current)"
           ];
     };
   })
diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
index 06a4a5c1125f..fda1f9b4f654 100644
--- a/pkgs/development/compilers/dotnet/default.nix
+++ b/pkgs/development/compilers/dotnet/default.nix
@@ -110,11 +110,11 @@ makeScopeWithSplicing' {
       in
       lib.optionalAttrs config.allowAliases {
         # EOL
-        sdk_2_1 = throw "Dotnet SDK 2.1 is EOL, please use 8.0 (LTS) or 9.0 (Current)";
-        sdk_2_2 = throw "Dotnet SDK 2.2 is EOL, please use 8.0 (LTS) or 9.0 (Current)";
-        sdk_3_0 = throw "Dotnet SDK 3.0 is EOL, please use 8.0 (LTS) or 9.0 (Current)";
-        sdk_3_1 = throw "Dotnet SDK 3.1 is EOL, please use 8.0 (LTS) or 9.0 (Current)";
-        sdk_5_0 = throw "Dotnet SDK 5.0 is EOL, please use 8.0 (LTS) or 9.0 (Current)";
+        sdk_2_1 = throw "Dotnet SDK 2.1 is EOL, please use 10.0 (LTS) or 11.0 (Current)";
+        sdk_2_2 = throw "Dotnet SDK 2.2 is EOL, please use 10.0 (LTS) or 11.0 (Current)";
+        sdk_3_0 = throw "Dotnet SDK 3.0 is EOL, please use 10.0 (LTS) or 11.0 (Current)";
+        sdk_3_1 = throw "Dotnet SDK 3.1 is EOL, please use 10.0 (LTS) or 11.0 (Current)";
+        sdk_5_0 = throw "Dotnet SDK 5.0 is EOL, please use 10.0 (LTS) or 11.0 (Current)";
       }
       // lib.mergeAttrsList [
         dotnet_6
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b3be4677a249..a6b5d00e38e3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -412,9 +412,9 @@ with pkgs;
   dotnet-aspnetcore_10 = dotnetCorePackages.aspnetcore_10_0;
   dotnet-aspnetcore_11 = dotnetCorePackages.aspnetcore_11_0;
 
-  dotnet-sdk = dotnetCorePackages.sdk_8_0;
-  dotnet-runtime = dotnetCorePackages.runtime_8_0;
-  dotnet-aspnetcore = dotnetCorePackages.aspnetcore_8_0;
+  dotnet-sdk = dotnetCorePackages.sdk_10_0;
+  dotnet-runtime = dotnetCorePackages.runtime_10_0;
+  dotnet-aspnetcore = dotnetCorePackages.aspnetcore_10_0;
 
   inherit (dotnetCorePackages)
     buildDotnetModule
