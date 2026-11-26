From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ps2patchelf: build with .NET 10
Date: Thu, 26 Nov 2026 18:43:35 +0000
Message-ID: <593761.patch.5aba6c0b21ba@nixpkgs.nixlore.dev>
In-Reply-To: <593761@nixpkgs.nixlore.dev>
References: <593761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593761/commits/5aba6c0b21babe1b5f301628377d000a1da34721
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/ps2patchelf/package.nix       | 10 ++++---
 .../ps2patchelf/patches/target_net8.0.patch   | 26 -------------------
 2 files changed, 6 insertions(+), 30 deletions(-)
 delete mode 100644 pkgs/by-name/ps/ps2patchelf/patches/target_net8.0.patch

diff --git a/pkgs/by-name/ps/ps2patchelf/package.nix b/pkgs/by-name/ps/ps2patchelf/package.nix
index e59fb9924ae9..c30e60bb4afe 100644
--- a/pkgs/by-name/ps/ps2patchelf/package.nix
+++ b/pkgs/by-name/ps/ps2patchelf/package.nix
@@ -17,14 +17,16 @@ buildDotnetModule rec {
   };
 
   patches = [
-    ./patches/target_net8.0.patch
     ./patches/fix_arg_check.patch
   ];
 
-  dotnet-sdk = dotnetCorePackages.sdk_8_0;
-  dotnet-runtime = dotnetCorePackages.runtime_8_0;
+  postPatch = ''
+    substituteInPlace PS2PatchElf/PS2PatchElf.csproj PS2PatchLib/PS2PatchLib.csproj \
+      --replace-fail '<TargetFramework>net6.0</' '<TargetFramework>net10.0</'
+  '';
 
-  dotnetFlags = [ "-p:TargetFramework=net8.0" ];
+  dotnet-sdk = dotnetCorePackages.sdk_10_0;
+  dotnet-runtime = dotnetCorePackages.runtime_10_0;
 
   nugetDeps = ./deps.json;
 
diff --git a/pkgs/by-name/ps/ps2patchelf/patches/target_net8.0.patch b/pkgs/by-name/ps/ps2patchelf/patches/target_net8.0.patch
deleted file mode 100644
index 420dfe7502c0..000000000000
--- a/pkgs/by-name/ps/ps2patchelf/patches/target_net8.0.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-diff --git a/PS2PatchElf/PS2PatchElf.csproj b/PS2PatchElf/PS2PatchElf.csproj
-index 3bfd30f..bb0c835 100644
---- a/PS2PatchElf/PS2PatchElf.csproj
-+++ b/PS2PatchElf/PS2PatchElf.csproj
-@@ -2,7 +2,7 @@
-
-   <PropertyGroup>
-     <OutputType>Exe</OutputType>
--    <TargetFramework>net6.0</TargetFramework>
-+    <TargetFramework>net8.0</TargetFramework>
-     <Nullable>enable</Nullable>
-   </PropertyGroup>
-
-diff --git a/PS2PatchLib/PS2PatchLib.csproj b/PS2PatchLib/PS2PatchLib.csproj
-index 4de8048..8d2b232 100644
---- a/PS2PatchLib/PS2PatchLib.csproj
-+++ b/PS2PatchLib/PS2PatchLib.csproj
-@@ -1,7 +1,7 @@
- <Project Sdk="Microsoft.NET.Sdk">
-
-   <PropertyGroup>
--    <TargetFramework>net6.0</TargetFramework>
-+    <TargetFramework>net8.0</TargetFramework>
-     <Nullable>enable</Nullable>
-   </PropertyGroup>
-
