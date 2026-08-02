From: "dfjay" <mail@dfjay.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] eclipse-mat: add darwin and aarch64-linux support
Date: Sun, 02 Aug 2026 09:22:54 +0000
Message-ID: <548368.patch.cb1180830331@nixpkgs.nixlore.dev>
In-Reply-To: <548368@nixpkgs.nixlore.dev>
References: <548368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548368/commits/cb1180830331fba94116f10097df247c8c6645b2
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream publishes archives for both. x86_64-darwin is left out,
Nixpkgs 26.11 no longer supports it.

The macOS .app is notarized, so skip the fixup steps that would
invalidate its signature.

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/ec/eclipse-mat/package.nix | 123 ++++++++++++++++--------
 1 file changed, 83 insertions(+), 40 deletions(-)

diff --git a/pkgs/by-name/ec/eclipse-mat/package.nix b/pkgs/by-name/ec/eclipse-mat/package.nix
index 53f6ad5a4954..4f65bb8dc115 100644
--- a/pkgs/by-name/ec/eclipse-mat/package.nix
+++ b/pkgs/by-name/ec/eclipse-mat/package.nix
@@ -19,6 +19,24 @@ stdenvNoCC.mkDerivation (
   finalAttrs:
   let
     baseVersion = lib.versions.pad 3 finalAttrs.version;
+
+    sources = {
+      x86_64-linux = {
+        suffix = "linux.gtk.x86_64";
+        hash = "sha256-4eqAp5hNQR5MTX37qwktqSVfe3ctaBolamEEm8yIN2c=";
+      };
+      aarch64-linux = {
+        suffix = "linux.gtk.aarch64";
+        hash = "sha256-MJUome0KjXjmjROTTnDbSTSnDKiUGHt6LAZY1giXmQ0=";
+      };
+      aarch64-darwin = {
+        suffix = "macosx.cocoa.aarch64";
+        hash = "sha256-Of/BJTaxD6x0+aNDKeod1RVWG86XFBmk8qdbU/p73qQ=";
+      };
+    };
+
+    inherit (stdenvNoCC.hostPlatform) system;
+    source = sources.${system} or (throw "Unsupported system: ${system}");
   in
   {
     pname = "eclipse-mat";
@@ -29,27 +47,36 @@ stdenvNoCC.mkDerivation (
 
     src = fetchurl {
       urls = [
-        "https://ftp.halifax.rwth-aachen.de/eclipse/mat/${baseVersion}/rcp/MemoryAnalyzer-${finalAttrs.version}-linux.gtk.x86_64.zip"
-        "https://download.eclipse.org/mat/${baseVersion}/rcp/MemoryAnalyzer-${finalAttrs.version}-linux.gtk.x86_64.zip"
+        "https://ftp.halifax.rwth-aachen.de/eclipse/mat/${baseVersion}/rcp/MemoryAnalyzer-${finalAttrs.version}-${source.suffix}.zip"
+        "https://download.eclipse.org/mat/${baseVersion}/rcp/MemoryAnalyzer-${finalAttrs.version}-${source.suffix}.zip"
       ];
-      hash = "sha256-4eqAp5hNQR5MTX37qwktqSVfe3ctaBolamEEm8yIN2c=";
+      inherit (source) hash;
     };
 
     sourceRoot = ".";
 
     nativeBuildInputs = [
-      copyDesktopItems
-      glib
       makeWrapper
       unzip
+    ]
+    ++ lib.optionals stdenvNoCC.hostPlatform.isLinux [
+      copyDesktopItems
+      glib
     ];
 
-    buildInputs = [
+    buildInputs = lib.optionals stdenvNoCC.hostPlatform.isLinux [
       gsettings-desktop-schemas
       gtk3
     ];
 
-    desktopItems = [
+    # Keep the .app's notarized upstream signature valid
+    dontPatchShebangs = stdenvNoCC.hostPlatform.isDarwin;
+
+    # The bundle ships JNA natives for every OS, so auditTmpdir finds Linux ELF
+    # objects and calls patchelf, which does not exist on Darwin.
+    noAuditTmpdir = stdenvNoCC.hostPlatform.isDarwin;
+
+    desktopItems = lib.optionals stdenvNoCC.hostPlatform.isLinux [
       (makeDesktopItem {
         name = "eclipse-mat";
         exec = "eclipse-mat";
@@ -64,38 +91,54 @@ stdenvNoCC.mkDerivation (
       })
     ];
 
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p $out
-      cp -r mat $out/mat
-
-      patchelf --set-interpreter ${bintools.dynamicLinker} $out/mat/MemoryAnalyzer
-
-      # Pass -configuration so that settings are written to ~/.eclipse-mat/<version>
-      # instead of the read-only store path.
-      makeWrapper $out/mat/MemoryAnalyzer $out/bin/eclipse-mat \
-        --prefix PATH : ${lib.makeBinPath [ jdk ]} \
-        --set JAVA_HOME ${jdk.home} \
-        --prefix LD_LIBRARY_PATH : ${
-          lib.makeLibraryPath [
-            glib
-            gtk3
-            libxtst
-            webkitgtk_4_1
-          ]
-        } \
-        --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH" \
-        --add-flags "-configuration \$HOME/.eclipse-mat/${finalAttrs.version}/configuration"
-
-      unzip -j -q mat/plugins/org.eclipse.mat.ui.rcp_*.jar "icons/memory_analyzer_*.png" -d icons
-      for size in 32 48 64 128 256; do
-        install -Dm444 icons/memory_analyzer_$size.png \
-          $out/share/icons/hicolor/''${size}x''${size}/apps/eclipse-mat.png
-      done
-
-      runHook postInstall
-    '';
+    installPhase =
+      if stdenvNoCC.hostPlatform.isDarwin then
+        ''
+          runHook preInstall
+
+          mkdir -p $out/Applications
+          cp -R MemoryAnalyzer.app $out/Applications/
+
+          makeWrapper $out/Applications/MemoryAnalyzer.app/Contents/MacOS/MemoryAnalyzer $out/bin/eclipse-mat \
+            --prefix PATH : ${lib.makeBinPath [ jdk ]} \
+            --set JAVA_HOME ${jdk.home} \
+            --add-flags "-configuration \$HOME/.eclipse-mat/${finalAttrs.version}/configuration"
+
+          runHook postInstall
+        ''
+      else
+        ''
+          runHook preInstall
+
+          mkdir -p $out
+          cp -r mat $out/mat
+
+          patchelf --set-interpreter ${bintools.dynamicLinker} $out/mat/MemoryAnalyzer
+
+          # Pass -configuration so that settings are written to ~/.eclipse-mat/<version>
+          # instead of the read-only store path.
+          makeWrapper $out/mat/MemoryAnalyzer $out/bin/eclipse-mat \
+            --prefix PATH : ${lib.makeBinPath [ jdk ]} \
+            --set JAVA_HOME ${jdk.home} \
+            --prefix LD_LIBRARY_PATH : ${
+              lib.makeLibraryPath [
+                glib
+                gtk3
+                libxtst
+                webkitgtk_4_1
+              ]
+            } \
+            --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH" \
+            --add-flags "-configuration \$HOME/.eclipse-mat/${finalAttrs.version}/configuration"
+
+          unzip -j -q mat/plugins/org.eclipse.mat.ui.rcp_*.jar "icons/memory_analyzer_*.png" -d icons
+          for size in 32 48 64 128 256; do
+            install -Dm444 icons/memory_analyzer_$size.png \
+              $out/share/icons/hicolor/''${size}x''${size}/apps/eclipse-mat.png
+          done
+
+          runHook postInstall
+        '';
 
     meta = {
       description = "Fast and feature-rich Java heap analyzer";
@@ -116,7 +159,7 @@ stdenvNoCC.mkDerivation (
       license = lib.licenses.epl20;
       mainProgram = "eclipse-mat";
       maintainers = [ lib.maintainers.ktor ];
-      platforms = [ "x86_64-linux" ];
+      platforms = lib.attrNames sources;
     };
   }
 )
