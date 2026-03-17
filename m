From: "js6pak" <me@6pak.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildDotnetModule: disallow using SelfContained on solutions
Date: Tue, 17 Mar 2026 00:07:19 +0000
Message-ID: <500563.patch.807aa6bc471f@nixpkgs.nixlore.dev>
In-Reply-To: <500563@nixpkgs.nixlore.dev>
References: <500563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500563/commits/807aa6bc471f8612639798ae18eca1ab22273cf6
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dotnet/build-dotnet-module/default.nix    |  2 +-
 .../build-dotnet-module/hook/dotnet-hook.sh   | 20 +++++++++++++++++++
 pkgs/by-name/ar/archisteamfarm/package.nix    |  2 --
 pkgs/by-name/au/audiothekar/package.nix       |  5 -----
 pkgs/by-name/bo/boogie/package.nix            |  3 ---
 pkgs/by-name/du/duplicati/package.nix         |  2 --
 pkgs/by-name/ev/everest/package.nix           |  3 ---
 pkgs/by-name/kn/knossosnet/package.nix        |  3 ---
 pkgs/by-name/n-/n-m3u8dl-re/package.nix       |  5 -----
 pkgs/by-name/ne/nexusmods-app/package.nix     |  2 --
 pkgs/by-name/op/openutau/package.nix          |  4 ----
 pkgs/by-name/re/renode/package.nix            |  2 --
 pkgs/by-name/ry/ryubing/package.nix           |  2 --
 pkgs/by-name/tk/tkmm/package.nix              |  1 -
 pkgs/games/openra/build-engine.nix            |  3 ---
 15 files changed, 21 insertions(+), 38 deletions(-)

diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
index e7bc9e80cbfd..3d76b31e6258 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/default.nix
+++ b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
@@ -77,7 +77,7 @@ let
       # The type of build to perform. This is passed to `dotnet` with the `--configuration` flag. Possible values are `Release`, `Debug`, etc.
       buildType ? "Release",
       # If set to true, builds the application as a self-contained - removing the runtime dependency on dotnet
-      selfContainedBuild ? false,
+      selfContainedBuild ? null,
       # Whether to use an alternative wrapper, that executes the application DLL using the dotnet runtime from the user environment. `dotnet-runtime` is provided as a default in case no .NET is installed
       # This is useful for .NET tools and applications that may need to run under different .NET runtimes
       useDotnetFromEnv ? false,
diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hook/dotnet-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hook/dotnet-hook.sh
index 4747e2aa040c..754c4a5a014c 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/hook/dotnet-hook.sh
+++ b/pkgs/build-support/dotnet/build-dotnet-module/hook/dotnet-hook.sh
@@ -115,6 +115,11 @@ dotnetBuildPhase() {
     local useRuntime=
     _dotnetIsSolution "$projectFile" || useRuntime=1
 
+    if [[ -v dotnetSelfContainedBuild && -z "${useRuntime:-}" ]]; then
+      echo "Building a solution with selfContainedBuild specified is not supported"
+      exit 1
+    fi
+
     for runtimeId in "${runtimeIds[@]}"; do
       local runtimeIdFlags=()
       if [[ -n $useRuntime ]]; then
@@ -198,6 +203,11 @@ dotnetCheckPhase() {
     local useRuntime=
     _dotnetIsSolution "$projectFile" || useRuntime=1
 
+    if [[ -v dotnetSelfContainedBuild && -z "${useRuntime:-}" ]]; then
+      echo "Building a solution with selfContainedBuild specified is not supported"
+      exit 1
+    fi
+
     for runtimeId in "${runtimeIds[@]}"; do
       local runtimeIdFlags=()
       if [[ -n $useRuntime ]]; then
@@ -369,6 +379,11 @@ dotnetInstallPhase() {
     local useRuntime=
     _dotnetIsSolution "$projectFile" || useRuntime=1
 
+    if [[ -v dotnetSelfContainedBuild && -z "${useRuntime:-}" ]]; then
+      echo "Building a solution with selfContainedBuild specified is not supported"
+      exit 1
+    fi
+
     for runtimeId in "${runtimeIds[@]}"; do
       local runtimeIdFlags=()
       if [[ -n $useRuntime ]]; then
@@ -396,6 +411,11 @@ dotnetInstallPhase() {
     local useRuntime=
     _dotnetIsSolution "$projectFile" || useRuntime=1
 
+    if [[ -v dotnetSelfContainedBuild && -z "${useRuntime:-}" ]]; then
+      echo "Building a solution with selfContainedBuild specified is not supported"
+      exit 1
+    fi
+
     for runtimeId in "${runtimeIds[@]}"; do
       local runtimeIdFlags=()
       if [[ -n $useRuntime ]]; then
diff --git a/pkgs/by-name/ar/archisteamfarm/package.nix b/pkgs/by-name/ar/archisteamfarm/package.nix
index aa735a5a4948..8850d1386e8b 100644
--- a/pkgs/by-name/ar/archisteamfarm/package.nix
+++ b/pkgs/by-name/ar/archisteamfarm/package.nix
@@ -44,8 +44,6 @@ buildDotnetModule rec {
   executable = "ArchiSteamFarm";
   installPath = "${placeholder "out"}/lib/ArchiSteamFarm";
 
-  enableParallelBuilding = false;
-
   useAppHost = false;
   dotnetFlags = [
     # useAppHost doesn't explicitly disable this
diff --git a/pkgs/by-name/au/audiothekar/package.nix b/pkgs/by-name/au/audiothekar/package.nix
index 3a499d597590..99d679acc1e4 100644
--- a/pkgs/by-name/au/audiothekar/package.nix
+++ b/pkgs/by-name/au/audiothekar/package.nix
@@ -20,11 +20,6 @@ buildDotnetModule rec {
 
   projectFile = "Audiothekar.sln";
 
-  # > Unable to use package assets cache due to I/O error. This can occur when
-  # > the same project is built more than once in parallel. Performance may be
-  # > degraded, but the build result will not be impacted.
-  enableParallelBuilding = false;
-
   doCheck = false;
 
   nugetDeps = ./deps.json;
diff --git a/pkgs/by-name/bo/boogie/package.nix b/pkgs/by-name/bo/boogie/package.nix
index e30dfeb9bbbd..d3d47ae82484 100644
--- a/pkgs/by-name/bo/boogie/package.nix
+++ b/pkgs/by-name/bo/boogie/package.nix
@@ -22,9 +22,6 @@ buildDotnetModule rec {
   projectFile = [ "Source/Boogie.sln" ];
   nugetDeps = ./deps.json;
 
-  # [...]Microsoft.NET.Publish.targets(248,5): error MSB3021: Unable to copy file "[...]/NUnit3.TestAdapter.pdb" to "[...]/NUnit3.TestAdapter.pdb". Access to the path '[...]/NUnit3.TestAdapter.pdb' is denied. [[...]/ExecutionEngineTests.csproj]
-  enableParallelBuilding = false;
-
   executables = [ "BoogieDriver" ];
 
   makeWrapperArgs = [
diff --git a/pkgs/by-name/du/duplicati/package.nix b/pkgs/by-name/du/duplicati/package.nix
index b5cc06f8ff1b..0e09d81d20b2 100644
--- a/pkgs/by-name/du/duplicati/package.nix
+++ b/pkgs/by-name/du/duplicati/package.nix
@@ -75,8 +75,6 @@ buildDotnetModule rec {
   dotnet-sdk = dotnetCorePackages.sdk_8_0;
   dotnet-runtime = dotnetCorePackages.aspnetcore_8_0;
 
-  enableParallelBuilding = false;
-
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
 
   buildInputs = [
diff --git a/pkgs/by-name/ev/everest/package.nix b/pkgs/by-name/ev/everest/package.nix
index dc288f7f9da1..208fe2b0830f 100644
--- a/pkgs/by-name/ev/everest/package.nix
+++ b/pkgs/by-name/ev/everest/package.nix
@@ -67,9 +67,6 @@ buildDotnetModule {
   # Needed for ILAsm projects: https://github.com/NixOS/nixpkgs/issues/370754#issuecomment-2571475814
   linkNugetPackages = true;
 
-  # Microsoft.NET.Sdk complains: The process cannot access the file xxx because it is being used by another process.
-  enableParallelBuilding = false;
-
   preBuild = ''
     # See .azure-pipelines/prebuild.ps1
     sed -i 's|0\.0\.0-dev|1.${version}.0-nixos-${lib.substring 0 5 rev}|' Celeste.Mod.mm/Mod/Everest/Everest.cs
diff --git a/pkgs/by-name/kn/knossosnet/package.nix b/pkgs/by-name/kn/knossosnet/package.nix
index 24f4255bb985..46d3900d4e37 100644
--- a/pkgs/by-name/kn/knossosnet/package.nix
+++ b/pkgs/by-name/kn/knossosnet/package.nix
@@ -26,9 +26,6 @@ buildDotnetModule rec {
   nugetDeps = ./deps.json;
   executables = [ "Knossos.NET" ];
 
-  # IO errors in build due to solution building race
-  enableParallelBuilding = false;
-
   runtimeDeps = [ openal ];
 
   env = {
diff --git a/pkgs/by-name/n-/n-m3u8dl-re/package.nix b/pkgs/by-name/n-/n-m3u8dl-re/package.nix
index 80a0f8b43820..0cff4b01fe9c 100644
--- a/pkgs/by-name/n-/n-m3u8dl-re/package.nix
+++ b/pkgs/by-name/n-/n-m3u8dl-re/package.nix
@@ -19,11 +19,6 @@ buildDotnetModule (finalAttrs: {
     ./publish-fix.patch
   ];
 
-  # from openutau/default.nix
-  # [...]/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(248,5): error MSB4018: The "GenerateDepsFile" task failed unexpectedly. [[...]/N_m3u8DL-RE.Common.csproj]
-  # [...]/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(248,5): error MSB4018: System.IO.IOException: The process cannot access the file '[...]/N_m3u8DL-RE.Common.deps.json' because it is being used by another process. [[...]/N_m3u8DL-RE.Common.csproj]
-  enableParallelBuilding = false;
-
   projectFile = "src/N_m3u8DL-RE.sln";
   nugetDeps = ./deps.json;
 
diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
index 67f424342b6a..3defcd729769 100644
--- a/pkgs/by-name/ne/nexusmods-app/package.nix
+++ b/pkgs/by-name/ne/nexusmods-app/package.nix
@@ -34,8 +34,6 @@ buildDotnetModule (finalAttrs: {
 
   gameHashes = callPackage ./game-hashes { };
 
-  enableParallelBuilding = false;
-
   # If the whole solution is published, there seems to be a race condition where
   # it will sometimes publish the wrong version of a dependent assembly, for
   # example: Microsoft.Extensions.Hosting.dll 6.0.0 instead of 8.0.0.
diff --git a/pkgs/by-name/op/openutau/package.nix b/pkgs/by-name/op/openutau/package.nix
index c6cd7004a650..d34e667445d1 100644
--- a/pkgs/by-name/op/openutau/package.nix
+++ b/pkgs/by-name/op/openutau/package.nix
@@ -45,10 +45,6 @@ buildDotnetModule rec {
   dotnet-sdk = dotnetCorePackages.sdk_8_0;
   dotnet-runtime = dotnetCorePackages.runtime_8_0;
 
-  # [...]/Microsoft.NET.Sdk.targets(157,5): error MSB4018: The "GenerateDepsFile" task failed unexpectedly. [[...]/OpenUtau.Core.csproj]
-  # [...]/Microsoft.NET.Sdk.targets(157,5): error MSB4018: System.IO.IOException: The process cannot access the file '[...]/OpenUtau.Core.deps.json' because it is being used by another process. [[...]/OpenUtau.Core.csproj]
-  enableParallelBuilding = false;
-
   projectFile = "OpenUtau.sln";
   nugetDeps = ./deps.json;
 
diff --git a/pkgs/by-name/re/renode/package.nix b/pkgs/by-name/re/renode/package.nix
index 42255102d626..661109275887 100644
--- a/pkgs/by-name/re/renode/package.nix
+++ b/pkgs/by-name/re/renode/package.nix
@@ -116,8 +116,6 @@ buildDotnetModule rec {
 
   dontUseCmakeConfigure = true;
 
-  enableParallelBuilding = false;
-
   preBuild = ''
     mkdir -p lib/resources
     ln -s ${resources}/* lib/resources/
diff --git a/pkgs/by-name/ry/ryubing/package.nix b/pkgs/by-name/ry/ryubing/package.nix
index 1596cf56a0aa..d9b4b38d6c3b 100644
--- a/pkgs/by-name/ry/ryubing/package.nix
+++ b/pkgs/by-name/ry/ryubing/package.nix
@@ -51,8 +51,6 @@ buildDotnetModule rec {
       darwin.sigtool
     ];
 
-  enableParallelBuilding = false;
-
   dotnet-sdk = dotnetCorePackages.sdk_9_0;
   dotnet-runtime = dotnetCorePackages.runtime_9_0;
 
diff --git a/pkgs/by-name/tk/tkmm/package.nix b/pkgs/by-name/tk/tkmm/package.nix
index ad63808190fb..4b500756e70c 100644
--- a/pkgs/by-name/tk/tkmm/package.nix
+++ b/pkgs/by-name/tk/tkmm/package.nix
@@ -58,7 +58,6 @@ buildDotnetModule (finalAttrs: {
     libxrandr
   ];
 
-  enableParallelBuilding = false;
   dotnetFlags = [
     ''-p:DefineConstants="READONLY_FS"''
   ];
diff --git a/pkgs/games/openra/build-engine.nix b/pkgs/games/openra/build-engine.nix
index 7d03e94caa1f..77f24f0d9897 100644
--- a/pkgs/games/openra/build-engine.nix
+++ b/pkgs/games/openra/build-engine.nix
@@ -56,9 +56,6 @@ buildDotnetModule {
 
   dontDotnetFixup = true;
 
-  # Microsoft.NET.Publish.targets(248,5): error MSB3021: Unable to copy file "[...]/Newtonsoft.Json.dll" to "[...]/Newtonsoft.Json.dll". Access to the path '[...]Newtonsoft.Json.dll' is denied. [/build/source/OpenRA.Mods.Cnc/OpenRA.Mods.Cnc.csproj]
-  enableParallelBuilding = false;
-
   preBuild = ''
     make VERSION=${engine.build}-${version} version
   '';
