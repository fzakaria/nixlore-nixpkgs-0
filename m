From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] alttpr-opentracker: rename pname, modernize
Date: Sun, 29 Nov 2026 16:49:02 +0000
Message-ID: <595116.patch.55719c74d140@nixpkgs.nixlore.dev>
In-Reply-To: <595116@nixpkgs.nixlore.dev>
References: <595116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595116/commits/55719c74d14032f7e7962dd43f89c1f1e9b6f729
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alttpr-opentracker/deps.json  | 160 ++++++++++++++++++
 .../by-name/al/alttpr-opentracker/package.nix | 108 +++++++-----
 2 files changed, 222 insertions(+), 46 deletions(-)

diff --git a/pkgs/by-name/al/alttpr-opentracker/deps.json b/pkgs/by-name/al/alttpr-opentracker/deps.json
index 363e2f259ac1..bee50d2d024f 100644
--- a/pkgs/by-name/al/alttpr-opentracker/deps.json
+++ b/pkgs/by-name/al/alttpr-opentracker/deps.json
@@ -4,6 +4,11 @@
     "version": "8.4.0",
     "hash": "sha256-IxU/qfyiAqbAOMT6Fh7jDOmsYz5Jj3nyUNXgIsAxDbk="
   },
+  {
+    "pname": "Avalonia",
+    "version": "11.3.0",
+    "hash": "sha256-Hot4dWkrP5x+JzaP2/7E1QOOiXfPGhkvK1nzBacHvzg="
+  },
   {
     "pname": "Avalonia",
     "version": "11.3.8",
@@ -99,6 +104,11 @@
     "version": "11.3.0.6",
     "hash": "sha256-/OGMl4NdeiI2YmukT5lIdvdlwkr2ebKilkpM9UkBZY4="
   },
+  {
+    "pname": "Castle.Core",
+    "version": "5.1.1",
+    "hash": "sha256-oVkQB+ON7S6Q27OhXrTLaxTL0kWB58HZaFFuiw4iTrE="
+  },
   {
     "pname": "DotNet.Bundle",
     "version": "0.9.13",
@@ -114,6 +124,16 @@
     "version": "8.4.1",
     "hash": "sha256-r+haH5VlmZFJTEJ3UedsYybw+oddn/CSvfm6x7PrrQ4="
   },
+  {
+    "pname": "ExpectedObjects",
+    "version": "3.5.4",
+    "hash": "sha256-EyFkhXTGfm1qtU9fR7Ig1BiuW8sJ3C6TUyou1Jt5dNY="
+  },
+  {
+    "pname": "FluentAssertions",
+    "version": "8.8.0",
+    "hash": "sha256-LpYD0QthKjuZO3JrtxE3K+dAGwzc48BTdhWlBzfOLgs="
+  },
   {
     "pname": "Fody",
     "version": "6.8.0",
@@ -184,16 +204,66 @@
     "version": "4.14.0",
     "hash": "sha256-BdZX5QLK6jsL99XfpeYCAtZ2VcXGVQjM6hM1YAf39/Y="
   },
+  {
+    "pname": "Microsoft.CodeCoverage",
+    "version": "18.0.1",
+    "hash": "sha256-G6y5iyHZ3R2shlLCW/uTusio/UqcnWT79X+UAbxvDQY="
+  },
+  {
+    "pname": "Microsoft.NET.Test.Sdk",
+    "version": "18.0.1",
+    "hash": "sha256-0c3/rp9di0w7E5UmfRh6Prrm3Aeyi8NOj5bm2i6jAh0="
+  },
+  {
+    "pname": "Microsoft.NETCore.Platforms",
+    "version": "1.1.0",
+    "hash": "sha256-FeM40ktcObQJk4nMYShB61H/E8B7tIKfl9ObJ0IOcCM="
+  },
+  {
+    "pname": "Microsoft.NETCore.Platforms",
+    "version": "1.1.1",
+    "hash": "sha256-8hLiUKvy/YirCWlFwzdejD2Db3DaXhHxT7GSZx/znJg="
+  },
+  {
+    "pname": "Microsoft.NETCore.Targets",
+    "version": "1.1.0",
+    "hash": "sha256-0AqQ2gMS8iNlYkrD+BxtIg7cXMnr9xZHtKAuN4bjfaQ="
+  },
+  {
+    "pname": "Microsoft.TestPlatform.ObjectModel",
+    "version": "18.0.1",
+    "hash": "sha256-oJbS7SZ46RzyOQ+gCysW7qJRy7V8RlQVa5d8uajb91M="
+  },
+  {
+    "pname": "Microsoft.TestPlatform.TestHost",
+    "version": "18.0.1",
+    "hash": "sha256-OXYf5vg4piDr10ve0bZ2ZSb+nb3yOiHayJV3cu5sMV4="
+  },
   {
     "pname": "Microsoft.Win32.SystemEvents",
     "version": "10.0.0",
     "hash": "sha256-p0rfcBwM6pkVY+G49ujVcHwwFgrEq46FGPpGFOg0H5w="
   },
