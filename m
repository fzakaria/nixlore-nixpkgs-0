From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] shattered-pixel-dungeon: add Darwin app bundle support
Date: Tue, 19 May 2026 00:41:01 +0000
Message-ID: <521772.patch.1aa5369c2009@nixpkgs.nixlore.dev>
In-Reply-To: <521772@nixpkgs.nixlore.dev>
References: <521772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521772/commits/1aa5369c20098ed6ed8fc5e8da6b2cf02654ac40
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refactor the generic package builder to use explicit inputs and sed for Gradle source adjustments. Add changelog and maintainer metadata, and construct the Darwin application bundle.

Escape the sed end-of-line anchor so the shell passes it literally to sed.

Assisted-by: Codex (gpt-6-luna)
---
 .../sh/shattered-pixel-dungeon/generic.nix    | 246 ++++++++++--------
 .../sh/shattered-pixel-dungeon/package.nix    |   1 +
 2 files changed, 136 insertions(+), 111 deletions(-)

diff --git a/pkgs/by-name/sh/shattered-pixel-dungeon/generic.nix b/pkgs/by-name/sh/shattered-pixel-dungeon/generic.nix
index 97c1f92a39bf..7a9b95d5089b 100644
--- a/pkgs/by-name/sh/shattered-pixel-dungeon/generic.nix
+++ b/pkgs/by-name/sh/shattered-pixel-dungeon/generic.nix
@@ -7,102 +7,127 @@
   desktopName,
   patches ? [ ./disable-beryx.patch ],
   depsPath ? null,
+  sourceRoot ? null,
+  nativeBuildInputs ? [ ],
+  passthru ? { },
+  postPatch ? "",
 
   lib,
   stdenv,
   makeWrapper,
   gradle_8,
-  perl,
   jre,
   libGL,
   libpulseaudio,
   makeDesktopItem,
   copyDesktopItems,
-  ...
-}@attrs:
-
-let
-  cleanAttrs = removeAttrs attrs [
-    "lib"
-    "stdenv"
-    "makeWrapper"
-    "gradle"
-    "perl"
-    "jre"
-    "libpulseaudio"
-    "makeDesktopItem"
-    "copyDesktopItems"
-  ];
-
-  postPatch = ''
-    # disable gradle plugins with native code and their targets
-    perl -i.bak1 -pe "s#(^\s*id '.+' version '.+'$)#// \1#" build.gradle
-    perl -i.bak2 -pe "s#(.*)#// \1# if /^(buildscript|task portable|task nsis|task proguard|task tgz|task\(afterEclipseImport\)|launch4j|macAppBundle|buildRpm|buildDeb|shadowJar|robovm|git-version)/ ... /^}/" build.gradle
-    # Remove unbuildable Android/iOS stuff
-    rm -f android/build.gradle ios/build.gradle
-    ${attrs.postPatch or ""}
-  '';
-
-  desktopItem = makeDesktopItem {
-    name = pname;
-    inherit desktopName;
-    comment = meta.description;
-    icon = pname;
-    exec = pname;
-    terminal = false;
-    categories = [
-      "Game"
-      "AdventureGame"
-    ];
-    keywords = [
-      "roguelike"
-      "dungeon"
-      "crawler"
-    ];
-  };
-
-  depsPath' = if depsPath != null then depsPath else ./. + "/${pname}/deps.json";
-
-  # "Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0."
-  gradle = gradle_8;
+}:
 
-in
-stdenv.mkDerivation (
-  cleanAttrs
-  // {
-    inherit
-      pname
-      version
-      src
-      patches
-      postPatch
-      ;
+stdenv.mkDerivation (finalAttrs: {
+  inherit
+    pname
+    version
+    src
+    patches
+    ;
 
-    mitmCache = gradle.fetchDeps {
-      inherit pname;
-      data = depsPath';
-    };
+  inherit sourceRoot;
 
-    __darwinAllowLocalNetworking = true;
-
-    nativeBuildInputs = [
-      gradle
-      perl
-      makeWrapper
-      copyDesktopItems
-    ]
-    ++ attrs.nativeBuildInputs or [ ];
-
-    desktopItems = [ desktopItem ];
-
-    gradleBuildTask = "desktop:release";
+  mitmCache = gradle_8.fetchDeps {
+    inherit pname;
+    data = if depsPath != null then depsPath else ./. + "/${pname}/deps.json";
+  };
 
-    installPhase = ''
-      runHook preInstall
+  __darwinAllowLocalNetworking = true;
+
+  nativeBuildInputs = [
+    gradle_8
+    makeWrapper
+    copyDesktopItems
+  ]
+  ++ nativeBuildInputs;
+
+  gradleBuildTask = "desktop:release";
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = pname;
+      inherit desktopName;
+      comment = meta.description;
+      icon = pname;
+      exec = pname;
+      terminal = false;
+      categories = [
+        "Game"
+        "AdventureGame"
+      ];
+      keywords = [
+        "roguelike"
+        "dungeon"
+        "crawler"
+      ];
+    })
+  ];
 
