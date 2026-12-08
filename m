From: "David McFarland" <corngood@corngood.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotnet-{sdk,runtime,aspnetcore}: 8 -> 10
Date: Tue, 08 Dec 2026 19:37:37 +0000
Message-ID: <599548.patch.b8b5a6b9d676@nixpkgs.nixlore.dev>
In-Reply-To: <599548@nixpkgs.nixlore.dev>
References: <599548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599548/commits/b8b5a6b9d676c3817343a657fc700d496a956d84
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2705.section.md                   |  2 ++
 pkgs/by-name/ci/ciderpress2/package.nix                |  3 +++
 pkgs/by-name/cr/crosspatch/package.nix                 |  2 ++
 pkgs/by-name/li/liborbispkg-pkgtool/package.nix        |  3 +++
 pkgs/by-name/ob/obj2tiles/package.nix                  |  2 ++
 pkgs/by-name/ol/olympus-unwrapped/package.nix          |  1 +
 .../compilers/dotnet/binary/build-dotnet.nix           |  2 +-
 pkgs/development/compilers/dotnet/default.nix          | 10 +++++-----
 pkgs/top-level/all-packages.nix                        |  6 +++---
 9 files changed, 22 insertions(+), 9 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 1398cd082f29..27ae2a6ba692 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -19,6 +19,8 @@
   It drops the configuration wizard, renames the per-second hook `on-<cycle>-running` to `on-<cycle>-tick`, and changes the JSON-RPC wire, so a running server must be restarted after upgrading.
   See the [release notes](https://github.com/pimalaya/comodoro/releases/tag/v3.0.0) and the [migration guide](https://github.com/pimalaya/comodoro/blob/v3.0.0/MIGRATION.md).
 
+- `dotnet-{sdk,runtime,aspnetcore}` have been updated from version 8 to 10, to match the current LTS release.
+
 - `mangohud` now names its Vulkan layers as upstream does, `VK_LAYER_MANGOHUD_overlay_x86_64` and `VK_LAYER_MANGOHUD_overlay_x86`, instead of `VK_LAYER_MANGOHUD_overlay_64_x86_64` and `VK_LAYER_MANGOHUD_overlay_32_x86`.
   Configurations that name these layers in `VK_INSTANCE_LAYERS`, `VK_LOADER_LAYERS_ENABLE`, `VK_LOADER_LAYERS_DISABLE` or a Vulkan loader settings file need the new names.
 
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
index ffe39f3b090f..77c4074662a8 100644
--- a/pkgs/by-name/ol/olympus-unwrapped/package.nix
+++ b/pkgs/by-name/ol/olympus-unwrapped/package.nix
@@ -46,6 +46,7 @@ buildDotnetModule {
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
index 148d76ace28f..5b5be0d4ed20 100644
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