+  {
+    "pname": "NETStandard.Library",
+    "version": "1.6.1",
+    "hash": "sha256-iNan1ix7RtncGWC9AjAZ2sk70DoxOsmEOgQ10fXm4Pw="
+  },
+  {
+    "pname": "Newtonsoft.Json",
+    "version": "13.0.3",
+    "hash": "sha256-hy/BieY4qxBWVVsDqqOPaLy1QobiIapkbrESm6v2PHc="
+  },
   {
     "pname": "Newtonsoft.Json",
     "version": "13.0.4",
     "hash": "sha256-8JCB1FdAW681qXP6DFDWvycu1oPyVoxaYgpJ2pUvZSk="
   },
+  {
+    "pname": "NSubstitute",
+    "version": "5.3.0",
+    "hash": "sha256-fa6Hn9Qmpia2labWOs1Xp2LnJBOHfrWIwxvqKRRccs0="
+  },
   {
     "pname": "Packaging.Targets",
     "version": "0.1.232",
@@ -229,6 +299,21 @@
     "version": "19.5.41",
     "hash": "sha256-LfKELxAfApQLL0fDd7UJCsZML5C4MFN+Gc5ECaBXmUM="
   },
+  {
+    "pname": "runtime.native.System",
+    "version": "4.3.0",
+    "hash": "sha256-ZBZaodnjvLXATWpXXakFgcy6P+gjhshFXmglrL5xD5Y="
+  },
+  {
+    "pname": "runtime.native.System.Net.Http",
+    "version": "4.3.0",
+    "hash": "sha256-c556PyheRwpYhweBjSfIwEyZHnAUB8jWioyKEcp/2dg="
+  },
+  {
+    "pname": "runtime.native.System.Security.Cryptography.OpenSsl",
+    "version": "4.3.2",
+    "hash": "sha256-xqF6LbbtpzNC9n1Ua16PnYgXHU0LvblEROTfK4vIxX8="
+  },
   {
     "pname": "Serilog",
     "version": "4.0.0",
@@ -254,11 +339,21 @@
     "version": "7.0.0",
     "hash": "sha256-LxZYUoUPkCjIIVarJilnXnqQiMrFNJtoRilmzTNtUjo="
   },
+  {
+    "pname": "SkiaSharp",
+    "version": "2.88.9",
+    "hash": "sha256-jZ/4nVXYJtrz9SBf6sYc/s0FxS7ReIYM4kMkrhZS+24="
+  },
   {
     "pname": "SkiaSharp",
     "version": "3.119.1",
     "hash": "sha256-TIVr52NpQ9cab5eJCcH/OYHjNOTKhwCqpClK2c8S4TM="
   },
+  {
+    "pname": "SkiaSharp.NativeAssets.Linux",
+    "version": "2.88.9",
+    "hash": "sha256-mQ/oBaqRR71WfS66mJCvcc3uKW7CNEHoPN2JilDbw/A="
+  },
   {
     "pname": "SkiaSharp.NativeAssets.Linux",
     "version": "3.119.1",
@@ -269,6 +364,11 @@
     "version": "3.119.1",
     "hash": "sha256-0QJGcO91MWLSeQpE4ZNn/KUVoHRcrPeDbKklxCVB00o="
   },
+  {
+    "pname": "SkiaSharp.NativeAssets.WebAssembly",
+    "version": "2.88.9",
+    "hash": "sha256-vgFL4Pdy3O1RKBp+T9N3W4nkH9yurZ0suo8u3gPmmhY="
+  },
   {
     "pname": "SkiaSharp.NativeAssets.WebAssembly",
     "version": "3.119.1",
@@ -304,11 +404,21 @@
     "version": "5.0.0",
     "hash": "sha256-0pST1UHgpeE6xJrYf5R+U7AwIlH3rVC3SpguilI/MAg="
   },
