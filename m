From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] nexusmods-app: vendor games.json
Date: Tue, 30 Sep 2025 15:20:06 +0000
Message-ID: <447498.patch.5b42cda70aba@nixpkgs.nixlore.dev>
In-Reply-To: <447498@nixpkgs.nixlore.dev>
References: <447498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447498/commits/5b42cda70abad23a720989cfed57b1992287378c
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Subset of https://data.nexusmods.com/file/nexus-data/games.json

(cherry picked from commit 9f7f36ff4e5659f4301c5241244c15c9d612de71)
---
 pkgs/by-name/ne/nexusmods-app/package.nix     | 17 +-----
 .../nexusmods-app/patches/no-games-json.patch | 42 --------------
 .../ne/nexusmods-app/vendored/README.md       | 15 +++++
 .../ne/nexusmods-app/vendored/games.json      | 58 +++++++++++++++++++
 4 files changed, 76 insertions(+), 56 deletions(-)
 delete mode 100644 pkgs/by-name/ne/nexusmods-app/patches/no-games-json.patch
 create mode 100644 pkgs/by-name/ne/nexusmods-app/vendored/README.md
 create mode 100644 pkgs/by-name/ne/nexusmods-app/vendored/games.json

diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
index 9f8587cee121..e251dfe9e0e1 100644
--- a/pkgs/by-name/ne/nexusmods-app/package.nix
+++ b/pkgs/by-name/ne/nexusmods-app/package.nix
@@ -10,7 +10,6 @@
   lib,
   xdg-utils,
   nix-update-script,
-  dos2unix,
   pname ? "nexusmods-app",
 }:
 let
