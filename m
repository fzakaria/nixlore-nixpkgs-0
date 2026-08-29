From: "macuguita" <me@macuguita.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pandora-launcher: create macOS .app bundle
Date: Sat, 29 Aug 2026 19:02:05 +0000
Message-ID: <557789.patch.c9c187a82509@nixpkgs.nixlore.dev>
In-Reply-To: <557789@nixpkgs.nixlore.dev>
References: <557789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557789/commits/c9c187a825098ae6790bfab73292b14bb68d56b8
X-GitHub-Login: macuguita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generate PandoraLauncher.app on Darwin for pandora-launcher-unwrapped and
ensure the wrapper symlinks the wrapped binary inside the bundle.
---
 .../pa/pandora-launcher-unwrapped/package.nix | 61 +++++++++++++------
 pkgs/by-name/pa/pandora-launcher/package.nix  |  9 +++
 2 files changed, 52 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix b/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix
index 24f2346447a7..0db13483402d 100644
--- a/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix
+++ b/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix
@@ -54,11 +54,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     rustPlatform.bindgenHook
+    pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     copyDesktopItems
-
     imagemagick
     patchelf
-    pkg-config
   ];
 
   buildInputs = [
@@ -89,22 +90,46 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoVendorDir = "vendor"; # everything is vendored in-tree
   dontCargoSetupPostUnpack = true;
 
-  desktopItems = lib.singleton (makeDesktopItem {
-    name = "com.moulberry.pandoralauncher";
-    desktopName = "Pandora Launcher";
-    genericName = "Unofficial Minecraft Launcher";
-    exec = "pandora_launcher";
-    icon = "pandora_launcher";
-  });
-
-  postInstall = ''
-    for size in 16 24 32 48 64 128 256; do
-      geometry="$size"x"$size"
-      mkdir -p "$out/share/icons/hicolor/$geometry/apps"
-      magick -background none package/windows.svg -resize "$geometry" \
-        "$out/share/icons/hicolor/$geometry/apps/pandora_launcher.png"
-    done
-  '';
+  desktopItems = lib.optionals stdenv.hostPlatform.isLinux [
+    (makeDesktopItem {
+      name = "com.moulberry.pandoralauncher";
+      desktopName = "Pandora Launcher";
+      genericName = "Unofficial Minecraft Launcher";
+      exec = "pandora_launcher";
+      icon = "pandora_launcher";
+    })
+  ];
+
+  infoPlist = lib.generators.toPlist { escape = true; } {
+    CFBundleDevelopmentRegion = "en";
+    CFBundleDisplayName = "Pandora Launcher";
+    CFBundleExecutable = "pandora_launcher";
+    CFBundleIconFile = "mac.icns";
+    CFBundleIdentifier = "com.moulberry.pandoralauncher";
+    CFBundleInfoDictionaryVersion = "6.0";
+    CFBundleName = "Pandora Launcher";
+    CFBundlePackageType = "APPL";
+    CFBundleShortVersionString = finalAttrs.version;
+    CFBundleVersion = finalAttrs.version;
+    NSHighResolutionCapable = true;
+    NSMicrophoneUsageDescription = "A Minecraft mod wants to access your microphone.";
+  };
+
+  postInstall =
+    lib.optionalString stdenv.hostPlatform.isDarwin ''
+      mkdir -p $out/Applications/PandoraLauncher.app/Contents/{MacOS,Resources}
+      cp package/mac.icns $out/Applications/PandoraLauncher.app/Contents/Resources/
+      printf '%s' ${lib.escapeShellArg finalAttrs.infoPlist} > $out/Applications/PandoraLauncher.app/Contents/Info.plist
+      ln -s $out/bin/pandora_launcher $out/Applications/PandoraLauncher.app/Contents/MacOS/pandora_launcher
+    ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      for size in 16 24 32 48 64 128 256; do
+        geometry="$size"x"$size"
+        mkdir -p "$out/share/icons/hicolor/$geometry/apps"
+        magick -background none package/windows.svg -resize "$geometry" \
+          "$out/share/icons/hicolor/$geometry/apps/pandora_launcher.png"
+      done
+    '';
 
   doInstallCheck = true;
 
diff --git a/pkgs/by-name/pa/pandora-launcher/package.nix b/pkgs/by-name/pa/pandora-launcher/package.nix
index a2145bc4e73b..fcdcf6002758 100644
--- a/pkgs/by-name/pa/pandora-launcher/package.nix
+++ b/pkgs/by-name/pa/pandora-launcher/package.nix
@@ -139,6 +139,15 @@ symlinkJoin {
 
   postBuild = ''
     wrapProgram $out/bin/pandora_launcher "''${makeWrapperArgs[@]}"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    if [ -d $out/Applications/PandoraLauncher.app ]; then
+      rm -rf $out/Applications/PandoraLauncher.app
+      mkdir -p $out/Applications/PandoraLauncher.app/Contents/MacOS
+      ln -s ${pandora-launcher'}/Applications/PandoraLauncher.app/Contents/Info.plist $out/Applications/PandoraLauncher.app/Contents/Info.plist
+      ln -s ${pandora-launcher'}/Applications/PandoraLauncher.app/Contents/Resources $out/Applications/PandoraLauncher.app/Contents/Resources
+      ln -s $out/bin/pandora_launcher $out/Applications/PandoraLauncher.app/Contents/MacOS/pandora_launcher
+    fi
   '';
 
   meta = {
