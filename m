From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] burpsuite: overhaul package build
Date: Wed, 11 Nov 2026 18:20:39 +0000
Message-ID: <586838.patch.97a59b61856c@nixpkgs.nixlore.dev>
In-Reply-To: <586838@nixpkgs.nixlore.dev>
References: <586838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586838/commits/97a59b61856c67563a79451b7282c2caf76734f2
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- switch from buildFHSenv to stdlib
- added java wrapping for the jar
- introduced javaArgs and burpArgs inputs
- replaces the embedded chromium with the nixpkgs one on linux systems
---
 pkgs/by-name/bu/burpsuite/package.nix | 125 ++++++++++++++++++--------
 1 file changed, 86 insertions(+), 39 deletions(-)

diff --git a/pkgs/by-name/bu/burpsuite/package.nix b/pkgs/by-name/bu/burpsuite/package.nix
index b0a739731849..5bee3b809fc6 100644
--- a/pkgs/by-name/bu/burpsuite/package.nix
+++ b/pkgs/by-name/bu/burpsuite/package.nix
@@ -1,20 +1,33 @@
 {
   lib,
-  buildFHSEnv,
+  stdenvNoCC,
   fetchurl,
-  jdk,
+  jre,
+  makeBinaryWrapper,
   makeDesktopItem,
   unzip,
+  zip,
+  chromium,
 
   # Either "community" or "pro"
   iconName ? "community",
   licenseAccepted ? false,
+  javaArgs ? [ ],
+  burpArgs ? [ ],
 }:
+let
+  chromiumPlatform =
+    {
+      "x86_64-linux" = "linux64";
+      "aarch64-linux" = "linuxarm64";
+    }
+    .${stdenvNoCC.hostPlatform.system} or null;
+in
 assert lib.assertMsg (
   iconName == "pro" || iconName == "community"
 ) "iconName has to be either pro or community";
 
-buildFHSEnv (finalAttrs: {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "burpsuite";
   version = "2026.10.1";
 
@@ -31,43 +44,77 @@ buildFHSEnv (finalAttrs: {
   strictDeps = true;
   __structuredAttrs = true;
 
-  runScript =
-    "${lib.getExe jdk} -jar ${finalAttrs.src} --suppress-jre-check --disable-check-for-updates-dialog --disable-auto-update"
-    + lib.optionalString licenseAccepted " --i-accept-the-license-agreement";
-
-  targetPkgs =
-    pkgs: with pkgs; [
-      alsa-lib
-      at-spi2-core
-      cairo
-      cups
-      dbus
-      expat
-      glib
-      gtk3
-      gtk3-x11
-      jython
-      libcanberra-gtk3
-      libdrm
-      udev
-      libxkbcommon
-      libgbm
-      libglvnd
-      nspr
-      nss
-      pango
-      libx11
-      libxcb
-      libxcomposite
-      libxdamage
-      libxext
-      libxfixes
-      libxrandr
-    ];
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    unzip
+    zip
+  ];
+
+  unpackPhase = ''
+    runHook preUnpack
+
+    install $src ${finalAttrs.src.name}
+
+    runHook postUnpack
+  '';
+
+  buildPhase = lib.optionalString (chromiumPlatform != null) ''
+    runHook preBuild
+
+    # Replace the embedded Chromium with the nixpkgs one on Linux
+    chromiumVersion=$(
+      unzip -p ${finalAttrs.src.name} chromium.properties |
+        grep "^${chromiumPlatform}=" |
+        cut -d= -f2
+    )
+
+    archive=chromium-${chromiumPlatform}-$chromiumVersion.zip
+
+    mkdir chromium
+
+    # We need to use a binary wrapper, as burpsuite checks the file for ELF magic bytes
+    makeBinaryWrapper \
+      ${lib.getExe chromium} \
+      chromium/chrome
+
+    # Generate the values for the manifest.properties file
+    size=$(stat -Lc %s chromium/chrome)
+    md5=$(md5sum chromium/chrome | cut -d' ' -f1)
+
+    echo "chrome:$size;$md5;exe;False;null" > chromium/manifest.properties
+
+    # Normalize timestamps of the generated files before zipping for reproducibility
+    touch -d @$SOURCE_DATE_EPOCH chromium/chrome chromium/manifest.properties
+
+    (
+      cd chromium
+      zip -0 -X -o -q ../"$archive" chrome manifest.properties
+    )
+
+    zip -X -q -d ${finalAttrs.src.name} "$archive"
+    zip -0 -X -q ${finalAttrs.src.name} "$archive"
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 ${finalAttrs.src.name} "$out/share/${finalAttrs.src.name}"
+
+    makeBinaryWrapper ${lib.getExe jre} "$out/bin/burpsuite" \
+      --add-flags "${lib.concatStringsSep " " javaArgs}" \
+      --add-flags "-jar $out/share/${finalAttrs.src.name}" \
+      --add-flags "--suppress-jre-check --disable-check-for-updates-dialog --disable-auto-update" \
+      --add-flags "${lib.optionalString licenseAccepted "--i-accept-the-license-agreement"}" \
+      --add-flags "${lib.concatStringsSep " " burpArgs}"
+
+    runHook postInstall
+  '';
 
-  extraInstallCommands = ''
+  postInstall = ''
     mkdir -p "$out/share/icons/hicolor/64x64/apps"
-    ${lib.getBin unzip}/bin/unzip -p ${finalAttrs.src} resources/Media/icon64${iconName}.png > "$out/share/icons/hicolor/64x64/apps/burpsuite.png"
+    unzip -p ${finalAttrs.src} resources/Media/icon64${iconName}.png > "$out/share/icons/hicolor/64x64/apps/burpsuite.png"
     cp -r ${finalAttrs.desktopItem}/share/applications $out/share
   '';
 
@@ -100,7 +147,7 @@ buildFHSEnv (finalAttrs: {
     }";
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     license = lib.licenses.unfree;
-    platforms = jdk.meta.platforms;
+    platforms = jre.meta.platforms;
     hydraPlatforms = [ ];
     maintainers = with lib.maintainers; [
       bennofs
