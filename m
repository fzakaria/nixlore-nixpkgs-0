From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] isabelle: properly fix and package vscodium
Date: Tue, 04 Aug 2026 02:11:12 +0000
Message-ID: <549004.patch.e992e70b8712@nixpkgs.nixlore.dev>
In-Reply-To: <549004@nixpkgs.nixlore.dev>
References: <549004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549004/commits/e992e70b87125807923737031c1e011d5f92c46b
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/generic.nix | 43 ++++++++++-------
 pkgs/by-name/is/isabelle/package.nix         | 46 +++++++++++++++---
 pkgs/by-name/is/isabelle/vscodium.nix        | 49 ++++++++++++++++++++
 3 files changed, 114 insertions(+), 24 deletions(-)
 create mode 100644 pkgs/by-name/is/isabelle/vscodium.nix

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index 61a7e73570e6..4967ff7c170d 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -70,6 +70,8 @@
   useVSCodeRipgrep ? false,
   hasVsceSign ? false,
   patchVSCodePath ? true,
+  appDir ? "app",
+  installExecutable ? true,
 
   # Populate passthru.tests
   tests,
@@ -326,22 +328,27 @@ stdenv.mkDerivation (
     + (
       if stdenv.hostPlatform.isDarwin then
         ''
-          mkdir -p "$out/Applications/${longName}.app" "$out/bin"
+          mkdir -p "$out/Applications/${longName}.app"
           cp -r ./* "$out/Applications/${longName}.app"
-          ln -s "$out/Applications/${longName}.app/Contents/Resources/app/bin/${sourceExecutableName}" "$out/bin/${executableName}"
+        ''
+        + lib.optionalString installExecutable ''
+          mkdir -p "$out/bin"
+          ln -s "$out/Applications/${longName}.app/Contents/Resources/${appDir}/bin/${sourceExecutableName}" "$out/bin/${executableName}"
         ''
       else
         (
           ''
-            mkdir -p "$out/lib/${libraryName}" "$out/bin"
+            mkdir -p "$out/lib/${libraryName}"
             cp -r ./* "$out/lib/${libraryName}"
-
+          ''
+          + lib.optionalString installExecutable ''
+            mkdir -p "$out/bin"
             ln -s "$out/lib/${libraryName}/bin/${sourceExecutableName}" "$out/bin/${executableName}"
           ''
           # These are named vscode.png, vscode-insiders.png, etc to match the name in upstream *.deb packages.
           + ''
             mkdir -p "$out/share/pixmaps"
-            icon_file="$out/lib/${libraryName}/resources/app/resources/linux/code.png"
+            icon_file="$out/lib/${libraryName}/resources/${appDir}/resources/linux/code.png"
             cp "$icon_file" "$out/share/pixmaps/${iconName}.png"
 
             # Dynamically determine size of icon and place in appropriate directory
@@ -360,8 +367,8 @@ stdenv.mkDerivation (
         # in the first place.
         # Also remove prebuilt Copilot binaries that seemingly have been added by accident.
         + ''
-          rm -rf $out/lib/${libraryName}/resources/app/node_modules/vscode-encrypt
-          rm -rf $out/lib/${libraryName}/resources/app/node_modules/@github/copilot-linuxmusl*
+          rm -rf $out/lib/${libraryName}/resources/${appDir}/node_modules/vscode-encrypt
+          rm -rf $out/lib/${libraryName}/resources/${appDir}/node_modules/@github/copilot-linuxmusl*
         ''
     )
     + ''
@@ -406,13 +413,13 @@ stdenv.mkDerivation (
         # disable update checks
         ''
           tmpProductJson="$(mktemp)"
-          jq 'del(.updateUrl, .backupUpdateUrl)' resources/app/product.json > "$tmpProductJson"
-          mv "$tmpProductJson" resources/app/product.json
+          jq 'del(.updateUrl, .backupUpdateUrl)' resources/${appDir}/product.json > "$tmpProductJson"
+          mv "$tmpProductJson" resources/${appDir}/product.json
         ''
         # this is a fix for "save as root" functionality
         + ''
-          packed="resources/app/node_modules.asar"
-          unpacked="resources/app/node_modules"
+          packed="resources/${appDir}/node_modules.asar"
+          unpacked="resources/${appDir}/node_modules"
           asar extract "$packed" "$unpacked"
           substituteInPlace $unpacked/@vscode/sudo-prompt/index.js \
             --replace-fail "/usr/bin/pkexec" "/run/wrappers/bin/pkexec" \
@@ -434,13 +441,13 @@ stdenv.mkDerivation (
               # 1.129 moved node_modules back into app.asar, shipping native
               # binaries in the asar.unpacked directory like before 1.94
               if lib.versionAtLeast vscodeVersion "1.129.0" then
-                "Contents/Resources/app/node_modules.asar.unpacked"
+                "Contents/Resources/${appDir}/node_modules.asar.unpacked"
               else if lib.versionAtLeast vscodeVersion "1.94.0" then
-                "Contents/Resources/app/node_modules"
+                "Contents/Resources/${appDir}/node_modules"
               else
-                "Contents/Resources/app/node_modules.asar.unpacked"
+                "Contents/Resources/${appDir}/node_modules.asar.unpacked"
             else
-              "resources/app/node_modules";
+              "resources/${appDir}/node_modules";
 
           # see https://www.npmjs.com/package/@vscode/ripgrep-universal?activeTab=code
           ripgrepSystem =
@@ -487,11 +494,11 @@ stdenv.mkDerivation (
       ''
       # restore original vsce-sign, which has integrity checks
       + (lib.optionalString hasVsceSign ''
-        cp -r ./resources/app/node_modules/@vscode/vsce-sign/bin/vsce-sign "$out/lib/vscode/resources/app/node_modules/@vscode/vsce-sign/bin/vsce-sign"
+        cp -r ./resources/${appDir}/node_modules/@vscode/vsce-sign/bin/vsce-sign "$out/lib/vscode/resources/${appDir}/node_modules/@vscode/vsce-sign/bin/vsce-sign"
         patchelf \
           --add-needed ${lib.getLib openssl}/lib/libssl.so.3 \
-          $out/lib/vscode/resources/app/node_modules/@vscode/vsce-sign/bin/vsce-sign
-        chmod +x $out/lib/vscode/resources/app/node_modules/@vscode/vsce-sign/bin/vsce-sign
+          $out/lib/vscode/resources/${appDir}/node_modules/@vscode/vsce-sign/bin/vsce-sign
+        chmod +x $out/lib/vscode/resources/${appDir}/node_modules/@vscode/vsce-sign/bin/vsce-sign
       '')
     );
 
diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index 51fc19e743ab..69c827ebd6a0 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -25,7 +25,8 @@
   isabelle-components,
   symlinkJoin,
   fetchhg,
-  electron,
+  callPackage,
+  writeTextFile,
   writableTmpDirAsHomeHook,
 }:
 
@@ -136,6 +137,27 @@ let
         };
       };
 
+  # Isabelle requires it's own version of vscodium, patched with support
+  # for it's unique charsets
+  vscodium = callPackage ./vscodium.nix { };
+
+  vscodium-settings = writeTextFile {
+    name = "vscodium-settings";
+    text =
+      if stdenv.hostPlatform.isDarwin then
+        ''
+          ISABELLE_VSCODIUM_HOME="${vscodium}/Applications"
+          ISABELLE_VSCODIUM_ELECTRON="$ISABELLE_VSCODIUM_HOME/VSCodium.app/Contents/MacOS/Electron"
+          ISABELLE_VSCODIUM_RESOURCES="$ISABELLE_VSCODIUM_HOME/VSCodium.app/Contents/Resources"
+        ''
+      else
+        ''
+          ISABELLE_VSCODIUM_HOME="${vscodium}/lib/vscode"
+          ISABELLE_VSCODIUM_ELECTRON="$ISABELLE_VSCODIUM_HOME/electron"
+          ISABELLE_VSCODIUM_RESOURCES="$ISABELLE_VSCODIUM_HOME/resources"
+        '';
+    destination = "/etc/settings";
+  };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "isabelle";
@@ -251,6 +273,10 @@ stdenv.mkDerivation (finalAttrs: {
     done
     rm -rf contrib/*/src
 
+    substituteInPlace etc/components \
+      --replace-fail 'contrib/vscodium-1.105.17075' '${vscodium-settings}'
+    rm -rf contrib/vscodium-*
+
     substituteInPlace lib/Tools/env \
       --replace-fail /usr/bin/env ${coreutils}/bin/env
 
@@ -273,10 +299,6 @@ stdenv.mkDerivation (finalAttrs: {
     done
     patchelf --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) contrib/bash_process-*/${platform}/bash_process
 
-    ln -sf ${electron}/bin/electron contrib/vscodium-*/*/electron
-    rm contrib/vscodium-*/*/*.so{,.*}
-    rm contrib/vscodium-*/*/chrome*
-
     for d in contrib/kodkodi-*/jni/${platform}; do
       patchelf --set-rpath "${
         lib.concatStringsSep ":" [
@@ -351,10 +373,22 @@ stdenv.mkDerivation (finalAttrs: {
         "Math"
       ];
     })
+    (makeDesktopItem {
+      name = "isabelle_vscodium";
+      exec = "isabelle vscode";
+      icon = "isabelle";
+      desktopName = "Isabelle (VSCodium)";
+      comment = finalAttrs.meta.description;
+      categories = [
+        "Education"
+        "Science"
+        "Math"
+      ];
+    })
   ];
 
   passthru = {
-    inherit platform;
+    inherit vscodium platform;
     vampire = vampire';
     polyml = polyml';
     cvc5 = cvc5';
diff --git a/pkgs/by-name/is/isabelle/vscodium.nix b/pkgs/by-name/is/isabelle/vscodium.nix
new file mode 100644
index 000000000000..2ce4a16bfdbe
--- /dev/null
+++ b/pkgs/by-name/is/isabelle/vscodium.nix
@@ -0,0 +1,49 @@
+{
+  buildVscode,
+  fetchurl,
+  stdenv,
+  lib,
+  isabelle,
+}:
+
+buildVscode rec {
+  version = "1.105.17075";
+  vscodeVersion = "1.105.1";
+  pname = "vscodium";
+
+  executableName = "electron";
+  longName = "VSCodium";
+  shortName = "vscodium";
+
+  src = fetchurl {
+    url = "https://isabelle.in.tum.de/components/vscodium-${version}.tar.gz";
+    hash = "sha256-sKMUOZP8C0kHcKtH5J4+JaBDAM1kL7DXn+sak6kE8fk=";
+  };
+  sourceRoot =
+    "vscodium-${version}/${isabelle.platform}"
+    + lib.optionalString stdenv.hostPlatform.isDarwin "/VSCodium.app";
+
+  tests = { };
+  commandLineArgs = "";
+  useVSCodeRipgrep = stdenv.hostPlatform.isDarwin;
+  patchVSCodePath = false;
+  updateScript = null;
+  hasVsceSign = false;
+  # isabelle vscodium doesn't properly wrap it's electron, so can't be called directly
+  # instead it is executed through `isabelle vscode`, which calls electron with the proper arguments
+  installExecutable = false;
+  appDir = "vscodium";
+
+  dontFixup = stdenv.hostPlatform.isDarwin;
+
+  meta = {
+    description = "Patched version of vscodium with support for Isabelle specific charsets";
+    homepage = "https://isabelle.in.tum.de/";
+    license = lib.licenses.mit;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = [ lib.maintainers.sempiternal-aurora ];
+    inherit (isabelle.meta) platforms;
+    # requires libc.so.6 and other glibc specifics
+    broken = stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isGnu;
+  };
+}