-      install -Dm644 desktop/build/libs/desktop-*.jar $out/share/${pname}.jar
-      mkdir $out/bin
-      makeWrapper ${jre}/bin/java $out/bin/${pname} \
+  postPatch = ''
+    # Disable gradle plugins with native code and their targets
+    sed -i -E "s#^(\s*id '.+' version '.+')\$#// \1#" build.gradle
+    # Comment out build blocks incompatible with this build (platform-specific packaging, etc.)
+    sed -i -E '/^(buildscript|task portable|task nsis|task proguard|task tgz|task\(afterEclipseImport\)|launch4j|macAppBundle|buildRpm|buildDeb|shadowJar|robovm|git-version)/,/^\}/{s/.*/\/\/ &/}' build.gradle
+    # Remove unbuildable Android/iOS stuff
+    rm -f android/build.gradle ios/build.gradle
+  ''
+  + postPatch;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 desktop/build/libs/desktop-*.jar $out/share/${pname}.jar
+    mkdir $out/bin
+
+    # "Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0."
+    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
+      app="$out/Applications/${builtins.replaceStrings [ "/" ] [ ":" ] desktopName}.app"
+      mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources" "$app/Contents/Java"
+
+      cp ios/Info.plist "$app/Contents/Info.plist"
+      substituteInPlace "$app/Contents/Info.plist" \
+        --replace-fail '${"$"}{appName}' "${desktopName}" \
+        --replace-fail '${"$"}{appExecutable}' "launcher.sh" \
+        --replace-fail '${"$"}{appApplePackageName}' "com.shatteredpixel.${pname}" \
+        --replace-fail '${"$"}{appShortVersionName}' "${version}" \
+        --replace-fail '${"$"}{appVersionName}' "${version}" \
+        --replace-fail '${"$"}{appVersionCode}' "${version}"
+
+      # Insert additional plist keys before the closing </dict> tag
+      awk '/<\/dict>/{
+        print "    <key>CFBundleIconFile</key>"
+        print "    <string>mac.icns</string>"
+        print "    <key>LSMinimumSystemVersion</key>"
+        print "    <string>10.9.0</string>"
+        print "    <key>LSApplicationCategoryType</key>"
+        print "    <string>public.app-category.role-playing-games</string>"
+        print "    <key>NSHighResolutionCapable</key>"
+        print "    <true/>"
+        print "    <key>NSHumanReadableCopyright</key>"
+        print "    <string>Copyright Evan Debenham</string>"
+      } { print }' "$app/Contents/Info.plist" > "$app/Contents/Info.plist.tmp"
+      mv "$app/Contents/Info.plist.tmp" "$app/Contents/Info.plist"
+
+      ln -s "$out/share/${pname}.jar" "$app/Contents/Java/${pname}.jar"
+
+      cp desktop/src/main/assets/icons/mac.icns "$app/Contents/Resources/mac.icns"
+
+      makeWrapper ${lib.getExe jre} "$app/Contents/MacOS/launcher.sh" \
+        --add-flag "-XstartOnFirstThread" \
+        --add-flag "-jar" \
+        --add-flag "$app/Contents/Java/${pname}.jar"
+
+      ln -s "$app/Contents/MacOS/launcher.sh" "$out/bin/${pname}"
+    ''}
+
+    ${lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+      makeWrapper ${lib.getExe jre} $out/bin/${pname} \
         --prefix LD_LIBRARY_PATH : ${
           lib.makeLibraryPath [
             libGL
@@ -110,37 +135,36 @@ stdenv.mkDerivation (
           ]
         } \
         --add-flags "-jar $out/share/${pname}.jar"
+    ''}
+
+    for s in 16 32 48 64 128 256; do
+      # Some forks only have some icons and/or name them slightly differently
+      if [ -f desktop/src/main/assets/icons/icon_$s.png ]; then
+        install -Dm644 desktop/src/main/assets/icons/icon_$s.png \
+          $out/share/icons/hicolor/''${s}x$s/apps/${pname}.png
+      fi
+      if [ -f desktop/src/main/assets/icons/icon_''${s}x$s.png ]; then
+        install -Dm644 desktop/src/main/assets/icons/icon_''${s}x$s.png \
+          $out/share/icons/hicolor/''${s}x$s/apps/${pname}.png
+      fi
+    done
+
+    runHook postInstall
+  '';
 
-      for s in 16 32 48 64 128 256; do
-        # Some forks only have some icons and/or name them slightly differently
-        if [ -f desktop/src/main/assets/icons/icon_$s.png ]; then
-          install -Dm644 desktop/src/main/assets/icons/icon_$s.png \
-            $out/share/icons/hicolor/''${s}x$s/apps/${pname}.png
-        fi
-        if [ -f desktop/src/main/assets/icons/icon_''${s}x$s.png ]; then
-          install -Dm644 desktop/src/main/assets/icons/icon_''${s}x$s.png \
-            $out/share/icons/hicolor/''${s}x$s/apps/${pname}.png
-        fi
-      done
-
-      runHook postInstall
-    '';
-
-    meta =
-
-      {
-        sourceProvenance = with lib.sourceTypes; [
-          fromSource
-          binaryBytecode # deps
-        ];
-        license = lib.licenses.gpl3Plus;
-        maintainers = with lib.maintainers; [
+  inherit passthru;
+
+  meta = lib.recursiveUpdate {
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryBytecode # deps
+    ];
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
       fgaz
       philocalyst
     ];
-        platforms = lib.platforms.all;
-        mainProgram = pname;
-      }
-      // meta;
-  }
-)
+    platforms = lib.platforms.all;
+    mainProgram = pname;
+  } meta;
+})
diff --git a/pkgs/by-name/sh/shattered-pixel-dungeon/package.nix b/pkgs/by-name/sh/shattered-pixel-dungeon/package.nix
index 1b6bf0f252b1..b43c7481f14d 100644
--- a/pkgs/by-name/sh/shattered-pixel-dungeon/package.nix
+++ b/pkgs/by-name/sh/shattered-pixel-dungeon/package.nix
@@ -27,6 +27,7 @@ callPackage ./generic.nix rec {
 
   meta = {
     homepage = "https://shatteredpixel.com/";
+    changelog = "https://github.com/00-Evan/shattered-pixel-dungeon/releases";
     downloadPage = "https://github.com/00-Evan/shattered-pixel-dungeon/releases";
     description = "Traditional roguelike game with pixel-art graphics and simple interface";
   };
