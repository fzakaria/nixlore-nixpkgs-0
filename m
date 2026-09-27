From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/62] isabelleComponents.vscodium: init at 1.105.17075
Date: Sun, 27 Sep 2026 12:05:13 +0000
Message-ID: <567461.patch.e7b992418bd9@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/e7b992418bd9a66f24a741867f532273c98e1ab0
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/package.nix          | 24 +++++--
 .../is/isabelleComponents/components.nix      |  1 +
 .../isabelleComponents/vscodium/default.nix   | 68 +++++++++++++++++++
 3 files changed, 86 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/by-name/is/isabelleComponents/vscodium/default.nix

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index 49ad873b2b70..f4c0f30807df 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -14,7 +14,6 @@
   desktopToDarwinBundle,
   isabelleComponents,
   symlinkJoin,
-  electron,
   writableTmpDirAsHomeHook,
 }:
 
@@ -104,10 +103,13 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'contrib/jdk-21.0.9' '${isabelleComponents.jdk.settings}' \
       --replace-fail 'contrib/polyml-5.9.2-2' '${isabelleComponents.polyml.settings}' \
       --replace-fail 'contrib/vampire-4.8' '${isabelleComponents.vampire.settings}' \
-      --replace-fail 'contrib/verit-2021.06.2-rmx-3' '${isabelleComponents.verit.settings}'
+      --replace-fail 'contrib/verit-2021.06.2-rmx-3' '${isabelleComponents.verit.settings}' \
+      --replace-fail 'contrib/vscode_extension-20251205' "# in vscodium settings" \
+      --replace-fail 'contrib/vscodium-${isabelleComponents.vscodium.version}' '${isabelleComponents.vscodium.settings}'
 
     rm -rf contrib/csdp-6.1.1-1 contrib/cvc5-1.2.0-1 contrib/e-3.2 contrib/jdk-21.0.9 \
-           contrib/polyml-5.9.2-2 contrib/vampire-4.8 contrib/verit-2021.06.2-rmx-3
+           contrib/polyml-5.9.2-2 contrib/vampire-4.8 contrib/verit-2021.06.2-rmx-3 \
+           contrib/vscodium-*
 
     substituteInPlace lib/Tools/env \
       --replace-fail /usr/bin/env ${coreutils}/bin/env
@@ -127,10 +129,6 @@ stdenv.mkDerivation (finalAttrs: {
     done
     patchelf --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) contrib/bash_process-*/${platform}/bash_process
 
-    ln -sf ${electron}/bin/electron contrib/vscodium-*/*/electron
-    rm contrib/vscodium-*/*/*.so{,.*}
-    rm contrib/vscodium-*/*/chrome*
-
     for d in contrib/kodkodi-*/jni/${platform}; do
       patchelf --set-rpath "${
         lib.concatStringsSep ":" [
@@ -206,6 +204,18 @@ stdenv.mkDerivation (finalAttrs: {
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
diff --git a/pkgs/by-name/is/isabelleComponents/components.nix b/pkgs/by-name/is/isabelleComponents/components.nix
index 35b4ac8a1620..819a8718847c 100644
--- a/pkgs/by-name/is/isabelleComponents/components.nix
+++ b/pkgs/by-name/is/isabelleComponents/components.nix
@@ -15,4 +15,5 @@ lib.makeScope newScope (self: {
   vampire = self.callPackage ./vampire { };
   verit = self.callPackage ./verit { };
   vscode_extension = self.callPackage ./vscode_extension { };
+  vscodium = self.callPackage ./vscodium { };
 })
diff --git a/pkgs/by-name/is/isabelleComponents/vscodium/default.nix b/pkgs/by-name/is/isabelleComponents/vscodium/default.nix
new file mode 100644
index 000000000000..09fdf8721484
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/vscodium/default.nix
@@ -0,0 +1,68 @@
+{
+  buildVscode,
+  fetchurl,
+  stdenv,
+  lib,
+  addSettings,
+  isabelle,
+  vscode_extension,
+}:
+
+let
+  vscodium = buildVscode rec {
+    version = "1.105.17075";
+    vscodeVersion = "1.105.1";
+    pname = "vscodium";
+
+    executableName = "electron";
+    longName = "VSCodium";
+    shortName = "vscodium";
+
+    src = fetchurl {
+      url = "https://isabelle.in.tum.de/components/vscodium-${version}.tar.gz";
+      hash = "sha256-sKMUOZP8C0kHcKtH5J4+JaBDAM1kL7DXn+sak6kE8fk=";
+    };
+    sourceRoot =
+      "vscodium-${version}/${isabelle.platform}"
+      + lib.optionalString stdenv.hostPlatform.isDarwin "/VSCodium.app";
+
+    tests = { };
+    commandLineArgs = "";
+    useVSCodeRipgrep = stdenv.hostPlatform.isDarwin;
+    patchVSCodePath = false;
+    updateScript = null;
+    hasVsceSign = false;
+    installExecutable = false;
+
+    dontFixup = stdenv.hostPlatform.isDarwin;
+
+    appDir = "vscodium";
+
+    meta = {
+      maintainers = with lib.maintainers; [ sempiternal-aurora ];
+      # Package vendors electron 37, which is EOL
+      knownVulnerabilities = [
+        "CVE-2026-70608: Sandboxed iframe can bypass the allow-popups restriction via the OpenURL navigation path"
+        "CVE-2026-70604: Custom protocol with supportFetchAPI but not corsEnabled allows cross-origin reads"
+      ];
+    };
+  };
+in
+
+addSettings vscodium (
+  finalAttrs:
+  if stdenv.hostPlatform.isDarwin then
+    ''
+      ISABELLE_VSCODE_VSIX="${vscode_extension.vsix}"
+      ISABELLE_VSCODIUM_HOME="${finalAttrs.finalPackage}/Applications"
+      ISABELLE_VSCODIUM_ELECTRON="$ISABELLE_VSCODIUM_HOME/VSCodium.app/Contents/MacOS/Electron"
+      ISABELLE_VSCODIUM_RESOURCES="$ISABELLE_VSCODIUM_HOME/VSCodium.app/Contents/Resources"
+    ''
+  else
+    ''
+      ISABELLE_VSCODE_VSIX="${vscode_extension.vsix}"
+      ISABELLE_VSCODIUM_HOME="${finalAttrs.finalPackage}/lib/vscode"
+      ISABELLE_VSCODIUM_ELECTRON="$ISABELLE_VSCODIUM_HOME/electron"
+      ISABELLE_VSCODIUM_RESOURCES="$ISABELLE_VSCODIUM_HOME/resources"
+    ''
+)
