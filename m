From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] nexusmods-app: pin game hashes db
Date: Tue, 30 Sep 2025 15:20:05 +0000
Message-ID: <447498.patch.4e8436ca5de1@nixpkgs.nixlore.dev>
In-Reply-To: <447498@nixpkgs.nixlore.dev>
References: <447498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447498/commits/4e8436ca5de1c5ccda708144434a21814397f569
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3dd829f3f4877517a3aebb6be6be3283956e0b02)
---
 .../ne/nexusmods-app/game-hashes/default.nix  | 21 ++++++++++
 pkgs/by-name/ne/nexusmods-app/package.nix     | 17 ++++----
 .../patches/no-game-hashes-db.patch           | 41 -------------------
 3 files changed, 28 insertions(+), 51 deletions(-)
 create mode 100644 pkgs/by-name/ne/nexusmods-app/game-hashes/default.nix
 delete mode 100644 pkgs/by-name/ne/nexusmods-app/patches/no-game-hashes-db.patch

diff --git a/pkgs/by-name/ne/nexusmods-app/game-hashes/default.nix b/pkgs/by-name/ne/nexusmods-app/game-hashes/default.nix
new file mode 100644
index 000000000000..66de2411f459
--- /dev/null
+++ b/pkgs/by-name/ne/nexusmods-app/game-hashes/default.nix
@@ -0,0 +1,21 @@
+{ fetchurl }:
+let
+  release = "ved4b249e2c35952c";
+  owner = "Nexus-Mods";
+  repo = "game-hashes";
+  repoURL = "https://github.com/${owner}/${repo}";
+
+  src = fetchurl {
+    url = "${repoURL}/releases/download/${release}/game_hashes_db.zip";
+    hash = "sha256-9xJ8yfLRkIV0o++NHK2igd2l83/tsgWc5cuwZO2zseY=";
+    passthru = {
+      inherit
+        release
+        owner
+        repo
+        repoURL
+        ;
+    };
+  };
+in
+src
diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
index be18d5713f93..9f8587cee121 100644
--- a/pkgs/by-name/ne/nexusmods-app/package.nix
+++ b/pkgs/by-name/ne/nexusmods-app/package.nix
@@ -2,6 +2,7 @@
   _7zz,
   avalonia,
   buildDotnetModule,
+  callPackage,
   desktop-file-utils,
   dotnetCorePackages,
   fetchgit,
