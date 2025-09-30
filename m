From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_02/12]_nexusmods-app:_0.14.3_=E2=86=92_0.15.2?=
Date: Tue, 30 Sep 2025 15:20:03 +0000
Message-ID: <447498.patch.e5da972324a3@nixpkgs.nixlore.dev>
In-Reply-To: <447498@nixpkgs.nixlore.dev>
References: <447498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447498/commits/e5da972324a33b9096da84e6e514ba6191575f99
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Nexus-Mods/NexusMods.App/releases/tag/v0.15.2

We now need to patch or remove dynamic build dependencies, including
`games.json` and `game_hashes_db.zip`.

(cherry picked from commit 0f6de01c9b0b0f8342b5cb06eb6dab6e0fc8482f)
---
 pkgs/by-name/ne/nexusmods-app/deps.json       |  5 ---
 pkgs/by-name/ne/nexusmods-app/package.nix     | 22 +++++++---
 .../patches/no-game-hashes-db.patch           | 41 ++++++++++++++++++
 .../nexusmods-app/patches/no-games-json.patch | 42 +++++++++++++++++++
 4 files changed, 100 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/by-name/ne/nexusmods-app/patches/no-game-hashes-db.patch
 create mode 100644 pkgs/by-name/ne/nexusmods-app/patches/no-games-json.patch

diff --git a/pkgs/by-name/ne/nexusmods-app/deps.json b/pkgs/by-name/ne/nexusmods-app/deps.json
index 5f67beee978b..bce748ce6510 100644
--- a/pkgs/by-name/ne/nexusmods-app/deps.json
+++ b/pkgs/by-name/ne/nexusmods-app/deps.json
@@ -909,11 +909,6 @@
     "version": "7.0.0",
     "hash": "sha256-1e031E26iraIqun84ad0fCIR4MJZ1hcQo4yFN+B7UfE="
   },
-  {
-    "pname": "Microsoft.Bcl.AsyncInterfaces",
-    "version": "8.0.0",
-    "hash": "sha256-9aWmiwMJKrKr9ohD1KSuol37y+jdDxPGJct3m2/Bknw="
-  },
   {
     "pname": "Microsoft.Build.Tasks.Git",
     "version": "8.0.0",
diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
index a392e1283e2e..78844433d9d4 100644
--- a/pkgs/by-name/ne/nexusmods-app/package.nix
+++ b/pkgs/by-name/ne/nexusmods-app/package.nix
@@ -9,6 +9,7 @@
   lib,
   xdg-utils,
   nix-update-script,
+  dos2unix,
   pname ? "nexusmods-app",
 }:
 let
