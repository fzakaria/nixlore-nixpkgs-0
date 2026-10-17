From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apps2samsung: 2.8.2 -> 2.8.3, add darwin
Date: Sat, 17 Oct 2026 21:11:05 +0000
Message-ID: <575399.patch.46d56a693204@nixpkgs.nixlore.dev>
In-Reply-To: <575399@nixpkgs.nixlore.dev>
References: <575399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575399/commits/46d56a693204c4f22531b39f767702bfa912c5bb
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apps2samsung/deps.json   | 21 +++-----
 pkgs/by-name/ap/apps2samsung/package.nix | 68 +++++++++++++++---------
 2 files changed, 50 insertions(+), 39 deletions(-)

diff --git a/pkgs/by-name/ap/apps2samsung/deps.json b/pkgs/by-name/ap/apps2samsung/deps.json
index 40a0a5acaf47..6c518f397405 100644
--- a/pkgs/by-name/ap/apps2samsung/deps.json
+++ b/pkgs/by-name/ap/apps2samsung/deps.json
@@ -136,8 +136,8 @@
   },
   {
     "pname": "Jint",
-    "version": "4.16.4",
-    "hash": "sha256-6SAnago5js1Yyy8snwsmM1TSnrckatVIoujVhyv1tNI="
+    "version": "4.17.0",
+    "hash": "sha256-MzDTp8f5ZAYB4NuJ9+CebzXYN7HInAbEz2/R3FYsvlk="
   },
   {
     "pname": "MicroCom.Runtime",
@@ -516,23 +516,18 @@
   },
   {
     "pname": "System.Security.Cryptography.Pkcs",
-    "version": "10.0.12",
-    "hash": "sha256-p8X7daytFESON+fislwXbz7Z/A4SPwMIt4N1TlbxNfs="
+    "version": "10.0.13",
+    "hash": "sha256-VO0kV46tNLW1DSWQhCQ0MvEXM+J1S4sZbnmdNBjTBKc="
   },
   {
     "pname": "System.Security.Cryptography.Xml",
-    "version": "10.0.10",
-    "hash": "sha256-z+XLy6anZHBh14RkiGyhcb2cwwyVO4XMRnz7ZuVrz+M="
-  },
-  {
-    "pname": "System.Security.Cryptography.Xml",
-    "version": "10.0.12",
-    "hash": "sha256-GPqiZ+m9K4WK0/lbEmkVv6FPBfcrTDyLDgdv+cfH8aY="
+    "version": "10.0.13",
+    "hash": "sha256-bsMey8n1EQLZ+3/w6WB652mb8gMpmkcCox1SczIqTok="
   },
   {
     "pname": "TizenSdb.Core",
-    "version": "1.1.6",
-    "hash": "sha256-xfgIA1d0aBtVgcs40QoYdCbuuXROIP5S2QgeCYyEDWc="
+    "version": "1.1.7",
+    "hash": "sha256-I+lsahsqeoAlcBoBEVHi6KVoFD0/c3ilf/0hd9xeOZo="
   },
   {
     "pname": "Tmds.DBus.Protocol",
diff --git a/pkgs/by-name/ap/apps2samsung/package.nix b/pkgs/by-name/ap/apps2samsung/package.nix
index 506b09d885e1..4ae401a481d5 100644
--- a/pkgs/by-name/ap/apps2samsung/package.nix
+++ b/pkgs/by-name/ap/apps2samsung/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildDotnetModule,
   fetchFromGitHub,
   dotnetCorePackages,
@@ -23,21 +24,23 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "apps2samsung";
-  version = "2.8.2";
+  version = "2.8.3";
 
   src = fetchFromGitHub {
     owner = "Apps2Samsung";
     repo = "Apps2Samsung";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-H1cEWRIDUpMM4WvGseMgBUfMsWi2/BOgveeYW78b4sw=";
+    hash = "sha256-fkYlCQDbLGyAqk3w9d/qey0kvKAlLhx7gba1h5wihgw=";
   };
 
   postPatch = ''
-    # Treat the read-only store like the package-manager owned /usr and /opt, so the
-    # built-in auto-updater stays disabled instead of trying to replace the store path.
-    substituteInPlace Jellyfin2Samsung-CrossOS/Services/UpdaterService.cs \
-      --replace-fail 'IsUnderDirectory(appDir, "/opt")' \
-                     'IsUnderDirectory(appDir, "/opt") || IsUnderDirectory(appDir, "/nix/store")'
+    # Use the native esbuild for every supported architecture and avoid shipping
+    # upstream's prebuilt binaries for other platforms.
+    substituteInPlace Apps2Samsung.Core/Core/EsbuildHelper.cs \
+      --replace-fail 'PlatformService.GetEsbuildPath(Path.Combine(baseDir, "Assets", "esbuild"))' \
+                     '"${lib.getExe esbuild}"' \
+      --replace-fail 'EnsureExecutable(esbuildPath);' ""
+    rm -r Jellyfin2Samsung-CrossOS/Assets/esbuild
   '';
 
   strictDeps = true;
@@ -50,15 +53,15 @@ buildDotnetModule (finalAttrs: {
   nugetDeps = ./deps.json;
 
   dotnetFlags = [
+    "-p:DisableSelfUpdate=true"
     "-p:PublishSingleFile=false"
-    "-p:SelfContained=false"
   ];
 
   executables = [ "Apps2Samsung" ];
 
   # icu, fontconfig and libICE/libSM/libX11 are already provided through the
   # dotnet runtime and the Avalonia/SkiaSharp NuGet overrides.
-  runtimeDeps = [
+  runtimeDeps = lib.optionals stdenv.hostPlatform.isLinux [
     # .NET runtime: TLS and GSSAPI
     krb5
     openssl
@@ -75,7 +78,7 @@ buildDotnetModule (finalAttrs: {
     libxrandr
   ];
 
-  makeWrapperArgs = [
+  makeWrapperArgs = lib.optionals stdenv.hostPlatform.isLinux [
     "--prefix"
     "PATH"
     ":"
@@ -87,31 +90,40 @@ buildDotnetModule (finalAttrs: {
     ])
   ];
 
-  nativeBuildInputs = [ copyDesktopItems ];
-
-  postInstall = ''
-    # Replace the bundled prebuilt esbuild (linux-x64 only, shipped without the
-    # executable bit) with the one from nixpkgs. The app always looks it up under
-    # linux-x64, whatever the architecture.
-    rm -r $out/lib/apps2samsung/Assets/esbuild
-    mkdir -p $out/lib/apps2samsung/Assets/esbuild/linux-x64
-    ln -s ${lib.getExe esbuild} $out/lib/apps2samsung/Assets/esbuild/linux-x64/esbuild
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ copyDesktopItems ];
 
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
     install -Dm444 Jellyfin2Samsung-CrossOS/Assets/jelly2sams.png \
       $out/share/icons/hicolor/256x256/apps/apps2samsung.png
   '';
 
   # The executable wrappers are only created during fixup.
-  postFixup = ''
-    ln -s $out/bin/Apps2Samsung $out/bin/apps2samsung
-  '';
+  postFixup =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      mv "$out/bin/Apps2Samsung" "$out/bin/apps2samsung"
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      appDir="$out/Applications/Apps2Samsung.app/Contents"
+      mkdir -p "$appDir/MacOS" "$appDir/Resources"
+      ln -s "$out/bin/Apps2Samsung" "$appDir/MacOS/Apps2Samsung"
+      install -m444 Jellyfin2Samsung-CrossOS/Assets/jelly2sams.icns "$appDir/Resources/"
+
+      # Match the minimum OS version and network permission in upstream's release workflow.
+      substitute Jellyfin2Samsung-CrossOS/Info.plist "$appDir/Info.plist" \
+        --replace-fail '<string>10.15</string>' '<string>11.0</string>' \
+        --replace-fail '</dict>' '<key>CFBundleShortVersionString</key>
+        <string>${finalAttrs.version}</string>
+        <key>NSLocalNetworkUsageDescription</key>
+        <string>Apps2Samsung scans your local network to find Samsung TVs in Developer Mode.</string>
+      </dict>'
+    '';
 
-  desktopItems = [
+  desktopItems = lib.optionals stdenv.hostPlatform.isLinux [
     (makeDesktopItem {
       name = "apps2samsung";
       desktopName = "Apps2Samsung";
       comment = "Install any app on Samsung TVs, projectors and smart monitors";
-      exec = "apps2samsung";
+      exec = finalAttrs.meta.mainProgram;
       icon = "apps2samsung";
       categories = [
         "Utility"
@@ -149,7 +161,11 @@ buildDotnetModule (finalAttrs: {
       confused-engineer
       schembriaiden
     ];
-    platforms = lib.platforms.linux;
-    mainProgram = "apps2samsung";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "aarch64-darwin"
+    ];
+    mainProgram = if stdenv.hostPlatform.isLinux then "apps2samsung" else "Apps2Samsung";
   };
 })