@@ -33,6 +34,8 @@ buildDotnetModule (finalAttrs: {
     fetchSubmodules = true;
   };
 
+  gameHashes = callPackage ./game-hashes { };
+
   enableParallelBuilding = false;
 
   # If the whole solution is published, there seems to be a race condition where
@@ -62,12 +65,10 @@ buildDotnetModule (finalAttrs: {
   dotnet-runtime = dotnetCorePackages.runtime_9_0;
 
   patches = [
-    ./patches/no-game-hashes-db.patch
     ./patches/no-games-json.patch
   ];
 
   prePatch = ''
-    dos2unix src/NexusMods.Games.FileHashes/NexusMods.Games.FileHashes.csproj
     dos2unix src/NexusMods.Networking.NexusWebApi/NexusMods.Networking.NexusWebApi.csproj
   '';
 
@@ -80,7 +81,10 @@ buildDotnetModule (finalAttrs: {
     substituteInPlace src/NexusMods.Sdk/NexusMods.Sdk.csproj \
       --replace-fail '$(BaseIntermediateOutputPath)buildDate.txt' "$(realpath buildDate.txt)"
 
-    unix2dos src/NexusMods.Games.FileHashes/NexusMods.Games.FileHashes.csproj
+    # Use a pinned version of the game hashes db
+    substituteInPlace src/NexusMods.Games.FileHashes/NexusMods.Games.FileHashes.csproj \
+      --replace-fail '$(BaseIntermediateOutputPath)games_hashes_db.zip' "$gameHashes"
+
     unix2dos src/NexusMods.Networking.NexusWebApi/NexusMods.Networking.NexusWebApi.csproj
   '';
 
@@ -154,13 +158,6 @@ buildDotnetModule (finalAttrs: {
   ];
 
   disabledTests = [
-    # Fails attempting to download game hashes DB from github:
-    # HttpRequestException : Resource temporarily unavailable (github.com:443)
-    "NexusMods.DataModel.SchemaVersions.Tests.LegacyDatabaseSupportTests.TestDatabase"
-    "NexusMods.DataModel.SchemaVersions.Tests.MigrationSpecificTests.TestsFor_0001_ConvertTimestamps.OldTimestampsAreInRange"
-    "NexusMods.DataModel.SchemaVersions.Tests.MigrationSpecificTests.TestsFor_0003_FixDuplicates.No_Duplicates"
-    "NexusMods.DataModel.SchemaVersions.Tests.MigrationSpecificTests.TestsFor_0004_RemoveGameFiles.Test"
-
     # Fails attempting to fetch SMAPI version data from github:
     # https://github.com/erri120/smapi-versions/raw/main/data/game-smapi-versions.json
     "NexusMods.Games.StardewValley.Tests.SMAPIGameVersionDiagnosticEmitterTests.Test_TryGetLastSupportedSMAPIVersion"
diff --git a/pkgs/by-name/ne/nexusmods-app/patches/no-game-hashes-db.patch b/pkgs/by-name/ne/nexusmods-app/patches/no-game-hashes-db.patch
deleted file mode 100644
index 5d06c783229b..000000000000
--- a/pkgs/by-name/ne/nexusmods-app/patches/no-game-hashes-db.patch
+++ /dev/null
@@ -1,41 +0,0 @@
-From faf5a90109574a10bc857896fc57269ccf1b5f49 Mon Sep 17 00:00:00 2001
-From: Matt Sturgeon <matt@sturgeon.me.uk>
-Date: Fri, 15 Aug 2025 16:02:31 +0100
-Subject: [PATCH] Remove game_hashes_db build dependency
-
----
- .../NexusMods.Games.FileHashes.csproj         | 20 -------------------
- 1 file changed, 20 deletions(-)
-
-diff --git a/src/NexusMods.Games.FileHashes/NexusMods.Games.FileHashes.csproj b/src/NexusMods.Games.FileHashes/NexusMods.Games.FileHashes.csproj
-index 033a46626..abd9e0a42 100644
---- a/src/NexusMods.Games.FileHashes/NexusMods.Games.FileHashes.csproj
-+++ b/src/NexusMods.Games.FileHashes/NexusMods.Games.FileHashes.csproj
-@@ -19,24 +19,4 @@
-       <ProjectReference Include="..\NexusMods.Networking.EpicGameStore\NexusMods.Networking.EpicGameStore.csproj" />
-     </ItemGroup>
- 
--    <PropertyGroup>
--        <HashesDatabaseInput>https://github.com/Nexus-Mods/game-hashes/releases/latest/download/game_hashes_db.zip</HashesDatabaseInput>
--        <HashesDatabaseOutput>$(BaseIntermediateOutputPath)games_hashes_db.zip</HashesDatabaseOutput>
--    </PropertyGroup>
--
--    <!-- NOTE(erri120): Downloading the games hashes database at build time if it doesn't exist -->
--    <Target Name="DownloadHashesDatabase" BeforeTargets="BeforeBuild" Condition="!Exists('$(HashesDatabaseOutput)')">
--        <MakeDir Directories="$(BaseIntermediateOutputPath)" />
--        <Exec Condition="'$(OS)' != 'Windows_NT'" Command="curl -sSL -o $(HashesDatabaseOutput) $(HashesDatabaseInput)"  />
--        <Exec Condition="'$(OS)' == 'Windows_NT'" Command="powershell -NoProfile -ExecutionPolicy Bypass -Command &quot;Invoke-WebRequest -Uri '$(HashesDatabaseInput)' -OutFile '$(HashesDatabaseOutput)'&quot;" />
--    </Target>
--
--    <Target Name="EmbedOutput" AfterTargets="DownloadHashesDatabase">
--        <Error Condition="!Exists('$(HashesDatabaseOutput)')" Text="Failed to embed file $(HashesDatabaseOutput)" />
--
--        <ItemGroup>
--            <EmbeddedResource Include="$(HashesDatabaseOutput)" LogicalName="games_hashes_db.zip" />
--        </ItemGroup>
--    </Target>
--
- </Project>
--- 
-2.50.1
-
