From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ns-usbloader: add darwin support
Date: Sat, 17 Oct 2026 23:47:37 +0000
Message-ID: <575440.patch.43339b24c31f@nixpkgs.nixlore.dev>
In-Reply-To: <575440@nixpkgs.nixlore.dev>
References: <575440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575440/commits/43339b24c31ff18252f33f11bf28f0d4ff1e514f
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Point the vendored libusb4java.dylib at nixpkgs' libusb instead of a
  hardcoded Homebrew path, and keep libusb in the closure via
  nix-support/depends since the reference is hidden inside the jar.
- Build an app bundle with desktopToDarwinBundle and set the Dock name.
- Fit the icon to the macOS icon grid, both in the bundle's .icns and in
  the jar, where JavaFX takes the Dock icon from.
- Only install the udev rules on Linux.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ns/ns-usbloader/package.nix | 70 +++++++++++++++++++++---
 1 file changed, 63 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ns/ns-usbloader/package.nix b/pkgs/by-name/ns/ns-usbloader/package.nix
index 662b974f00f7..f2af7ecf432e 100644
--- a/pkgs/by-name/ns/ns-usbloader/package.nix
+++ b/pkgs/by-name/ns/ns-usbloader/package.nix
@@ -10,6 +10,11 @@
   maven,
   jre,
   udevCheckHook,
+  desktopToDarwinBundle,
+  darwin,
+  imagemagick,
+  libusb1,
+  librsvg,
 }:
 let
   pkgDescription = "All-in-one tool for managing Nintendo Switch homebrew";
@@ -41,14 +46,23 @@ maven.buildMavenPackage rec {
   mvnHash = selectSystem {
     x86_64-linux = "sha256-vXZAlZOh9pXNF1RL78oQRal5pkXFRKDz/7SP9LibgiA=";
     aarch64-linux = "sha256-xC+feb41EPi30gBrVR8usanVULI2Pt0knztzNagPQiw=";
+    aarch64-darwin = "sha256-n6JWWqEw/dvHogfAQCQsoaCyGaTpxEqIXwcrc6qyCgY=";
   };
 
   nativeBuildInputs = [
     copyDesktopItems
     makeWrapper
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     wrapGAppsHook3
     gvfs
     udevCheckHook
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    desktopToDarwinBundle
+    darwin.sigtool
+    imagemagick
+    librsvg
   ];
 
   doCheck = false;
@@ -64,14 +78,53 @@ maven.buildMavenPackage rec {
   # * Currently, there's also a lot of `Failed to build parent project for org.openjfx:javafx-*`
   #   at build, but jar runs fine when using `jreWithJavaFX`.
 
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # The vendored usb4java native library for Apple Silicon links against
+    # libusb from a hardcoded Homebrew prefix.
+    dylib=src/main/resources/org/usb4java/darwin-aarch64/libusb4java.dylib
+    install_name_tool -change \
+      /opt/homebrew/opt/libusb/lib/libusb-1.0.0.dylib \
+      ${lib.getLib libusb1}/lib/libusb-1.0.0.dylib \
+      $dylib
+    codesign -f -s - $dylib
+
+    # Upstream's icon is full-bleed with square corners on one side. Fit it to
+    # Apple's icon grid (an 824px rounded square with 185px corners on a 1024px
+    # canvas) so it looks like other apps. JavaFX sets the Dock icon from the
+    # PNGs inside the jar, so replace those too, before Maven packages them.
+    rsvg-convert -w 824 -h 824 misc/freedesktop_entry/ns-usbloader.svg -o icon-art.png
+    magick icon-art.png \
+      \( -size 824x824 xc:none -fill white -draw "roundrectangle 0,0,823,823,185,185" \) \
+      -compose DstIn -composite -compose Over \
+      -background none -gravity center -extent 1024x1024 macos-icon.png
+    for size in 32 48 64 128; do
+      magick macos-icon.png -resize ''${size}x''${size} src/main/resources/res/app_icon''${size}x''${size}.png
+    done
+  '';
+
   installPhase = ''
     runHook preInstall
 
     mkdir -p $out/share/java
     install -Dm644 target/ns-usbloader-${version}.jar $out/share/java/ns-usbloader.jar
-
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
     mkdir -p $out/lib/udev/rules.d
     install -Dm644 ${./99-ns-usbloader.rules} $out/lib/udev/rules.d/99-ns-usbloader.rules
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # Keep libusb alive; its path is hidden inside the compressed jar.
+    mkdir -p $out/nix-support
+    echo ${lib.getLib libusb1} > $out/nix-support/depends
+
+    # Every size desktopToDarwinBundle puts in the app bundle's .icns.
+    for size in 16 32 128 256 512; do
+      install -d $out/share/icons/hicolor/''${size}x''${size}/apps $out/share/icons/hicolor/''${size}x''${size}@2/apps
+      magick macos-icon.png -resize ''${size}x''${size} $out/share/icons/hicolor/''${size}x''${size}/apps/ns-usbloader.png
+      magick macos-icon.png -resize $((size * 2))x$((size * 2)) $out/share/icons/hicolor/''${size}x''${size}@2/apps/ns-usbloader.png
+    done
+  ''
+  + ''
 
     mkdir -p $out/share/icons/hicolor
     install -Dm644 target/classes/res/app_icon32x32.png $out/share/icons/hicolor/32x32/apps/ns-usbloader.png
@@ -85,8 +138,14 @@ maven.buildMavenPackage rec {
   preFixup = ''
     mkdir -p $out/bin
     makeWrapper ${jreWithJavaFX}/bin/java $out/bin/ns-usbloader \
-      --append-flags "-Dprism.order=sw -jar $out/share/java/ns-usbloader.jar" \
-      "''${gappsWrapperArgs[@]}"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    --add-flags "-Xdock:name=NS-USBLoader" \
+    --add-flags "-Xdock:icon=$out/Applications/NS-USBLoader.app/Contents/Resources/ns-usbloader.icns" \
+  ''
+  + ''
+    --add-flags "-Dprism.order=sw -jar $out/share/java/ns-usbloader.jar" \
+    "''${gappsWrapperArgs[@]}"
   '';
 
   desktopItems = [
@@ -111,10 +170,7 @@ maven.buildMavenPackage rec {
     homepage = "https://github.com/developersu/ns-usbloader";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ soupglasses ];
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-    ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "ns-usbloader";
   };
 }
