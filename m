From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lumafly: modernize
Date: Sat, 28 Nov 2026 19:11:24 +0000
Message-ID: <594677.patch.49c7c32a5dea@nixpkgs.nixlore.dev>
In-Reply-To: <594677@nixpkgs.nixlore.dev>
References: <594677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594677/commits/49c7c32a5dea693732397d77395844a9ad157a0b
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lumafly/deps.json   | 105 ++++++++++++++++++++++++++++
 pkgs/by-name/lu/lumafly/package.nix |  44 ++++++++----
 2 files changed, 134 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/lu/lumafly/deps.json b/pkgs/by-name/lu/lumafly/deps.json
index 5f88905ae444..7cfc491b2851 100644
--- a/pkgs/by-name/lu/lumafly/deps.json
+++ b/pkgs/by-name/lu/lumafly/deps.json
@@ -1,4 +1,24 @@
 [
+  {
+    "pname": "Avalonia",
+    "version": "12.0.0",
+    "hash": "sha256-pBn3o40TTYAPtjcfvaVK6wMFNSY7AHEE5wU4zDUj4FA="
+  },
+  {
+    "pname": "Avalonia",
+    "version": "12.0.1",
+    "hash": "sha256-DwyZzHV9XB3b3qOWNcXYOdLwVht049Y0jX7s1XmzVp0="
+  },
+  {
+    "pname": "Avalonia",
+    "version": "12.1.0",
+    "hash": "sha256-G824thlSx6grixZdFX0yonwGXQYequFLwFAyhEyuPzk="
+  },
+  {
+    "pname": "Avalonia",
+    "version": "12.1.1",
+    "hash": "sha256-GTv2rouQKTrLcryoodYujka0YKSFJ/Xx8Y9ikHPZ130="
+  },
   {
     "pname": "Avalonia",
     "version": "12.1.2",
@@ -24,6 +44,11 @@
     "version": "12.0.0",
     "hash": "sha256-ID6S9JeWwmzy8Q0pB600kZBe3QK59GN5fcZ6OZUPurQ="
   },
+  {
+    "pname": "Avalonia.Desktop",
+    "version": "12.0.0",
+    "hash": "sha256-M18vFA8cxZDR6RBF32O82n5pQAj70Jr6CpVXUEjtEso="
+  },
   {
     "pname": "Avalonia.Desktop",
     "version": "12.1.2",
@@ -99,6 +124,11 @@
     "version": "8.4.2",
     "hash": "sha256-IgDfOixA81NSrmXaFwx9jAb4jCOQ3s+hsC8qulV/AB0="
   },
+  {
+    "pname": "coverlet.collector",
+    "version": "10.0.1",
+    "hash": "sha256-6nZ5qWvy1SPYM9SfYbZEdGGrErdnOPluZXgJJ/hiarw="
+  },
   {
     "pname": "Deadpikle.AvaloniaProgressRing",
     "version": "0.11.0",
@@ -189,6 +219,16 @@
     "version": "0.11.6",
     "hash": "sha256-RTr200R3sZuyxi0XQ25ox2p1kVt5R1CbH/YBs21+eNg="
   },
+  {
+    "pname": "Microsoft.CodeCoverage",
+    "version": "18.9.0",
+    "hash": "sha256-fubaxGJ8F22BnbJGfx9B7DVZcKPqHopri6eD6gcvwz0="
+  },
+  {
+    "pname": "Microsoft.Extensions.DependencyInjection",
+    "version": "10.0.10",
+    "hash": "sha256-SZDbEORdMQa+Zg9F29lP5By7jaT5b9XLj8LAx7j1EZA="
+  },
   {
     "pname": "Microsoft.Extensions.DependencyInjection",
     "version": "10.0.11",
@@ -214,6 +254,21 @@
     "version": "3.0.1",
     "hash": "sha256-unFg/5EcU/XKJbob4GtQC43Ydgi5VjeBGs7hfhj4EYo="
   },
+  {
+    "pname": "Microsoft.NET.Test.Sdk",
+    "version": "18.9.0",
+    "hash": "sha256-PBkxJ1SimRYLr8sZIQTFdxmEnwVYmzrl/tLiHbz09bA="
+  },
+  {
+    "pname": "Microsoft.TestPlatform.ObjectModel",
+    "version": "18.9.0",
+    "hash": "sha256-/RJOUlUCKDgC0qZ9ALc3nTm7nGa6hFktzxm3OQDscIo="
+  },
+  {
+    "pname": "Microsoft.TestPlatform.TestHost",
+    "version": "18.9.0",
+    "hash": "sha256-RSJCqMGYoaT0XlSij6PEyjqAuSSbvN8sAv2bgYwC0e4="
+  },
   {
     "pname": "Mono.Cecil",
     "version": "0.11.6",
@@ -374,6 +429,11 @@
     "version": "22.2.0",
     "hash": "sha256-vmH65j0eBwtGjTVJ2fqfg9vh1xLtR0eqIlv1F/JGOek="
   },
+  {
+    "pname": "System.IO.Abstractions.TestingHelpers",
+    "version": "22.2.0",
+    "hash": "sha256-4hiFWOLnJ9fIg0tNEJWs5tDPRYZt1ZXYRovX7tyf93k="
+  },
   {
     "pname": "System.Reactive",
     "version": "7.0.0",
@@ -384,6 +444,11 @@
     "version": "22.2.0",
     "hash": "sha256-kyoEyF+j/vws2STfSMzHKrqzZJu284lszy0PufOdFBY="
   },
+  {
+    "pname": "TestableIO.System.IO.Abstractions.TestingHelpers",
+    "version": "22.2.0",
+    "hash": "sha256-0eXjCAjC862/tJ0345mI49m3CNYP6TyBTrA8aQIY31Y="
+  },
   {
     "pname": "TestableIO.System.IO.Abstractions.Wrappers",
     "version": "22.2.0",
@@ -398,5 +463,45 @@
     "pname": "Tmds.DBus.Protocol",
     "version": "0.94.1",
     "hash": "sha256-T3HQasQOcl/7zxt5hT3ZMhhpWoTyPTb6/IX0d6TJWA8="
+  },
+  {
+    "pname": "xunit",
+    "version": "2.9.3",
+    "hash": "sha256-BPrpSbjlIB7PoH+ocCusqMDrMZgRQZSzeTeJzHK/I9c="
+  },
+  {
+    "pname": "xunit.abstractions",
+    "version": "2.0.3",
+    "hash": "sha256-0D1y/C34iARI96gb3bAOG8tcGPMjx+fMabTPpydGlAM="
+  },
+  {
+    "pname": "xunit.analyzers",
+    "version": "1.18.0",
+    "hash": "sha256-DOgamLnfi9Ua5IDm3JVm9MaOFbSSbmq5l8j2NPO3qd0="
+  },
+  {
+    "pname": "xunit.assert",
+    "version": "2.9.3",
+    "hash": "sha256-vHYOde8bd10pOmr7iTAYNtPlqHzsJl4x3t1DDuYdDCA="
+  },
+  {
+    "pname": "xunit.core",
+    "version": "2.9.3",
+    "hash": "sha256-qkVQ8Jw/LZWmxirkPOwiry7bvZn3IuaRzu/sp2H8anw="
+  },
+  {
+    "pname": "xunit.extensibility.core",
+    "version": "2.9.3",
+    "hash": "sha256-mcpVX+m0R7F0ev9CaBnbai9gtu4GVcqijEuRqe89D0g="
+  },
+  {
+    "pname": "xunit.extensibility.execution",
+    "version": "2.9.3",
+    "hash": "sha256-2rxMs2Dt4cAcmOFMwP5Yd3RpP0BnmiL8cXlKysXY0jw="
+  },
+  {
+    "pname": "xunit.runner.visualstudio",
+    "version": "4.0.0",
+    "hash": "sha256-1CY2ZY7UEnMdeTFXW4dX4xHD1mB4VWuU1Rsa8ROHcQE="
   }
 ]
