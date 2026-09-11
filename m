From: "Sean Missingham" <sean@missingham.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] filen-desktop: 3.0.47 -> 3.0.53
Date: Fri, 11 Sep 2026 06:45:13 +0000
Message-ID: <562174.patch.247f916473cd@nixpkgs.nixlore.dev>
In-Reply-To: <562174@nixpkgs.nixlore.dev>
References: <562174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562174/commits/247f916473cdee4c2763d3c4879888dd42589cf5
X-GitHub-Login: smissingham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- New rclone dep linked to nixpkgs and add build check for match
- Updated electron dep touches xcode for icons worked around
- AI used for postPatch help: Opencode v1.18.29 + OpenAI Sol 5.6
---
 pkgs/by-name/fi/filen-desktop/package.nix | 77 +++++++++++++++++------
 1 file changed, 59 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/fi/filen-desktop/package.nix b/pkgs/by-name/fi/filen-desktop/package.nix
index 0446fc650324..14aeaf744bc5 100644
--- a/pkgs/by-name/fi/filen-desktop/package.nix
+++ b/pkgs/by-name/fi/filen-desktop/package.nix
@@ -7,16 +7,20 @@
   copyDesktopItems,
   makeWrapper,
   electron,
+  libicns,
   pkg-config,
   pixman,
   cairo,
   pango,
+  rclone,
 }:
 let
   packageName = "filen-desktop";
-  packageVersion = "3.0.47";
+  packageVersion = "3.0.53";
   desktopName = "Filen Desktop";
   appName = "Filen";
+  rcloneArch = if stdenv.hostPlatform.isAarch64 then "arm64" else "amd64";
+  rcloneOs = if stdenv.hostPlatform.isDarwin then "osx" else "linux";
 
   desktopItem = makeDesktopItem {
     name = packageName;
@@ -46,15 +50,16 @@ buildNpmPackage {
     owner = "FilenCloudDienste";
     repo = packageName;
     rev = "v${packageVersion}";
-    hash = "sha256-WS9JqErfsRtt6zF+LrKkpiscJ25MRXmRxmIm3GH6xf0=";
+    hash = "sha256-uWh9/HOqSlin5kgVErLjRMHBZFY+eNxkKDKk4/AGUdg=";
   };
 
-  npmDepsHash = "sha256-+Ul2z6faZvAeCHq35janVTUNoqTQ5JNDeLbCV220nFU=";
+  npmDepsHash = "sha256-sUQSt6e8UpipNm+BaeVbY8/v7fp3tUPhGXPbEVKH6a0";
 
   nativeBuildInputs = [
     pkg-config
     makeWrapper
   ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ libicns ]
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     copyDesktopItems
   ];
@@ -71,37 +76,66 @@ buildNpmPackage {
   };
 
   postPatch = ''
-    # Use nixpkgs electron instead of downloading
+    # use electron version supplied by nixpkgs.
     substituteInPlace package.json \
-      --replace-fail '"electron": "^34.1.1"' '"electron": "*"'
+      --replace-fail '"electron": "^43.0.0"' '"electron": "*"'
 
-    # Disable code signing (not needed for Nix)
-    substituteInPlace package.json \
-      --replace-fail '"afterSign": "build/notarize.js",' ""
+    # only package rclone for host architecture
+    substituteInPlace build/afterPack.js \
+      --replace-fail '[`rclone-''${osToken}-amd64''${ext}`, `rclone-''${osToken}-arm64''${ext}`]' \
+        '[`rclone-''${osToken}-${rcloneArch}''${ext}`]'
+
+    # expect externally installed FUSE drivers.
+    substituteInPlace src/lib/rclone/manager.ts \
+      --replace-fail 'tryInstallDependencies: true,' 'tryInstallDependencies: false,'
 
-    # Fix app name and userData paths inside filen-desktop app source
+    # fix app name and userData paths inside app source
     substituteInPlace src/index.ts \
       --replace-fail 'const options = await this.options.get()' \ '
       app.setName("${desktopName}")
       app.setPath("userData", pathModule.join(app.getPath("appData"), "@filen", "desktop"))
       const options = await this.options.get()
     '
