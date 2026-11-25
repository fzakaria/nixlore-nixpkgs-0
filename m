From: "Confused-Engineer" <dpierce33100@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apps2samsung: 2.8.3 -> 3.2.1
Date: Wed, 25 Nov 2026 08:28:09 +0000
Message-ID: <592928.patch.034c7a8b7776@nixpkgs.nixlore.dev>
In-Reply-To: <592928@nixpkgs.nixlore.dev>
References: <592928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592928/commits/034c7a8b77765fbb3180885f4b63373f92a5a806
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cedd907bc816d0f9abebf0cc3ccebfde66fa50ad)
---
 pkgs/by-name/ap/apps2samsung/deps.json   |  4 ++--
 pkgs/by-name/ap/apps2samsung/package.nix | 14 +++++++-------
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ap/apps2samsung/deps.json b/pkgs/by-name/ap/apps2samsung/deps.json
index 6c518f397405..4866875587c9 100644
--- a/pkgs/by-name/ap/apps2samsung/deps.json
+++ b/pkgs/by-name/ap/apps2samsung/deps.json
@@ -526,8 +526,8 @@
   },
   {
     "pname": "TizenSdb.Core",
-    "version": "1.1.7",
-    "hash": "sha256-I+lsahsqeoAlcBoBEVHi6KVoFD0/c3ilf/0hd9xeOZo="
+    "version": "1.1.9",
+    "hash": "sha256-AcnyA15UUKf+3bB2YoiqMR+WSnyz+hGdA5Rssy3bizs="
   },
   {
     "pname": "Tmds.DBus.Protocol",
diff --git a/pkgs/by-name/ap/apps2samsung/package.nix b/pkgs/by-name/ap/apps2samsung/package.nix
index 4ae401a481d5..a0a3648362a7 100644
--- a/pkgs/by-name/ap/apps2samsung/package.nix
+++ b/pkgs/by-name/ap/apps2samsung/package.nix
@@ -24,13 +24,13 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "apps2samsung";
-  version = "2.8.3";
+  version = "3.2.1";
 
   src = fetchFromGitHub {
     owner = "Apps2Samsung";
     repo = "Apps2Samsung";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fkYlCQDbLGyAqk3w9d/qey0kvKAlLhx7gba1h5wihgw=";
+    hash = "sha256-my9e5sTvlVy9IhJsTw2E1m1O6MHv5IRCpHYOLjJUsRs=";
   };
 
   postPatch = ''
@@ -40,7 +40,7 @@ buildDotnetModule (finalAttrs: {
       --replace-fail 'PlatformService.GetEsbuildPath(Path.Combine(baseDir, "Assets", "esbuild"))' \
                      '"${lib.getExe esbuild}"' \
       --replace-fail 'EnsureExecutable(esbuildPath);' ""
-    rm -r Jellyfin2Samsung-CrossOS/Assets/esbuild
+    rm -r Apps2Samsung.Desktop/Assets/esbuild
   '';
 
   strictDeps = true;
@@ -49,7 +49,7 @@ buildDotnetModule (finalAttrs: {
   dotnet-sdk = dotnetCorePackages.sdk_10_0;
   dotnet-runtime = dotnetCorePackages.runtime_10_0;
 
-  projectFile = "Jellyfin2Samsung-CrossOS/Apps2Samsung.csproj";
+  projectFile = "Apps2Samsung.Desktop/Apps2Samsung.csproj";
   nugetDeps = ./deps.json;
 
   dotnetFlags = [
@@ -93,7 +93,7 @@ buildDotnetModule (finalAttrs: {
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ copyDesktopItems ];
 
   postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
-    install -Dm444 Jellyfin2Samsung-CrossOS/Assets/jelly2sams.png \
+    install -Dm444 Apps2Samsung.Desktop/Assets/jelly2sams.png \
       $out/share/icons/hicolor/256x256/apps/apps2samsung.png
   '';
 
@@ -106,10 +106,10 @@ buildDotnetModule (finalAttrs: {
       appDir="$out/Applications/Apps2Samsung.app/Contents"
       mkdir -p "$appDir/MacOS" "$appDir/Resources"
       ln -s "$out/bin/Apps2Samsung" "$appDir/MacOS/Apps2Samsung"
-      install -m444 Jellyfin2Samsung-CrossOS/Assets/jelly2sams.icns "$appDir/Resources/"
+      install -m444 Apps2Samsung.Desktop/Assets/jelly2sams.icns "$appDir/Resources/"
 
       # Match the minimum OS version and network permission in upstream's release workflow.
-      substitute Jellyfin2Samsung-CrossOS/Info.plist "$appDir/Info.plist" \
+      substitute Apps2Samsung.Desktop/Info.plist "$appDir/Info.plist" \
         --replace-fail '<string>10.15</string>' '<string>11.0</string>' \
         --replace-fail '</dict>' '<key>CFBundleShortVersionString</key>
         <string>${finalAttrs.version}</string>