+  {
+    "pname": "System.Diagnostics.EventLog",
+    "version": "6.0.0",
+    "hash": "sha256-zUXIQtAFKbiUMKCrXzO4mOTD5EUphZzghBYKXprowSM="
+  },
   {
     "pname": "System.Drawing.Common",
     "version": "10.0.0",
     "hash": "sha256-ZFneSifHbDj3O+IbwHSSs5YpDEunTeu9Hnz9APZKOA8="
   },
+  {
+    "pname": "System.Net.Http",
+    "version": "4.3.4",
+    "hash": "sha256-FMoU0K7nlPLxoDju0NL21Wjlga9GpnAoQjsFhFYYt00="
+  },
   {
     "pname": "System.Reactive",
     "version": "6.0.0",
@@ -329,6 +439,11 @@
     "version": "6.1.0",
     "hash": "sha256-zACYoZmKxHo0qKY8FOVa7jIsw7dN7WjdXdRRV95qY2Y="
   },
+  {
+    "pname": "System.Text.RegularExpressions",
+    "version": "4.3.1",
+    "hash": "sha256-DxsEZ0nnPozyC1W164yrMUXwnAdHShS9En7ImD/GJMM="
+  },
   {
     "pname": "Tmds.DBus.Protocol",
     "version": "0.21.2",
@@ -338,5 +453,50 @@
     "pname": "WebSocketSharp-netstandard",
     "version": "1.0.1",
     "hash": "sha256-YJWvp68EtaYTjLVYOFABsif8d2gEKP3HGOJEenHkCWE="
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
+    "pname": "xunit.runner.console",
+    "version": "2.9.3",
+    "hash": "sha256-2Hdc4VBYPSYrigXTo4DDhRtg0Ad/IgGHftgWaMm1HeM="
+  },
+  {
+    "pname": "xunit.runner.visualstudio",
+    "version": "3.1.5",
+    "hash": "sha256-O5657884QGldszsEWQFCDRTXViFBmZ4GGC+4iU+usSQ="
   }
 ]
diff --git a/pkgs/by-name/al/alttpr-opentracker/package.nix b/pkgs/by-name/al/alttpr-opentracker/package.nix
index ea4038bb41ac..d88a61ccb262 100644
--- a/pkgs/by-name/al/alttpr-opentracker/package.nix
+++ b/pkgs/by-name/al/alttpr-opentracker/package.nix
@@ -1,25 +1,18 @@
 {
   lib,
-  stdenv,
-  buildDotnetModule,
   fetchFromGitHub,
-  autoPatchelfHook,
-  wrapGAppsHook3,
+  buildDotnetModule,
+  copyDesktopItems,
   dotnetCorePackages,
-  fontconfig,
   gtk3,
-  icu,
-  libkrb5,
-  libunwind,
-  openssl,
-  xinput,
-  libxi,
-  libx11,
-  libsm,
-  libice,
+  icoutils,
+  makeDesktopItem,
+  nix-update-script,
+  wrapGAppsHook3,
 }:
