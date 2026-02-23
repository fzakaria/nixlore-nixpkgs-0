From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proton-pass: add darwin support and update script
Date: Mon, 23 Feb 2026 11:28:51 +0000
Message-ID: <493288.patch.d39196b970f5@nixpkgs.nixlore.dev>
In-Reply-To: <493288@nixpkgs.nixlore.dev>
References: <493288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493288/commits/d39196b970f5eab88b4cace7648579bd7665a176
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proton-pass/package.nix | 104 +++++++++++++++++++-----
 1 file changed, 85 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/pr/proton-pass/package.nix b/pkgs/by-name/pr/proton-pass/package.nix
index c263fab3a324..0fb24191de33 100644
--- a/pkgs/by-name/pr/proton-pass/package.nix
+++ b/pkgs/by-name/pr/proton-pass/package.nix
@@ -6,27 +6,44 @@
   makeWrapper,
   electron,
   asar,
+  _7zz,
+  writeShellScript,
+  common-updater-scripts,
+  curl,
+  jq,
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "proton-pass";
   version = "1.34.2";
 
-  src = fetchurl {
-    url = "https://proton.me/download/pass/linux/x64/proton-pass_${finalAttrs.version}_amd64.deb";
-    hash = "sha256-i5QQ1uzQ2tSDX4I/APL60QcHh9Ovc7ciueRnz7cZUuE=";
-  };
+  src =
+    finalAttrs.passthru.sources.${stdenvNoCC.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}");
+
+  sourceRoot = if stdenvNoCC.hostPlatform.isDarwin then "." else null;
+
+  # NOTE: -snld prevents "ERROR: Dangerous symbolic link path was ignored"
+  # -xr'!*:com.apple.*' prevents macOS extended attributes (e.g. quarantine)
+  # being extracted as bogus files that corrupt the .app bundle.
+  unpackCmd = lib.optionalString stdenvNoCC.hostPlatform.isDarwin "7zz x -snld -xr'!*:com.apple.*' $curSrc";
 
   dontConfigure = true;
   dontBuild = true;
 
-  nativeBuildInputs = [
-    dpkg
-    makeWrapper
-    asar
-  ];
+  nativeBuildInputs =
+    if stdenvNoCC.hostPlatform.isDarwin then
+      [
+        _7zz
+      ]
+    else
+      [
+        dpkg
+        makeWrapper
+        asar
+      ];
 
   # Rebuild the ASAR archive, hardcoding the resourcesPath
-  preInstall = ''
+  preInstall = lib.optionalString stdenvNoCC.hostPlatform.isLinux ''
     asar extract usr/lib/proton-pass/resources/app.asar tmp
     rm usr/lib/proton-pass/resources/app.asar
     substituteInPlace tmp/.webpack/main/index.js \
@@ -35,15 +52,31 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     rm -fr tmp
   '';
 
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/share/proton-pass
-    cp -r usr/share/ $out/
-    cp -r usr/lib/proton-pass/resources/{app.asar,assets} $out/share/proton-pass/
-    runHook postInstall
-  '';
+  installPhase =
+    if stdenvNoCC.hostPlatform.isDarwin then
+      ''
+        runHook preInstall
+
+        mkdir -p $out/Applications
+        cp -R "./ProtonPass_${finalAttrs.version}/Proton Pass.app" $out/Applications
+
+        runHook postInstall
+      ''
+    else
+      ''
+        runHook preInstall
 
-  preFixup = ''
+        mkdir -p $out/share/proton-pass
+        cp -r usr/share/ $out/
+        cp -r usr/lib/proton-pass/resources/{app.asar,assets} $out/share/proton-pass/
+
+        runHook postInstall
+      '';
+
+  # NOTE: Prevent standard fixup from invalidating the code signature on macOS
+  dontFixup = stdenvNoCC.hostPlatform.isDarwin;
+
+  preFixup = lib.optionalString stdenvNoCC.hostPlatform.isLinux ''
     makeWrapper ${lib.getExe electron} $out/bin/proton-pass \
       --add-flags $out/share/proton-pass/app.asar \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
@@ -52,6 +85,38 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       --inherit-argv0
   '';
 
+  passthru = {
+    sources = {
+      "x86_64-linux" = fetchurl {
+        url = "https://proton.me/download/pass/linux/x64/proton-pass_${finalAttrs.version}_amd64.deb";
+        hash = "sha256-i5QQ1uzQ2tSDX4I/APL60QcHh9Ovc7ciueRnz7cZUuE=";
+      };
+      "aarch64-darwin" = fetchurl {
+        url = "https://proton.me/download/pass/macos/ProtonPass_${finalAttrs.version}.dmg";
+        hash = "sha256-oo02IYOKZEsr0+4zimSFkutTGuS63ZvMZTeUTapZrVw=";
+      };
+      "x86_64-darwin" = finalAttrs.passthru.sources."aarch64-darwin";
+    };
+    updateScript = writeShellScript "update-proton-pass" ''
+      set -o errexit
+      export PATH="${
+        lib.makeBinPath [
+          curl
+          jq
+          common-updater-scripts
+        ]
+      }"
+      NEW_VERSION=$(curl --silent https://proton.me/download/PassDesktop/linux/x64/version.json | jq -r '[.Releases[] | select(.CategoryName == "Stable")] | first | .Version')
+      if [[ "${finalAttrs.version}" = "$NEW_VERSION" ]]; then
+          echo "The new version same as the old version."
+          exit 0
+      fi
+      for platform in ${lib.escapeShellArgs finalAttrs.meta.platforms}; do
+        update-source-version "proton-pass" "$NEW_VERSION" --ignore-same-version --source-key="sources.$platform"
+      done
+    '';
+  };
+
   meta = {
     description = "Desktop application for Proton Pass";
     homepage = "https://proton.me/pass";
@@ -60,8 +125,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       luftmensch-luftmensch
       massimogengarelli
       sebtm
+      delafthi
     ];
-    platforms = [ "x86_64-linux" ];
+    platforms = builtins.attrNames finalAttrs.passthru.sources;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     mainProgram = "proton-pass";
   };