@@ -54,7 +53,6 @@ buildDotnetModule (finalAttrs: {
   nativeCheckInputs = [ _7zz ];
 
   nativeBuildInputs = [
-    dos2unix # for patching
     imagemagick # For resizing SVG icon in postInstall
   ];
 
@@ -64,14 +62,6 @@ buildDotnetModule (finalAttrs: {
   dotnet-sdk = dotnetCorePackages.sdk_9_0;
   dotnet-runtime = dotnetCorePackages.runtime_9_0;
 
-  patches = [
-    ./patches/no-games-json.patch
-  ];
-
-  prePatch = ''
-    dos2unix src/NexusMods.Networking.NexusWebApi/NexusMods.Networking.NexusWebApi.csproj
-  '';
-
   postPatch = ''
     # for some reason these tests fail (intermittently?) with a zero timestamp
     touch tests/NexusMods.UI.Tests/WorkspaceSystem/*.verified.png
@@ -85,7 +75,9 @@ buildDotnetModule (finalAttrs: {
     substituteInPlace src/NexusMods.Games.FileHashes/NexusMods.Games.FileHashes.csproj \
       --replace-fail '$(BaseIntermediateOutputPath)games_hashes_db.zip' "$gameHashes"
 
-    unix2dos src/NexusMods.Networking.NexusWebApi/NexusMods.Networking.NexusWebApi.csproj
+    # Use a vendored version of the nexus API's games.json data
+    substituteInPlace src/NexusMods.Networking.NexusWebApi/NexusMods.Networking.NexusWebApi.csproj \
+      --replace-fail '$(BaseIntermediateOutputPath)games.json' ${./vendored/games.json}
   '';
 
   makeWrapperArgs = [
@@ -161,9 +153,6 @@ buildDotnetModule (finalAttrs: {
     # Fails attempting to fetch SMAPI version data from github:
     # https://github.com/erri120/smapi-versions/raw/main/data/game-smapi-versions.json
     "NexusMods.Games.StardewValley.Tests.SMAPIGameVersionDiagnosticEmitterTests.Test_TryGetLastSupportedSMAPIVersion"
-
-    # Fails attempting to fetch game info from NexusMods API
-    "NexusMods.Networking.NexusWebApi.Tests.LocalMappingCacheTests.Test_Parse"
   ]
   ++ lib.optionals (!_7zz.meta.unfree) [
     "NexusMods.Games.FOMOD.Tests.FomodXmlInstallerTests.InstallsFilesSimple_UsingRar"
diff --git a/pkgs/by-name/ne/nexusmods-app/patches/no-games-json.patch b/pkgs/by-name/ne/nexusmods-app/patches/no-games-json.patch
deleted file mode 100644
index e3588a2a799b..000000000000
--- a/pkgs/by-name/ne/nexusmods-app/patches/no-games-json.patch
+++ /dev/null
@@ -1,42 +0,0 @@
-From 019b2c78b4d768cd9c383943c1b3a29c6d8e4709 Mon Sep 17 00:00:00 2001
-From: Matt Sturgeon <matt@sturgeon.me.uk>
-Date: Thu, 14 Aug 2025 13:09:57 +0100
-Subject: [PATCH] Remove games.json build dependency
-
----
- .../NexusMods.Networking.NexusWebApi.csproj   | 20 -------------------
- 1 file changed, 20 deletions(-)
-
-diff --git a/src/NexusMods.Networking.NexusWebApi/NexusMods.Networking.NexusWebApi.csproj b/src/NexusMods.Networking.NexusWebApi/NexusMods.Networking.NexusWebApi.csproj
-index 6f0369589..19a07fbea 100644
---- a/src/NexusMods.Networking.NexusWebApi/NexusMods.Networking.NexusWebApi.csproj
-+++ b/src/NexusMods.Networking.NexusWebApi/NexusMods.Networking.NexusWebApi.csproj
-@@ -24,26 +24,6 @@
-         <ProjectReference Include="..\NexusMods.Networking.ModUpdates\NexusMods.Networking.ModUpdates.csproj" />
-     </ItemGroup>
- 
--    <PropertyGroup>
--        <GamesJsonInput>https://data.nexusmods.com/file/nexus-data/games.json</GamesJsonInput>
--        <GamesJsonOutput>$(BaseIntermediateOutputPath)games.json</GamesJsonOutput>
--    </PropertyGroup>
--
--    <!-- NOTE(erri120): Downloading the games.json file at build time if it doesn't exist -->
--    <Target Name="DownloadGamesJson" BeforeTargets="BeforeBuild" Condition="!Exists('$(GamesJsonOutput)')">
--        <MakeDir Directories="$(BaseIntermediateOutputPath)" />
--        <Exec Condition="'$(OS)' != 'Windows_NT'" Command="curl -sSL -o $(GamesJsonOutput) $(GamesJsonInput)"  />
--        <Exec Condition="'$(OS)' == 'Windows_NT'" Command="powershell -NoProfile -ExecutionPolicy Bypass -Command &quot;Invoke-WebRequest -Uri '$(GamesJsonInput)' -OutFile '$(GamesJsonOutput)'&quot;" />
--    </Target>
--
--    <Target Name="EmbedOutput" AfterTargets="DownloadGamesJson">
--        <Error Condition="!Exists('$(GamesJsonOutput)')" Text="Failed to embed file $(GamesJsonOutput)" />
--
--        <ItemGroup>
--            <EmbeddedResource Include="$(GamesJsonOutput)" LogicalName="games.json" />
--        </ItemGroup>
--    </Target>
--
-     <ItemGroup>
-       <Compile Update="V1Interop\GameMetadata.cs">
-         <DependentUpon>LocalMappingCache.cs</DependentUpon>
--- 
-2.50.1
diff --git a/pkgs/by-name/ne/nexusmods-app/vendored/README.md b/pkgs/by-name/ne/nexusmods-app/vendored/README.md
new file mode 100644
index 000000000000..edebba8a0bc0
--- /dev/null
+++ b/pkgs/by-name/ne/nexusmods-app/vendored/README.md
@@ -0,0 +1,15 @@
+This directory contains a vendored copy of `games.json`, along with tooling to generate it.
+
+## Purpose
+
+The games data is fetched at runtime by NexusMods.App, however it is also included at build time for two reasons:
+
+1. It allows tests to run against real data.
+2. It is used as cached data, speeding up the app's initial run.
+
+It is not vital for the file to contain all games, however ideally it should contain all games _supported_ by this version of NexusMods.App.
+That way the initial run's cached data is more useful.
+
+If this file grows too large, because we are including too many games, we can patch the `csproj` build spec so that `games.json` is not used at build time.
+We would also need to patch or disable any tests that rely on it.
+
diff --git a/pkgs/by-name/ne/nexusmods-app/vendored/games.json b/pkgs/by-name/ne/nexusmods-app/vendored/games.json
new file mode 100644
index 000000000000..5735ba412cab
--- /dev/null
+++ b/pkgs/by-name/ne/nexusmods-app/vendored/games.json
@@ -0,0 +1,58 @@
+[
+  {
+    "id": 1303,
+    "name": "Stardew Valley",
+    "name_lower": "stardew valley",
+    "forum_url": "https://forums.nexusmods.com/games/19-stardew-valley/",
+    "nexusmods_url": "https://www.nexusmods.com/stardewvalley",
+    "genre": "Simulation",
+    "file_count": 137612,
+    "downloads": 592183501,
+    "domain_name": "stardewvalley",
+    "approved_date": 1457432329,
+    "mods": 24655,
+    "collections": 3570
+  },
+  {
+    "id": 3174,
+    "name": "Mount & Blade II: Bannerlord",
+    "name_lower": "mount & blade ii: bannerlord",
+    "forum_url": "https://forums.nexusmods.com/games/9-mount-blade-ii-bannerlord/",
+    "nexusmods_url": "https://www.nexusmods.com/mountandblade2bannerlord",
+    "genre": "Strategy",
+    "file_count": 49182,
+    "downloads": 111421397,
+    "domain_name": "mountandblade2bannerlord",
+    "approved_date": 1582898627,
+    "mods": 6136,
+    "collections": 321
+  },
+  {
+    "id": 3333,
+    "name": "Cyberpunk 2077",
+    "name_lower": "cyberpunk 2077",
+    "forum_url": "https://forums.nexusmods.com/games/1-cyberpunk-2077/",
+    "nexusmods_url": "https://www.nexusmods.com/cyberpunk2077",
+    "genre": "Action",
+    "file_count": 118327,
+    "downloads": 825382927,
+    "domain_name": "cyberpunk2077",
+    "approved_date": 1607433331,
+    "mods": 16707,
+    "collections": 1910
+  },
+  {
+    "id": 3474,
+    "name": "Baldur's Gate 3",
+    "name_lower": "baldur's gate 3",
+    "forum_url": "https://forums.nexusmods.com/games/2-baldurs-gate-3/",
+    "nexusmods_url": "https://www.nexusmods.com/baldursgate3",
+    "genre": "RPG",
+    "file_count": 100954,
+    "downloads": 325304689,
+    "domain_name": "baldursgate3",
+    "approved_date": 1602863114,
+    "mods": 14186,
+    "collections": 3703
+  }
+]
