From: "amusingimpala75" <69653100+amusingimpala75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cogfly: add darwin build
Date: Wed, 11 Nov 2026 05:30:36 +0000
Message-ID: <586565.patch.71041620310e@nixpkgs.nixlore.dev>
In-Reply-To: <586565@nixpkgs.nixlore.dev>
References: <586565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586565/commits/71041620310e7852f5fd3dacef7659547268fe14
X-GitHub-Login: amusingimpala75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../co/cogfly/fix-macos-open-saves.patch      | 18 ++++++++++++++++++
 pkgs/by-name/co/cogfly/package.nix            | 19 ++++++++++++++++---
 2 files changed, 34 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/co/cogfly/fix-macos-open-saves.patch

diff --git a/pkgs/by-name/co/cogfly/fix-macos-open-saves.patch b/pkgs/by-name/co/cogfly/fix-macos-open-saves.patch
new file mode 100644
index 000000000000..937048eff221
--- /dev/null
+++ b/pkgs/by-name/co/cogfly/fix-macos-open-saves.patch
@@ -0,0 +1,18 @@
+diff --git a/src/main/java/dev/ambershadow/cogfly/util/FileUtils.java b/src/main/java/dev/ambershadow/cogfly/util/FileUtils.java
+index 4bf7e77363..564b55765f 100644
+--- a/src/main/java/dev/ambershadow/cogfly/util/FileUtils.java
++++ b/src/main/java/dev/ambershadow/cogfly/util/FileUtils.java
+@@ -284,10 +284,9 @@ public static void openURI(URI uri) {
+         }
+     }
+     public static void openSavePath() {
+-        if (Files.isDirectory(GameUtils.getSavePath())) {
+-            try (Stream<Path> stream = Files.list(GameUtils.getSavePath())) {
+-                stream.findFirst().ifPresent(FileUtils::openPath);
+-            } catch (IOException ignored) {}
++        Path savePath = GameUtils.getSavePath();
++        if (Files.isDirectory(savePath)) {
++            openPath(savePath);
+         }
+     }
+ 
diff --git a/pkgs/by-name/co/cogfly/package.nix b/pkgs/by-name/co/cogfly/package.nix
index 4d8e17bbd04d..cd6d43bec72c 100644
--- a/pkgs/by-name/co/cogfly/package.nix
+++ b/pkgs/by-name/co/cogfly/package.nix
@@ -23,13 +23,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-noOe0Jyb53swzloY7e1TWI6oYzOpQclrTU38/R5mvXk=";
   };
 
+  patches = [ ./fix-macos-open-saves.patch ];
+
   nativeBuildInputs = [
     gradle_9
     makeWrapper
     copyDesktopItems
   ];
 
-  buildInputs = [
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     zenity
   ];
 
@@ -70,14 +72,24 @@ stdenv.mkDerivation (finalAttrs: {
     cp build/libs/${lib.strings.toSentenceCase finalAttrs.pname}-${finalAttrs.version}.jar $out/bin
 
     makeWrapper ${lib.getExe temurin-jre-bin-25} $out/bin/cogfly \
+      --add-flags "-Xdock:name=Cogfly" \
+      --add-flags "-Xdock:icon=$out/share/icons/hicolor/128x128/apps/cogfly.png" \
       --add-flags "-jar $out/bin/${lib.strings.toSentenceCase finalAttrs.pname}-${finalAttrs.version}.jar" \
-      --prefix PATH : ${lib.makeBinPath [ zenity ]}
+      --prefix PATH : "${lib.makeBinPath (lib.optionals stdenv.hostPlatform.isLinux [ zenity ])}"
 
     copyDesktopItems
 
     install -m 444 -D resources/icons/icon.png $out/share/icons/cogfly
     install -m 444 -D resources/icons/icon.png $out/share/icons/hicolor/128x128/apps/cogfly.png
-  '';
+  ''
+  + (lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p \
+      $out/Applications/Cogfly.app/Contents/MacOS \
+      $out/Applications/Cogfly.app/Contents/Resources
+    cp $out/bin/cogfly $out/Applications/Cogfly.app/Contents/MacOS/cogfly
+    cp resources/mac/Info.plist $out/Applications/Cogfly.app/Contents/Info.plist
+    cp resources/icons/icon.icns $out/Applications/Cogfly.app/Contents/Resources/Cogfly.icns
+  '');
 
   passthru.updateScript = nix-update-script { };
 
@@ -92,6 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "cogfly";
     platforms = [
       "x86_64-linux"
+      "aarch64-darwin"
     ];
   };
 })