+
+    # skip upstream DMG notarization hook.
+    substituteInPlace package.json \
+      --replace-fail '"afterAllArtifactBuild": "build/notarize-dmg.js",' ""
+
+    # use conventional macOS icon to bypass Xcode 26's actool.
+    substituteInPlace package.json \
+      --replace-fail '"icon": "build/icons/mac/icon.icon"' '"icon": "build/icons/mac/icon.icns"'
+    substituteInPlace build/afterPack.js \
+      --replace-fail '["Assets.car", "icon.icns"]' '["icon.icns"]'
   '';
 
   buildPhase = ''
     runHook preBuild
 
-    # Compile TypeScript
+    # Verify the bundled rclone meets Filen's expected version.
+    expectedRcloneVersion=$(sed -n 's/^export const RCLONE_VERSION = "\([^"]*\)"$/\1/p' src/lib/rclone/constants.ts)
+    if [ -z "$expectedRcloneVersion" ] || ! printf '%s\n' "$expectedRcloneVersion" "${rclone.version}" | sort -V -C; then
+      echo "rclone version requirement not met: nixpkgs=${rclone.version}, Filen requires >= ''${expectedRcloneVersion:-not found}" >&2
+      exit 1
+    fi
+
+    # Run upstream validation and compile TypeScript.
     npm run build
 
-    # Prepare nixpkgs electron for electron-builder
+    # Prepare nixpkgs imported electron and rclone for packaging.
     cp -r ${electron.dist} electron-dist
     chmod -R u+w electron-dist
+    install -Dm755 ${lib.getExe rclone} bin/rclone/rclone-${rcloneOs}-${rcloneArch}
+
+    # Generate the macOS icon from the upstream PNG assets.
+    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
+      png2icns build/icons/mac/icon.icns build/icons/png/{16x16,32x32,128x128,256x256,512x512,1024x1024}.png
+    ''}
 
-    # Build platform bundle
+    # Build the platform bundle.
     npx electron-builder \
       --dir \
       --${if stdenv.hostPlatform.isDarwin then "mac" else "linux"} \
+      ${lib.optionalString stdenv.hostPlatform.isDarwin "-c.mac.identity=null"} \
       -c.electronDist=electron-dist \
       -c.electronVersion="${electron.version}"
 
@@ -114,25 +148,25 @@ buildNpmPackage {
     ${
       if stdenv.hostPlatform.isDarwin then
         ''
-          # Install macOS .app bundle
+          # Install the macOS application bundle.
           mkdir -p $out/Applications
           cp -r prod/mac*/${appName}.app $out/Applications/
 
-          # Create bin symlink
+          # Create the command-line launcher.
           mkdir -p $out/bin
           makeWrapper "$out/Applications/${appName}.app/Contents/MacOS/${appName}" $out/bin/${packageName}
         ''
       else
         ''
-          # Copy built resources
+          # Install the application resources.
           mkdir -p $out/share/${packageName}
           cp -r prod/*-unpacked/{locales,resources{,.pak}} $out/share/${packageName}
 
-          # Create desktop icon
+          # Install the desktop icon.
           mkdir -p $out/share/icons/hicolor/128x128/apps
           cp assets/icons/app/linux.png $out/share/icons/hicolor/128x128/apps/${packageName}.png
 
-          # Create launcher with electron
+          # Create the launcher using nixpkgs Electron.
           makeWrapper ${lib.getExe electron} $out/bin/${packageName} \
             --set ELECTRON_IS_DEV 0 \
             --add-flags $out/share/${packageName}/resources/app.asar \
@@ -154,9 +188,16 @@ buildNpmPackage {
     longDescription = ''
       Encrypted Cloud Storage built for your Desktop.
       Sync your data, mount network drives, collaborate with others and access files natively powered by robust encryption and seamless integration.
+
+      This package does not install or upgrade FUSE drivers.
+      Network-drive mounting requires externally installed macFUSE or FUSE-T on macOS, or FUSE3 and a working fusermount3 helper on Linux.
     '';
     mainProgram = packageName;
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+      "aarch64-darwin"
+    ];
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [
       smissingham
