From: "Noah Snelson" <noah.snelson@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] am2rlauncer: upgrade to webkitgtk_4_1
Date: Fri, 24 Jul 2026 03:39:58 +0000
Message-ID: <545110.patch.05ca2c64e63d@nixpkgs.nixlore.dev>
In-Reply-To: <545110@nixpkgs.nixlore.dev>
References: <545110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545110/commits/05ca2c64e63d9ed0c55adf5ceb0b5362f9f1968f
X-GitHub-Login: peeley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit also removes the patch to upgrade the dotnet version to 8,
as the dotnet version has now been upgraded upstream.
---
 pkgs/by-name/am/am2rlauncher/deps.json        | 88 ++++++++++++++-----
 .../am/am2rlauncher/dotnet-8-upgrade.patch    | 52 -----------
 pkgs/by-name/am/am2rlauncher/package.nix      | 13 ++-
 3 files changed, 69 insertions(+), 84 deletions(-)
 delete mode 100644 pkgs/by-name/am/am2rlauncher/dotnet-8-upgrade.patch

diff --git a/pkgs/by-name/am/am2rlauncher/deps.json b/pkgs/by-name/am/am2rlauncher/deps.json
index af9c725d3fc7..4745af70d122 100644
--- a/pkgs/by-name/am/am2rlauncher/deps.json
+++ b/pkgs/by-name/am/am2rlauncher/deps.json
@@ -1,53 +1,53 @@
 [
   {
     "pname": "AtkSharp",
-    "version": "3.24.24.34",
-    "hash": "sha256-GrOzO4YDMKJNHAnqLF+c44iGYlvazGTOuRLUnuLbwco="
+    "version": "3.24.24.95",
+    "hash": "sha256-NgdWbXToBHhEVbvPrFcwXeit5iaqbBmNPQiC0jPKlnQ="
   },
   {
     "pname": "CairoSharp",
-    "version": "3.24.24.34",
-    "hash": "sha256-/80xbYSPU8+6twoXRjES8PtV7dKB6fQoe6EqBmawzV8="
+    "version": "3.24.24.95",
+    "hash": "sha256-ycdgmQyQ1uSshI/9uMaqn5OBxRF8RADf4Tn/TptE2BU="
   },
   {
     "pname": "Eto.Forms",
-    "version": "2.7.1",
-    "hash": "sha256-OdGDlkKST1qlO4p/jIrX6qVfyywK7wqiY97+Yqtt68M="
+    "version": "2.11.0",
+    "hash": "sha256-VxNpNQEiO73A6IKvOk5AAr10PXNP7HZiunXGz3ze43A="
   },
   {
     "pname": "Eto.Platform.Gtk",
-    "version": "2.7.1",
-    "hash": "sha256-2msf/Dxo+rxVmJBl57ofWd9cON4YDH8eLl4icXRBPyY="
+    "version": "2.11.0",
+    "hash": "sha256-9ST2LKb2h2mbsszeul1Cwl8H0ijlGQJ+C9OtZ8JwFIM="
   },
   {
     "pname": "GdkSharp",
-    "version": "3.24.24.34",
-    "hash": "sha256-pQOp2jft19vVN+gSjD0tHfNGucss7ruy1xyys6IHHWQ="
+    "version": "3.24.24.95",
+    "hash": "sha256-NYjADgZG9TUQDIZiSSXDAxj5PyX/B7oKRo9f8Oyb4vI="
   },
   {
     "pname": "GioSharp",
-    "version": "3.24.24.34",
-    "hash": "sha256-/fZBfaKXlrdBuNh1/h0s1++5Ek4OnznXvzJx0uTbHQo="
+    "version": "3.24.24.95",
+    "hash": "sha256-5THx4af5PghPnQxXdnsC+wtVcoslh+0636WkB1FaPYg="
   },
   {
     "pname": "GLibSharp",
-    "version": "3.24.24.34",
-    "hash": "sha256-eAYUYNHF37nIJnk7aRffzBj8b/rluqXERYy358YAd08="
+    "version": "3.24.24.95",
+    "hash": "sha256-1pDRkKoUI9fLJBcTA2DBlpVccJl2GyAdL+VKjsFbttA="
   },
   {
     "pname": "GtkSharp",
-    "version": "3.24.24.34",
-    "hash": "sha256-i0XZfzUt9GNaZD1uXNd8x+pb1mPJqYrxQd15XOuHSAA="
+    "version": "3.24.24.95",
+    "hash": "sha256-sBvk5Ecf2i6c2fYVjMBVoXz0I6IlucOWeE2czZH9QHg="
   },
   {
     "pname": "LibGit2Sharp",
-    "version": "0.27.0",
-    "hash": "sha256-/4Vr5pXvq1J+5kb4jvd7JkFQ5aiUF1InOViSe53KDFk="
+    "version": "0.31.0",
+    "hash": "sha256-AvvsA3dsDbcGNjpxWXO5F1iw8bhrctaWQ0MD2oJSyJA="
   },
   {
     "pname": "LibGit2Sharp.NativeBinaries",
-    "version": "2.0.319",
-    "hash": "sha256-jvbiwXrsqzzqnMiUQa3oqGshXeDT1miIKFug4NG1pnY="
+    "version": "2.0.323",
+    "hash": "sha256-0qFqyNC0u05UF+DJ/LNvng5Sur1ryci+wIEGhVU/7rE="
   },
   {
     "pname": "log4net",
@@ -56,8 +56,8 @@
   },
   {
     "pname": "Microsoft.NETCore.Platforms",
-    "version": "2.0.0",
-    "hash": "sha256-IEvBk6wUXSdyCnkj6tHahOJv290tVVT8tyemYcR0Yro="
+    "version": "1.1.0",
+    "hash": "sha256-FeM40ktcObQJk4nMYShB61H/E8B7tIKfl9ObJ0IOcCM="
   },
   {
     "pname": "Microsoft.NETCore.Platforms",
@@ -74,10 +74,25 @@
     "version": "6.0.0",
     "hash": "sha256-N9EVZbl5w1VnMywGXyaVWzT9lh84iaJ3aD48hIBk1zA="
   },
+  {
+    "pname": "NETStandard.Library",
+    "version": "2.0.3",
+    "hash": "sha256-Prh2RPebz/s8AzHb2sPHg3Jl8s31inv9k+Qxd293ybo="
+  },
   {
     "pname": "PangoSharp",
-    "version": "3.24.24.34",
-    "hash": "sha256-/KdH3SA/11bkwPe/AXRph4v4a2cjbUjDvo4+OhkJEOQ="
+    "version": "3.24.24.95",
+    "hash": "sha256-YhltIz1jisJqR2ZxvbYy0ybi4oGw6qR2SkjF/2aWiBQ="
+  },
+  {
+    "pname": "System.Buffers",
+    "version": "4.4.0",
+    "hash": "sha256-KTxAhYawFG2V5VX1jw3pzx3IrQXRgn1TsvgjPgxAbqA="
+  },
+  {
+    "pname": "System.Buffers",
+    "version": "4.5.1",
+    "hash": "sha256-wws90sfi9M7kuCPWkv1CEYMJtCqx9QB/kj0ymlsNaxI="
   },
   {
     "pname": "System.ComponentModel.Annotations",
@@ -99,6 +114,31 @@
     "version": "6.0.0",
     "hash": "sha256-/9EaAbEeOjELRSMZaImS1O8FmUe8j4WuFUw1VOrPyAo="
   },
+  {
+    "pname": "System.Memory",
+    "version": "4.5.0",
+    "hash": "sha256-YOz1pCR4RpP1ywYoJsgXnVlzsWtC2uYKQJTg0NnFXtE="
+  },
+  {
+    "pname": "System.Memory",
+    "version": "4.5.4",
+    "hash": "sha256-3sCEfzO4gj5CYGctl9ZXQRRhwAraMQfse7yzKoRe65E="
+  },
+  {
+    "pname": "System.Numerics.Vectors",
+    "version": "4.4.0",
+    "hash": "sha256-auXQK2flL/JpnB/rEcAcUm4vYMCYMEMiWOCAlIaqu2U="
+  },
+  {
+    "pname": "System.Runtime.CompilerServices.Unsafe",
+    "version": "4.5.0",
+    "hash": "sha256-g9jIdQtXSAhY+ezQtYNgHEUoQR3HzznHs3JMzD9bip4="
+  },
+  {
+    "pname": "System.Runtime.CompilerServices.Unsafe",
+    "version": "4.5.3",
+    "hash": "sha256-lnZMUqRO4RYRUeSO8HSJ9yBHqFHLVbmenwHWkIU20ak="
+  },
   {
     "pname": "System.Security.AccessControl",
     "version": "4.5.0",
diff --git a/pkgs/by-name/am/am2rlauncher/dotnet-8-upgrade.patch b/pkgs/by-name/am/am2rlauncher/dotnet-8-upgrade.patch
deleted file mode 100644
index aa57704e697a..000000000000
--- a/pkgs/by-name/am/am2rlauncher/dotnet-8-upgrade.patch
+++ /dev/null
@@ -1,52 +0,0 @@
-diff --git a/AM2RLauncher/AM2RLauncher.Gtk/AM2RLauncher.Gtk.csproj b/AM2RLauncher/AM2RLauncher.Gtk/AM2RLauncher.Gtk.csproj
-index e5e6191..ab9f228 100644
---- a/AM2RLauncher/AM2RLauncher.Gtk/AM2RLauncher.Gtk.csproj
-+++ b/AM2RLauncher/AM2RLauncher.Gtk/AM2RLauncher.Gtk.csproj
-@@ -2,7 +2,7 @@
- 	
-   <PropertyGroup>
-     <OutputType>WinExe</OutputType>
--    <TargetFramework>net6.0</TargetFramework>
-+    <TargetFramework>net8.0</TargetFramework>
-     <ApplicationIcon>icon64.ico</ApplicationIcon>
-     <RollForward>LatestMajor</RollForward>
-     <LangVersion>latest</LangVersion>
-diff --git a/AM2RLauncher/AM2RLauncher.Mac/AM2RLauncher.Mac.csproj b/AM2RLauncher/AM2RLauncher.Mac/AM2RLauncher.Mac.csproj
-index 2af5688..a91bb25 100644
---- a/AM2RLauncher/AM2RLauncher.Mac/AM2RLauncher.Mac.csproj
-+++ b/AM2RLauncher/AM2RLauncher.Mac/AM2RLauncher.Mac.csproj
-@@ -2,7 +2,7 @@
- 	
-   <PropertyGroup>
-     <OutputType>Exe</OutputType>
--    <TargetFramework>net6.0-macos</TargetFramework>
-+    <TargetFramework>net8.0-macos</TargetFramework>
-     <RuntimeIdentifiers>osx-x64;osx-arm64</RuntimeIdentifiers>
-     <SupportedOSPlatformVersion>10.14</SupportedOSPlatformVersion>
-     <RollForward>LatestMajor</RollForward>
-diff --git a/AM2RLauncher/AM2RLauncher/AM2RLauncher.csproj b/AM2RLauncher/AM2RLauncher/AM2RLauncher.csproj
-index be49446..34a842f 100644
---- a/AM2RLauncher/AM2RLauncher/AM2RLauncher.csproj
-+++ b/AM2RLauncher/AM2RLauncher/AM2RLauncher.csproj
-@@ -1,7 +1,7 @@
- ﻿<Project Sdk="Microsoft.NET.Sdk">
- 	
-   <PropertyGroup>
--    <TargetFramework>netstandard2.0</TargetFramework>
-+    <TargetFramework>net8.0</TargetFramework>
- 	<LangVersion>latest</LangVersion>
-     <ApplicationIcon>Resources\LauncherIcon.ico</ApplicationIcon>
-     <Authors>Lojemiru, Miepee</Authors>
-diff --git a/AM2RLauncher/AM2RLauncherLib/AM2RLauncherLib.csproj b/AM2RLauncher/AM2RLauncherLib/AM2RLauncherLib.csproj
-index 673ab7a..da3a019 100644
---- a/AM2RLauncher/AM2RLauncherLib/AM2RLauncherLib.csproj
-+++ b/AM2RLauncher/AM2RLauncherLib/AM2RLauncherLib.csproj
-@@ -1,7 +1,7 @@
- <Project Sdk="Microsoft.NET.Sdk">
- 
-   <PropertyGroup>
--    <TargetFramework>netstandard2.0</TargetFramework>
-+    <TargetFramework>net8.0</TargetFramework>
-     <LangVersion>default</LangVersion>
-     <Configurations>Debug;Release</Configurations>
-     <Platforms>AnyCPU</Platforms>
diff --git a/pkgs/by-name/am/am2rlauncher/package.nix b/pkgs/by-name/am/am2rlauncher/package.nix
index 313f2ea1fb07..8c18518046d8 100644
--- a/pkgs/by-name/am/am2rlauncher/package.nix
+++ b/pkgs/by-name/am/am2rlauncher/package.nix
@@ -5,7 +5,7 @@
   glibc,
   gtk3,
   libappindicator,
-  # webkitgtk_4_0,
+  webkitgtk_4_1,
   e2fsprogs,
   libnotify,
   libgit2,
@@ -48,13 +48,13 @@ let
 in
 buildDotnetModule {
   pname = "am2rlauncher";
-  version = "2.3.0-unstable-2023-11-08";
+  version = "2.3.0-unstable-2026-07-22";
 
   src = fetchFromGitHub {
     owner = "AM2R-Community-Developers";
     repo = "AM2RLauncher";
-    rev = "5d8b7d9b3de68e6215c10b9fd223b7f1d5e40dea";
-    hash = "sha256-/nHqo8jh3sOUngbpqdfiQjUWO/8Uzpc5jtW7Ep4q6Wg=";
+    rev = "f9bd0a3e0b661648b0ce1b0531dc174d9ebcf7d9";
+    hash = "sha256-bXUBw8XN3iR3UL1vvTsBqnnnJGxMIxFCg1tVVyAxRPw=";
   };
 
   dotnet-sdk = dotnetCorePackages.sdk_8_0;
@@ -67,7 +67,7 @@ buildDotnetModule {
     glibc
     gtk3
     libappindicator
-    # webkitgtk_4_0
+    webkitgtk_4_1
     e2fsprogs
     libnotify
     libgit2
@@ -84,7 +84,6 @@ buildDotnetModule {
 
   patches = [
     ./am2r-run-binary.patch
-    ./dotnet-8-upgrade.patch
   ];
 
   dotnetFlags = [
@@ -116,8 +115,6 @@ buildDotnetModule {
   '';
 
   meta = {
-    # webkitgtk_4_0 was removed
-    broken = true;
     homepage = "https://github.com/AM2R-Community-Developers/AM2RLauncher";
     description = "Front-end for dealing with AM2R updates and mods";
     longDescription = ''
