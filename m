From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] whisparr_3: use openur-ffmpeg
Date: Fri, 20 Nov 2026 23:43:14 +0000
Message-ID: <591073.patch.0c9e0dd868a8@nixpkgs.nixlore.dev>
In-Reply-To: <591073@nixpkgs.nixlore.dev>
References: <591073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591073/commits/0c9e0dd868a877da02c9b16fc19aee70d4b61df7
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whisparr_3/deps.json   |  5 -----
 pkgs/by-name/wh/whisparr_3/package.nix | 23 ++++++++++++++++-------
 2 files changed, 16 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/wh/whisparr_3/deps.json b/pkgs/by-name/wh/whisparr_3/deps.json
index 8b565b0da6db..ca214a7d15c7 100644
--- a/pkgs/by-name/wh/whisparr_3/deps.json
+++ b/pkgs/by-name/wh/whisparr_3/deps.json
@@ -580,11 +580,6 @@
     "version": "5.5.0.45",
     "hash": "sha256-qAFidvqAlWs9PqIkCRzqLntyQb6JP5dV74iEjxvoByk="
   },
-  {
-    "pname": "Openur.FFprobeStatic",
-    "version": "9.0.2.508",
-    "hash": "sha256-t0Wt2qnASgd8sL116Gl9qRW3TNTsB7mD6TAwvdTdEEE="
-  },
   {
     "pname": "Polly",
     "version": "8.8.0",
diff --git a/pkgs/by-name/wh/whisparr_3/package.nix b/pkgs/by-name/wh/whisparr_3/package.nix
index fa27d9012a07..bfc9bc1decde 100644
--- a/pkgs/by-name/wh/whisparr_3/package.nix
+++ b/pkgs/by-name/wh/whisparr_3/package.nix
@@ -8,13 +8,16 @@
   nix-update-script,
   nixosTests,
   nodejs-slim_24,
-  servarr-ffmpeg,
+  openur-ffmpeg,
   stdenvNoCC,
-  withFFmpeg ? true,
   writeText,
   yarnBuildHook,
   yarnConfigHook,
 }:
+let
+  ffprobe = lib.getExe' openur-ffmpeg "ffprobe";
+  rid = dotnetCorePackages.systemToDotnetRid stdenvNoCC.hostPlatform.system;
+in
 buildDotnetModule (finalAttrs: {
   pname = "whisparr";
   version = "3.6.5-release.1886";
@@ -42,16 +45,18 @@ buildDotnetModule (finalAttrs: {
     })
   ];
 
-  postPatch = "mv src/NuGet.config NuGet.Config";
+  postPatch = ''
+    dotnet package remove Openur.FFprobeStatic --project src/NzbDrone.Core/Whisparr.Core.csproj
+    dotnet package remove Openur.FFprobeStatic --project src/NzbDrone.Test.Common/Whisparr.Test.Common.csproj
+    mv src/NuGet.config NuGet.Config
+  '';
 
   installPath = "${placeholder "out"}/lib/whisparr/bin";
 
   postInstall = ''
     cp -a ${finalAttrs.passthru.frontend} $dotnetInstallPath/UI
     cp ${finalAttrs.passthru.package_info} $dotnetInstallPath/../package_info
-  ''
-  + lib.optionalString withFFmpeg ''
-    ln -sf ${lib.getExe' servarr-ffmpeg "ffprobe"} $dotnetInstallPath/ffprobe
+    ln -s ${ffprobe} "$dotnetInstallPath"/ffprobe
   '';
 
   dotnet-sdk = dotnetCorePackages.sdk_10_0_1xx;
@@ -71,13 +76,17 @@ buildDotnetModule (finalAttrs: {
     "--property:AssemblyVersion=${finalAttrs.versionForDotnet}"
     "--property:Copyright=Copyright whisparr.com (${finalAttrs.meta.license.fullName})"
     "--property:EnableAnalyzers=false"
+    "--property:RuntimeIdentifier=${rid}"
     "--property:TargetFramework=net10.0"
   ];
 
   __darwinAllowLocalNetworking = true;
   doCheck = true;
 
-  preCheck = lib.optionalString stdenvNoCC.buildPlatform.isDarwin ''
+  preCheck = ''
+    ln -s ${ffprobe} _tests/net10.0/${rid}/ffprobe
+  ''
+  + lib.optionalString stdenvNoCC.buildPlatform.isDarwin ''
     export CFFIXED_USER_HOME="$HOME"
   '';
 