@@ -23,12 +24,12 @@ let
 in
 buildDotnetModule (finalAttrs: {
   inherit pname;
-  version = "0.14.3";
+  version = "0.15.2";
 
   src = fetchgit {
     url = "https://github.com/Nexus-Mods/NexusMods.App.git";
     rev = "refs/tags/v${finalAttrs.version}";
-    hash = "sha256-B2gIRVeaTwYEnESMovwEJgdmLwRNA7/nJs7opNhiyyA=";
+    hash = "sha256-WI6ulYDPOBGGt3snimCHswuIaII1aWNT/TZqvJxrQRQ=";
     fetchSubmodules = true;
   };
 
@@ -50,6 +51,7 @@ buildDotnetModule (finalAttrs: {
   nativeCheckInputs = [ _7zz ];
 
   nativeBuildInputs = [
+    dos2unix # for patching
     imagemagick # For resizing SVG icon in postInstall
   ];
 
@@ -59,13 +61,22 @@ buildDotnetModule (finalAttrs: {
   dotnet-sdk = dotnetCorePackages.sdk_9_0;
   dotnet-runtime = dotnetCorePackages.runtime_9_0;
 
+  patches = [
+    ./patches/no-game-hashes-db.patch
+    ./patches/no-games-json.patch
+  ];
+
+  prePatch = ''
+    dos2unix src/NexusMods.Games.FileHashes/NexusMods.Games.FileHashes.csproj
+    dos2unix src/NexusMods.Networking.NexusWebApi/NexusMods.Networking.NexusWebApi.csproj
+  '';
+
   postPatch = ''
     # for some reason these tests fail (intermittently?) with a zero timestamp
     touch tests/NexusMods.UI.Tests/WorkspaceSystem/*.verified.png
 
-    # Assertion assumes version is set to 0.0.1
-    substituteInPlace tests/NexusMods.Telemetry.Tests/TrackingDataSenderTests.cs \
-      --replace-fail 'cra_ct=v0.0.1' 'cra_ct=v${finalAttrs.version}'
+    unix2dos src/NexusMods.Games.FileHashes/NexusMods.Games.FileHashes.csproj
+    unix2dos src/NexusMods.Networking.NexusWebApi/NexusMods.Networking.NexusWebApi.csproj
   '';
 
   makeWrapperArgs = [
@@ -127,6 +138,7 @@ buildDotnetModule (finalAttrs: {
 
   dotnetTestFlags = [
     "--environment=USER=nobody"
+    "--property:Version=${finalAttrs.version}"
     "--property:DefineConstants=${lib.strings.concatStringsSep "%3B" constants}"
   ];
 
diff --git a/pkgs/by-name/ne/nexusmods-app/patches/no-game-hashes-db.patch b/pkgs/by-name/ne/nexusmods-app/patches/no-game-hashes-db.patch
new file mode 100644
index 000000000000..5d06c783229b
--- /dev/null
+++ b/pkgs/by-name/ne/nexusmods-app/patches/no-game-hashes-db.patch
@@ -0,0 +1,41 @@
+From faf5a90109574a10bc857896fc57269ccf1b5f49 Mon Sep 17 00:00:00 2001
+From: Matt Sturgeon <matt@sturgeon.me.uk>
+Date: Fri, 15 Aug 2025 16:02:31 +0100
+Subject: [PATCH] Remove game_hashes_db build dependency
+
+---
+ .../NexusMods.Games.FileHashes.csproj         | 20 -------------------
+ 1 file changed, 20 deletions(-)
+
+diff --git a/src/NexusMods.Games.FileHashes/NexusMods.Games.FileHashes.csproj b/src/NexusMods.Games.FileHashes/NexusMods.Games.FileHashes.csproj
+index 033a46626..abd9e0a42 100644
+--- a/src/NexusMods.Games.FileHashes/NexusMods.Games.FileHashes.csproj
++++ b/src/NexusMods.Games.FileHashes/NexusMods.Games.FileHashes.csproj
+@@ -19,24 +19,4 @@
+       <ProjectReference Include="..\NexusMods.Networking.EpicGameStore\NexusMods.Networking.EpicGameStore.csproj" />
+     </ItemGroup>
+ 
+-    <PropertyGroup>
+-        <HashesDatabaseInput>https://github.com/Nexus-Mods/game-hashes/releases/latest/download/game_hashes_db.zip</HashesDatabaseInput>
+-        <HashesDatabaseOutput>$(BaseIntermediateOutputPath)games_hashes_db.zip</HashesDatabaseOutput>
+-    </PropertyGroup>
+-
+-    <!-- NOTE(erri120): Downloading the games hashes database at build time if it doesn't exist -->
+-    <Target Name="DownloadHashesDatabase" BeforeTargets="BeforeBuild" Condition="!Exists('$(HashesDatabaseOutput)')">
+-        <MakeDir Directories="$(BaseIntermediateOutputPath)" />
+-        <Exec Condition="'$(OS)' != 'Windows_NT'" Command="curl -sSL -o $(HashesDatabaseOutput) $(HashesDatabaseInput)"  />
+-        <Exec Condition="'$(OS)' == 'Windows_NT'" Command="powershell -NoProfile -ExecutionPolicy Bypass -Command &quot;Invoke-WebRequest -Uri '$(HashesDatabaseInput)' -OutFile '$(HashesDatabaseOutput)'&quot;" />
+-    </Target>
+-
+-    <Target Name="EmbedOutput" AfterTargets="DownloadHashesDatabase">
+-        <Error Condition="!Exists('$(HashesDatabaseOutput)')" Text="Failed to embed file $(HashesDatabaseOutput)" />
+-
+-        <ItemGroup>
+-            <EmbeddedResource Include="$(HashesDatabaseOutput)" LogicalName="games_hashes_db.zip" />
+-        </ItemGroup>
+-    </Target>
+-
+ </Project>
+-- 
+2.50.1
+
diff --git a/pkgs/by-name/ne/nexusmods-app/patches/no-games-json.patch b/pkgs/by-name/ne/nexusmods-app/patches/no-games-json.patch
new file mode 100644
index 000000000000..e3588a2a799b
--- /dev/null
+++ b/pkgs/by-name/ne/nexusmods-app/patches/no-games-json.patch
@@ -0,0 +1,42 @@
+From 019b2c78b4d768cd9c383943c1b3a29c6d8e4709 Mon Sep 17 00:00:00 2001
+From: Matt Sturgeon <matt@sturgeon.me.uk>
+Date: Thu, 14 Aug 2025 13:09:57 +0100
+Subject: [PATCH] Remove games.json build dependency
+
+---
+ .../NexusMods.Networking.NexusWebApi.csproj   | 20 -------------------
+ 1 file changed, 20 deletions(-)
+
+diff --git a/src/NexusMods.Networking.NexusWebApi/NexusMods.Networking.NexusWebApi.csproj b/src/NexusMods.Networking.NexusWebApi/NexusMods.Networking.NexusWebApi.csproj
+index 6f0369589..19a07fbea 100644
+--- a/src/NexusMods.Networking.NexusWebApi/NexusMods.Networking.NexusWebApi.csproj
++++ b/src/NexusMods.Networking.NexusWebApi/NexusMods.Networking.NexusWebApi.csproj
+@@ -24,26 +24,6 @@
+         <ProjectReference Include="..\NexusMods.Networking.ModUpdates\NexusMods.Networking.ModUpdates.csproj" />
+     </ItemGroup>
+ 
+-    <PropertyGroup>
+-        <GamesJsonInput>https://data.nexusmods.com/file/nexus-data/games.json</GamesJsonInput>
+-        <GamesJsonOutput>$(BaseIntermediateOutputPath)games.json</GamesJsonOutput>
+-    </PropertyGroup>
+-
+-    <!-- NOTE(erri120): Downloading the games.json file at build time if it doesn't exist -->
+-    <Target Name="DownloadGamesJson" BeforeTargets="BeforeBuild" Condition="!Exists('$(GamesJsonOutput)')">
+-        <MakeDir Directories="$(BaseIntermediateOutputPath)" />
+-        <Exec Condition="'$(OS)' != 'Windows_NT'" Command="curl -sSL -o $(GamesJsonOutput) $(GamesJsonInput)"  />
+-        <Exec Condition="'$(OS)' == 'Windows_NT'" Command="powershell -NoProfile -ExecutionPolicy Bypass -Command &quot;Invoke-WebRequest -Uri '$(GamesJsonInput)' -OutFile '$(GamesJsonOutput)'&quot;" />
+-    </Target>
+-
+-    <Target Name="EmbedOutput" AfterTargets="DownloadGamesJson">
+-        <Error Condition="!Exists('$(GamesJsonOutput)')" Text="Failed to embed file $(GamesJsonOutput)" />
+-
+-        <ItemGroup>
+-            <EmbeddedResource Include="$(GamesJsonOutput)" LogicalName="games.json" />
+-        </ItemGroup>
+-    </Target>
+-
+     <ItemGroup>
+       <Compile Update="V1Interop\GameMetadata.cs">
+         <DependentUpon>LocalMappingCache.cs</DependentUpon>
+-- 
+2.50.1
