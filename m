From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/62] buildVSCode: add appDir and installExecutable options
Date: Sun, 27 Sep 2026 12:05:00 +0000
Message-ID: <567461.patch.63f35438e8fc@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/63f35438e8fcbdb72d925c4718e13b2c167076a8
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows VSCode tarballs without executable scripts, and different
app directory names under resources to exist. This will be used by
isabelle's bundled vscodium dependency.
---
 pkgs/applications/editors/vscode/generic.nix | 43 ++++++++++++--------
 1 file changed, 25 insertions(+), 18 deletions(-)

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index e6944ef0af41..2c4101472aca 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -71,6 +71,8 @@
   useVSCodeRipgrep ? false,
   hasVsceSign ? false,
   patchVSCodePath ? true,
+  appDir ? "app",
+  installExecutable ? true,
 
   # Populate passthru.tests
   tests,
@@ -330,22 +332,27 @@ stdenv.mkDerivation (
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
@@ -364,8 +371,8 @@ stdenv.mkDerivation (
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
@@ -410,13 +417,13 @@ stdenv.mkDerivation (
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
@@ -444,13 +451,13 @@ stdenv.mkDerivation (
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
@@ -497,11 +504,11 @@ stdenv.mkDerivation (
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
 