diff --git a/pkgs/by-name/lu/lumafly/package.nix b/pkgs/by-name/lu/lumafly/package.nix
index 430914cde315..1c05e89f50c6 100644
--- a/pkgs/by-name/lu/lumafly/package.nix
+++ b/pkgs/by-name/lu/lumafly/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   buildDotnetModule,
   dotnetCorePackages,
@@ -12,12 +13,15 @@
   nix-update-script,
   unzip,
   python3,
-  stdenv,
 }:
-buildDotnetModule rec {
+
+buildDotnetModule (finalAttrs: {
   pname = "lumafly";
   version = "3.3.0.0-unstable-2026-10-15";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "TheMulhima";
     repo = "lumafly";
@@ -28,16 +32,14 @@ buildDotnetModule rec {
   patches = [ ./no_timestamp_check.patch ];
 
   projectFile = "Lumafly/Lumafly.csproj";
+  testProjectFile = "Lumafly.Tests/Lumafly.Tests.csproj";
 
   nugetDeps = ./deps.json;
 
   dotnet-sdk = dotnetCorePackages.sdk_10_0;
-  dotnet-runtime = dotnetCorePackages.sdk_10_0;
 
   selfContainedBuild = true;
 
-  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
-
   runtimeDeps = [
     zlib
     icu
@@ -55,33 +57,45 @@ buildDotnetModule rec {
 
   executables = [ "Lumafly" ];
 
-  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+  __darwinAllowLocalNetworking = true;
+  doCheck = true;
+
+  dotnetTestFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    "--environment"
+    "DOTNET_SYSTEM_NET_DISABLEIPV6=1"
+  ];
+
+  preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    export CFFIXED_USER_HOME="$HOME"
+  '';
+
+  postInstall = ''
+    icotool -x Lumafly/Assets/Lumafly.ico
+    install -Dm644 Lumafly_1_32x32x32.png $out/share/icons/hicolor/32x32/apps/lumafly.png
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
     (
       cd Scripts
-      python3 make_mac_app.py Lumafly.app $out/lib/${pname} ../out
+      python3 make_mac_app.py Lumafly.app $out/lib/${finalAttrs.pname} ../out
     )
     mkdir -p $out/Applications
     unzip -o out/mac.zip -d $out/Applications
   '';
 
-  postFixup = ''
-    # Icon for the desktop file
-    icotool -x $src/Lumafly/Assets/Lumafly.ico
-    install -D Lumafly_1_32x32x32.png $out/share/icons/hicolor/32x32/apps/lumafly.png
-  '';
-
   desktopItems = [
     (makeDesktopItem {
       desktopName = "Lumafly";
       name = "lumafly";
       exec = "Lumafly";
       icon = "lumafly";
-      comment = "A cross platform mod manager for Hollow Knight written in Avalonia";
+      comment = "Cross platform mod manager for Hollow Knight written in Avalonia";
       type = "Application";
       categories = [ "Game" ];
     })
   ];
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
   meta = {
     description = "Cross platform mod manager for Hollow Knight written in Avalonia";
     homepage = "https://themulhima.github.io/Lumafly/";
@@ -90,4 +104,4 @@ buildDotnetModule rec {
     maintainers = with lib.maintainers; [ rohanssrao ];
     platforms = with lib.platforms; linux ++ darwin;
   };
-}
+})
