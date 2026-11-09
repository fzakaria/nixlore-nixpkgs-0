From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] knossosnet: build with .NET 10
Date: Mon, 09 Nov 2026 21:34:20 +0000
Message-ID: <585709.patch.01637c7d7fb8@nixpkgs.nixlore.dev>
In-Reply-To: <585709@nixpkgs.nixlore.dev>
References: <585709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585709/commits/01637c7d7fb89b18812d6943c9000723af7eed0f
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kn/knossosnet/deps.json          | 15 ++++---
 .../kn/knossosnet/dotnet-8-upgrade.patch      | 39 -------------------
 pkgs/by-name/kn/knossosnet/package.nix        | 10 ++++-
 3 files changed, 18 insertions(+), 46 deletions(-)
 delete mode 100644 pkgs/by-name/kn/knossosnet/dotnet-8-upgrade.patch

diff --git a/pkgs/by-name/kn/knossosnet/deps.json b/pkgs/by-name/kn/knossosnet/deps.json
index ac4171dfae01..cad4f6f09c5a 100644
--- a/pkgs/by-name/kn/knossosnet/deps.json
+++ b/pkgs/by-name/kn/knossosnet/deps.json
@@ -149,6 +149,11 @@
     "version": "8.0.1",
     "hash": "sha256-O9g0jWS+jfGoT3yqKwZYJGL+jGSIeSbwmvomKDC3hTU="
   },
+  {
+    "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
+    "version": "8.0.0",
+    "hash": "sha256-75KzEGWjbRELczJpCiJub+ltNUMMbz5A/1KQU+5dgP8="
+  },
   {
     "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
     "version": "8.0.2",
@@ -179,6 +184,11 @@
     "version": "8.0.2",
     "hash": "sha256-cHpe8X2BgYa5DzulZfq24rg8O2K5Lmq2OiLhoyAVgJc="
   },
+  {
+    "pname": "Microsoft.Extensions.Options",
+    "version": "8.0.0",
+    "hash": "sha256-n2m4JSegQKUTlOsKLZUUHHKMq926eJ0w9N9G+I3FoFw="
+  },
   {
     "pname": "Microsoft.Extensions.Options",
     "version": "8.0.2",
@@ -229,11 +239,6 @@
     "version": "2.88.9",
     "hash": "sha256-kP5XM5GgwHGfNJfe4T2yO5NIZtiF71Ddp0pd1vG5V/4="
   },
-  {
-    "pname": "System.IO.Pipelines",
-    "version": "8.0.0",
-    "hash": "sha256-LdpB1s4vQzsOODaxiKstLks57X9DTD5D6cPx8DE1wwE="
-  },
   {
     "pname": "Tmds.DBus.Protocol",
     "version": "0.21.3",
diff --git a/pkgs/by-name/kn/knossosnet/dotnet-8-upgrade.patch b/pkgs/by-name/kn/knossosnet/dotnet-8-upgrade.patch
deleted file mode 100644
index 5ed204921613..000000000000
--- a/pkgs/by-name/kn/knossosnet/dotnet-8-upgrade.patch
+++ /dev/null
@@ -1,39 +0,0 @@
-diff --git a/IonKiwi.lz4/IonKiwi.lz4.csproj b/IonKiwi.lz4/IonKiwi.lz4.csproj
-index 312984f..804be5c 100644
---- a/IonKiwi.lz4/IonKiwi.lz4.csproj
-+++ b/IonKiwi.lz4/IonKiwi.lz4.csproj
-@@ -1,7 +1,7 @@
- ﻿<Project Sdk="Microsoft.NET.Sdk">
- 
- 	<PropertyGroup>
--		<TargetFrameworks>net60</TargetFrameworks>
-+		<TargetFramework>net8.0</TargetFramework>
- 		<AllowUnsafeBlocks>true</AllowUnsafeBlocks>
- 		<PackageId>IonKiwi.lz4.managed</PackageId>
- 		<Version>1.0.7</Version>
-diff --git a/Knossos.NET/Knossos.NET.csproj b/Knossos.NET/Knossos.NET.csproj
-index 501faaa..4b563f1 100644
---- a/Knossos.NET/Knossos.NET.csproj
-+++ b/Knossos.NET/Knossos.NET.csproj
-@@ -1,7 +1,7 @@
- ﻿<Project Sdk="Microsoft.NET.Sdk">
-   <PropertyGroup>
-     <OutputType>WinExe</OutputType>
--    <TargetFramework>net6.0</TargetFramework>
-+    <TargetFramework>net8.0</TargetFramework>
-     <Nullable>enable</Nullable>
-     <!--Avalonia doesen't support TrimMode=link currently,but we are working on that https://github.com/AvaloniaUI/Avalonia/issues/6892 -->
-     <TrimMode>copyused</TrimMode>
-diff --git a/VP.NET/VP.NET.csproj b/VP.NET/VP.NET.csproj
-index 11fa155..2eef420 100644
---- a/VP.NET/VP.NET.csproj
-+++ b/VP.NET/VP.NET.csproj
-@@ -1,7 +1,7 @@
- <Project Sdk="Microsoft.NET.Sdk">
- 
-   <PropertyGroup>
--    <TargetFramework>net6.0</TargetFramework>
-+    <TargetFramework>net8.0</TargetFramework>
-     <ImplicitUsings>enable</ImplicitUsings>
-     <Nullable>enable</Nullable>
-   </PropertyGroup>
diff --git a/pkgs/by-name/kn/knossosnet/package.nix b/pkgs/by-name/kn/knossosnet/package.nix
index cbc5521cce4b..105abcdffde4 100644
--- a/pkgs/by-name/kn/knossosnet/package.nix
+++ b/pkgs/by-name/kn/knossosnet/package.nix
@@ -23,7 +23,13 @@ buildDotnetModule (finalAttrs: {
     hash = "sha256-J/UjIh0Xmj3HpETPO7GN/cNqJdDg0owcGmd92n1ygZ4=";
   };
 
-  patches = [ ./dotnet-8-upgrade.patch ];
+  # Build in .NET 10 LTS. Remove when addressed upstream.
+  postPatch = ''
+    substituteInPlace Knossos.NET/Knossos.NET.csproj VP.NET/VP.NET.csproj \
+      --replace-fail '<TargetFramework>net6.0</' '<TargetFramework>net10.0</'
+    substituteInPlace IonKiwi.lz4/IonKiwi.lz4.csproj \
+      --replace-fail '<TargetFrameworks>net60</TargetFrameworks>' '<TargetFramework>net10.0</TargetFramework>'
+  '';
 
   nativeBuildInputs = [ copyDesktopItems ];
 
@@ -46,7 +52,7 @@ buildDotnetModule (finalAttrs: {
     })
   ];
 
-  dotnet-sdk = dotnetCorePackages.sdk_8_0;
+  dotnet-sdk = dotnetCorePackages.sdk_10_0;
   # IO errors in build due to solution building race
   enableParallelBuilding = false;
   executables = [ "Knossos.NET" ];
