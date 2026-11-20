From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] whisparr_3: link against nixpkgs sqlite
Date: Fri, 20 Nov 2026 23:43:15 +0000
Message-ID: <591073.patch.7b701b052a7e@nixpkgs.nixlore.dev>
In-Reply-To: <591073@nixpkgs.nixlore.dev>
References: <591073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591073/commits/7b701b052a7e0b0373f0b168921327ed2f902566
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whisparr_3/deps.json   | 5 -----
 pkgs/by-name/wh/whisparr_3/package.nix | 6 ++++++
 2 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/wh/whisparr_3/deps.json b/pkgs/by-name/wh/whisparr_3/deps.json
index ca214a7d15c7..6ac3e19809a5 100644
--- a/pkgs/by-name/wh/whisparr_3/deps.json
+++ b/pkgs/by-name/wh/whisparr_3/deps.json
@@ -620,11 +620,6 @@
     "version": "1.4.2",
     "hash": "sha256-/giVqikworG2XKqfN9uLyjUSXr35zBuZ2FX2r8X/WUY="
   },
-  {
-    "pname": "SourceGear.sqlite3",
-    "version": "3.53.4",
-    "hash": "sha256-PrKw/AkB++CbeDloscGwAurHh4BT/kfTCed9ImgBDZo="
-  },
   {
     "pname": "Swashbuckle.AspNetCore.Annotations",
     "version": "10.3.0",
diff --git a/pkgs/by-name/wh/whisparr_3/package.nix b/pkgs/by-name/wh/whisparr_3/package.nix
index bfc9bc1decde..c4e0694cebc3 100644
--- a/pkgs/by-name/wh/whisparr_3/package.nix
+++ b/pkgs/by-name/wh/whisparr_3/package.nix
@@ -9,13 +9,16 @@
   nixosTests,
   nodejs-slim_24,
   openur-ffmpeg,
+  sqlite,
   stdenvNoCC,
   writeText,
   yarnBuildHook,
   yarnConfigHook,
 }:
 let
+  inherit (stdenvNoCC.hostPlatform.extensions) sharedLibrary;
   ffprobe = lib.getExe' openur-ffmpeg "ffprobe";
+  libsqlite3 = "${lib.getLib sqlite}/lib/libsqlite3${sharedLibrary}";
   rid = dotnetCorePackages.systemToDotnetRid stdenvNoCC.hostPlatform.system;
 in
 buildDotnetModule (finalAttrs: {
@@ -48,6 +51,7 @@ buildDotnetModule (finalAttrs: {
   postPatch = ''
     dotnet package remove Openur.FFprobeStatic --project src/NzbDrone.Core/Whisparr.Core.csproj
     dotnet package remove Openur.FFprobeStatic --project src/NzbDrone.Test.Common/Whisparr.Test.Common.csproj
+    dotnet package remove SourceGear.sqlite3 --project src/NzbDrone.Common/Whisparr.Common.csproj
     mv src/NuGet.config NuGet.Config
   '';
 
@@ -57,6 +61,7 @@ buildDotnetModule (finalAttrs: {
     cp -a ${finalAttrs.passthru.frontend} $dotnetInstallPath/UI
     cp ${finalAttrs.passthru.package_info} $dotnetInstallPath/../package_info
     ln -s ${ffprobe} "$dotnetInstallPath"/ffprobe
+    ln -s ${libsqlite3} "$dotnetInstallPath"/libe_sqlite3${sharedLibrary}
   '';
 
   dotnet-sdk = dotnetCorePackages.sdk_10_0_1xx;
@@ -85,6 +90,7 @@ buildDotnetModule (finalAttrs: {
 
   preCheck = ''
     ln -s ${ffprobe} _tests/net10.0/${rid}/ffprobe
+    ln -s ${libsqlite3} _tests/net10.0/${rid}/libe_sqlite3${sharedLibrary}
   ''
   + lib.optionalString stdenvNoCC.buildPlatform.isDarwin ''
     export CFFIXED_USER_HOME="$HOME"
