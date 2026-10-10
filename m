From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] hedgemodmanager: modernize
Date: Sat, 10 Oct 2026 00:04:59 +0000
Message-ID: <572289.patch.7ca10e59929d@nixpkgs.nixlore.dev>
In-Reply-To: <572289@nixpkgs.nixlore.dev>
References: <572289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572289/commits/7ca10e59929d9098f177d9a3b64d9227f642c230
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hedgemodmanager/package.nix | 34 +++++++++++++++------
 1 file changed, 24 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/he/hedgemodmanager/package.nix b/pkgs/by-name/he/hedgemodmanager/package.nix
index e1f9c91f1253..48cd2d77bb3f 100644
--- a/pkgs/by-name/he/hedgemodmanager/package.nix
+++ b/pkgs/by-name/he/hedgemodmanager/package.nix
@@ -1,15 +1,19 @@
 {
   lib,
+  fetchFromGitHub,
   buildDotnetModule,
   dotnetCorePackages,
-  fetchFromGitHub,
   nix-update-script,
+  versionCheckHook,
 }:
 
 buildDotnetModule (finalAttrs: {
   pname = "hedgemodmanager";
   version = "8.0.0-beta7";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "hedge-dev";
     repo = "HedgeModManager";
@@ -17,24 +21,34 @@ buildDotnetModule (finalAttrs: {
     hash = "sha256-+Ia35SNlzcB/udCilldPxuMRJtsrAOIFjmX3kGyH5TM=";
   };
 
-  projectFile = "Source/HedgeModManager.UI/HedgeModManager.UI.csproj";
-  nugetDeps = ./deps.json;
-
-  dotnet-sdk = dotnetCorePackages.sdk_8_0;
-  dotnet-runtime = dotnetCorePackages.runtime_8_0;
-
   postPatch = ''
     substituteInPlace flatpak/hedgemodmanager.desktop --replace-fail "/app/bin/HedgeModManager.UI" "HedgeModManager.UI"
     substituteInPlace Source/HedgeModManager.UI/Program.cs --replace-fail "ThisAssembly.GitCommitId[..7]" '""'
   '';
 
-  # https://github.com/hedge-dev/HedgeModManager/blob/8.0.0-beta4/flatpak/io.github.hedge_dev.hedgemodmanager.yml#L53-L55
+  projectFile = "Source/HedgeModManager.UI/HedgeModManager.UI.csproj";
+  nugetDeps = ./deps.json;
+  dotnet-sdk = dotnetCorePackages.sdk_8_0;
+  dotnet-runtime = dotnetCorePackages.runtime_8_0;
+  executables = [ "HedgeModManager.UI" ];
+
   postInstall = ''
     install -Dm644 flatpak/hedgemodmanager.png $out/share/icons/hicolor/256x256/apps/io.github.hedge_dev.hedgemodmanager.png
     install -Dm644 flatpak/hedgemodmanager.metainfo.xml $out/share/metainfo/io.github.hedge_dev.hedgemodmanager.metainfo.xml
     install -Dm644 flatpak/hedgemodmanager.desktop $out/share/applications/io.github.hedge_dev.hedgemodmanager.desktop
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--help";
+  versionCheckKeepEnvironment = [ "HOME" ];
+
+  preVersionCheck = ''
+    export HOME=$(mktemp -d)
+    mkdir -p "$HOME/.local/share"
+    version="${lib.replaceStrings [ "-beta" ] [ " beta " ] finalAttrs.version}"
+  '';
+
   passthru.updateScript = nix-update-script {
     extraArgs = [
       "--version"
@@ -43,12 +57,12 @@ buildDotnetModule (finalAttrs: {
   };
 
   meta = {
-    mainProgram = "HedgeModManager.UI";
     description = "Mod manager for Hedgehog Engine games";
     homepage = "https://github.com/hedge-dev/HedgeModManager";
     changelog = "https://github.com/hedge-dev/HedgeModManager/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
     maintainers = [ ];
+    platforms = lib.platforms.linux;
+    mainProgram = "HedgeModManager.UI";
   };
 })
