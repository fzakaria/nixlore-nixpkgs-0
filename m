From: "js6pak" <me@6pak.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] msbuild-structured-log-viewer: stub out git versioning task
Date: Mon, 16 Mar 2026 22:35:22 +0000
Message-ID: <500537.patch.c222a49d26c0@nixpkgs.nixlore.dev>
In-Reply-To: <500537@nixpkgs.nixlore.dev>
References: <500537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500537/commits/c222a49d26c0c32b091cbfdfc895fa39d0714d76
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4db9ed4cd173570dddf928de6dd0a3215d72ba6b)
---
 .../ms/msbuild-structured-log-viewer/package.nix  | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/ms/msbuild-structured-log-viewer/package.nix b/pkgs/by-name/ms/msbuild-structured-log-viewer/package.nix
index f81acd0ea89b..f888455fe864 100644
--- a/pkgs/by-name/ms/msbuild-structured-log-viewer/package.nix
+++ b/pkgs/by-name/ms/msbuild-structured-log-viewer/package.nix
@@ -4,6 +4,7 @@
   buildDotnetModule,
   fetchFromGitHub,
   dotnetCorePackages,
+  writeText,
   copyDesktopItems,
   makeDesktopItem,
   nix-update-script,
@@ -25,6 +26,20 @@ buildDotnetModule (finalAttrs: {
   projectFile = [ "src/StructuredLogViewer.Avalonia/StructuredLogViewer.Avalonia.csproj" ];
   nugetDeps = ./deps.json;
 
+  dotnetBuildFlags = [
+    "-p:CustomAfterDirectoryBuildTargets=${writeText "StubGitVersioning.targets" ''
+      <Project>
+          <Target Name="GetBuildVersion" Returns="$(BuildVersion)" DependsOnTargets="GetAssemblyVersion">
+              <PropertyGroup>
+                  <BuildVersion>$(Version)</BuildVersion>
+                  <AssemblyFileVersion>$(FileVersion)</AssemblyFileVersion>
+                  <AssemblyInformationalVersion>$(InformationalVersion)</AssemblyInformationalVersion>
+              </PropertyGroup>
+          </Target>
+      </Project>
+    ''}"
+  ];
+
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     copyDesktopItems
   ];