-buildDotnetModule rec {
-  pname = "opentracker";
+
+buildDotnetModule (finalAttrs: {
+  pname = "alttpr-opentracker";
   version = "1.8.7-pre-unstable-2026-02-19";
 
   src = fetchFromGitHub {
@@ -29,55 +22,78 @@ buildDotnetModule rec {
     hash = "sha256-L1DBnJa8V2W+GsnvfYui5R62UAlCC/LcREYxctMVbDQ=";
   };
 
-  dotnet-sdk = dotnetCorePackages.sdk_10_0;
-
-  nugetDeps = ./deps.json;
-
-  projectFile = "src/OpenTracker/OpenTracker.csproj";
-  executables = [ "OpenTracker" ];
+  __structuredAttrs = true;
+  strictDeps = true;
 
   nativeBuildInputs = [
-    autoPatchelfHook
+    copyDesktopItems
+    icoutils
     wrapGAppsHook3
   ];
 
-  buildInputs = [
-    (lib.getLib stdenv.cc.cc)
-    fontconfig
-    gtk3
-    icu
-    libkrb5
-    libunwind
-    openssl
-  ];
+  doCheck = true;
 
-  runtimeDeps = [
-    gtk3
-    openssl
-    xinput
-    libice
-    libsm
-    libx11
-    libxi
+  postInstall = ''
+    icotool --icon -x src/OpenTracker/triforce.ico
+    for size in 16 24 32 48 64; do
+      install -Dm644 triforce_*_''${size}x''${size}x32.png \
+        $out/share/icons/hicolor/''${size}x''${size}/apps/alttpr-opentracker.png
+    done
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "alttpr-opentracker";
+      categories = [ "Game" ];
+      comment = finalAttrs.meta.description;
+      desktopName = "OpenTracker";
+      exec = "OpenTracker";
+      icon = "alttpr-opentracker";
+    })
   ];
 
-  autoPatchelfIgnoreMissingDeps = [
-    "libc.musl-x86_64.so.1"
-    "libintl.so.8"
+  # stale upstream tests
+  disabledTests = [
+    "OpenTracker.UnitTests.Models.AutoTracking.SNESConnectors.Requests.GetDeviceInfoRequestTests.ProcessResponseAndReturnResults_ShouldThrowException_WhenDataDoesNotContainResults"
+    "OpenTracker.UnitTests.Models.AutoTracking.SNESConnectors.Requests.GetDevicesRequestTests.ProcessResponseAndReturnResults_ShouldThrowException_WhenDataDoesNotContainResults"
+    "OpenTracker.UnitTests.Models.Dungeons.Nodes.Factories.SPDungeonNodeFactoryTests.PopulateNodeConnections_ShouldCreateExpectedBossConnections"
+    "OpenTracker.UnitTests.Models.Dungeons.Nodes.Factories.SPDungeonNodeFactoryTests.PopulateNodeConnections_ShouldCreateExpectedComplexConnections"
+    "OpenTracker.UnitTests.Models.Dungeons.Nodes.Factories.SPDungeonNodeFactoryTests.PopulateNodeConnections_ShouldCreateExpectedItemConnections"
+    "OpenTracker.UnitTests.Models.Dungeons.Nodes.Factories.SPDungeonNodeFactoryTests.PopulateNodeConnections_ShouldCreateExpectedKeyDoorConnections"
+    "OpenTracker.UnitTests.Models.Dungeons.Nodes.Factories.SPDungeonNodeFactoryTests.PopulateNodeConnections_ShouldCreateExpectedNoRequirementConnections"
+    "OpenTracker.UnitTests.Models.Nodes.Factories.SLightWorldConnectionFactoryTests.GetNodeConnections_ShouldReturnExpectedValue"
+    "OpenTracker.UnitTests.Models.Sections.Factories.ItemSectionFactoryTests.GetItemSection_ShouldReturnExpected"
+    "OpenTracker.UnitTests.Models.UndoRedo.Connections.AddConnectionTests.CanExecute_ShouldReturnFalse_WhenConnectionCollectionContainsConnection"
+    "OpenTracker.UnitTests.Models.UndoRedo.Connections.AddConnectionTests.CanExecute_ShouldReturnTrue_WhenConnectionCollectionContainsReturnsFalse"
+    "OpenTracker.UnitTests.Models.UndoRedo.Connections.AddConnectionTests.ExecuteDo_ShouldCallAddOnConnectionCollection"
+    "OpenTracker.UnitTests.Models.UndoRedo.Connections.AddConnectionTests.ExecuteUndo_ShouldRemoveConnectionFromConnectionCollection"
+    "OpenTracker.UnitTests.Models.UndoRedo.Connections.RemoveConnectionTests.ExecuteDo_ShouldCallRemoveOnConnectionCollection"
+    "OpenTracker.UnitTests.Models.UndoRedo.Connections.RemoveConnectionTests.ExecuteUndo_ShouldAddConnectionFromConnectionCollection"
   ];
 
+  dotnet-sdk = dotnetCorePackages.sdk_10_0;
+  executables = [ "OpenTracker" ];
+  nugetDeps = ./deps.json;
+  projectFile = "src/OpenTracker/OpenTracker.csproj";
+  # file dialog fallback
+  runtimeDeps = [ gtk3 ];
+  testProjectFile = "tests/OpenTracker.UnitTests/OpenTracker.UnitTests.csproj";
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
   meta = {
     description = "Tracking application for A Link to the Past Randomizer";
     homepage = "https://github.com/trippsc2/OpenTracker";
+    license = lib.licenses.mit;
+
     sourceProvenance = with lib.sourceTypes; [
       fromSource
       # deps
       binaryBytecode
       binaryNativeCode
     ];
-    license = lib.licenses.mit;
+
     maintainers = [ ];
-    mainProgram = "OpenTracker";
     platforms = [ "x86_64-linux" ];
+    mainProgram = "OpenTracker";
   };
-}
+})
