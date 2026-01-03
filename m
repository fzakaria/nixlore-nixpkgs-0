From: "Yuri" <hi@yuri.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beeper: Package for Darwin
Date: Sat, 03 Jan 2026 13:56:29 +0000
Message-ID: <476601.patch.0576f7fc9724@nixpkgs.nixlore.dev>
In-Reply-To: <476601@nixpkgs.nixlore.dev>
References: <476601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476601/commits/0576f7fc9724af8227650be631c9be8284410d1f
X-GitHub-Login: yuri-becker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beeper/darwin.nix  | 30 ++++++++++++
 pkgs/by-name/be/beeper/linux.nix   | 50 +++++++++++++++++++
 pkgs/by-name/be/beeper/package.nix | 77 +++++-------------------------
 pkgs/by-name/be/beeper/sources.nix | 33 +++++++++++++
 pkgs/by-name/be/beeper/update.sh   | 57 ++++++++++++++++++++++
 5 files changed, 181 insertions(+), 66 deletions(-)
 create mode 100644 pkgs/by-name/be/beeper/darwin.nix
 create mode 100644 pkgs/by-name/be/beeper/linux.nix
 create mode 100644 pkgs/by-name/be/beeper/sources.nix
 create mode 100755 pkgs/by-name/be/beeper/update.sh

diff --git a/pkgs/by-name/be/beeper/darwin.nix b/pkgs/by-name/be/beeper/darwin.nix
new file mode 100644
index 000000000000..aeeb1f1ff7cc
--- /dev/null
+++ b/pkgs/by-name/be/beeper/darwin.nix
@@ -0,0 +1,30 @@
+{
+  stdenvNoCC,
+  meta,
+  passthru,
+  pname,
+  src,
+  version,
+  unzip,
+}:
+stdenvNoCC.mkDerivation {
+  inherit
+    meta
+    passthru
+    pname
+    src
+    version
+    ;
+
+  sourceRoot = ".";
+  nativeBuildInputs = [ unzip ];
+  dontBuild = true;
+  dontFixup = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/Applications
+    cp -R "Beeper Desktop.app" $out/Applications/
+    runHook postInstall
+  '';
+}
diff --git a/pkgs/by-name/be/beeper/linux.nix b/pkgs/by-name/be/beeper/linux.nix
new file mode 100644
index 000000000000..fdbe93bfcf3b
--- /dev/null
+++ b/pkgs/by-name/be/beeper/linux.nix
@@ -0,0 +1,50 @@
+{
+  appimageTools,
+  makeWrapper,
+  meta,
+  passthru,
+  pname,
+  src,
+  version,
+}:
+let
+  appimageContents = appimageTools.extract {
+    inherit pname src version;
+
+    postExtract = ''
+      # disable creating a desktop file and icon in the home folder during runtime
+      linuxConfigFilename=$out/resources/app/build/main/linux-*.mjs
+      echo "export function registerLinuxConfig() {}" > $linuxConfigFilename
+
+      # disable auto update
+      sed -i 's/[^=]*\.auto_update_disabled/true/' $out/resources/app/build/main/main-entry-*.mjs
+
+      # prevent updates
+      sed -i -E 's/executeDownload\([^)]+\)\{/executeDownload(){return;/g' $out/resources/app/build/main/main-entry-*.mjs
+
+      # hide version status element on about page otherwise a error message is shown
+      sed -i '$ a\.subview-prefs-about > div:nth-child(2) {display: none;}' $out/resources/app/build/renderer/PrefsPanes-*.css
+    '';
+  };
+in
+appimageTools.wrapAppImage {
+  inherit
+    meta
+    passthru
+    pname
+    version
+    ;
+  src = appimageContents;
+  extraPkgs = pkgs: [ pkgs.libsecret ];
+
+  extraInstallCommands = ''
+    install -Dm 644 ${appimageContents}/beepertexts.png $out/share/icons/hicolor/512x512/apps/beepertexts.png
+    install -Dm 644 ${appimageContents}/beepertexts.desktop -t $out/share/applications/
+    substituteInPlace $out/share/applications/beepertexts.desktop --replace-fail "AppRun" "beeper"
+
+    . ${makeWrapper}/nix-support/setup-hook
+    wrapProgram $out/bin/beeper \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}} --no-update" \
+      --set APPIMAGE beeper
+  '';
+}
diff --git a/pkgs/by-name/be/beeper/package.nix b/pkgs/by-name/be/beeper/package.nix
index 5a4f2a4cc8c5..5943c3b3692a 100644
--- a/pkgs/by-name/be/beeper/package.nix
+++ b/pkgs/by-name/be/beeper/package.nix
@@ -1,74 +1,18 @@
 {
   lib,
+  callPackage,
   fetchurl,
-  appimageTools,
-  makeWrapper,
-  writeShellApplication,
-  curl,
-  common-updater-scripts,
+  stdenvNoCC,
 }:
 let
-  pname = "beeper";
-  version = "4.2.367";
-  src = fetchurl {
-    url = "https://beeper-desktop.download.beeper.com/builds/Beeper-${version}-x86_64.AppImage";
-    hash = "sha256-t2knYAy6G/Xd/dOAvqA+wiTa6K//maHiwjY7Apshjhk=";
-  };
-  appimageContents = appimageTools.extract {
-    inherit pname version src;
-
-    postExtract = ''
-      # disable creating a desktop file and icon in the home folder during runtime
-      linuxConfigFilename=$out/resources/app/build/main/linux-*.mjs
-      echo "export function registerLinuxConfig() {}" > $linuxConfigFilename
-
-      # disable auto update
-      sed -i 's/[^=]*\.auto_update_disabled/true/' $out/resources/app/build/main/main-entry-*.mjs
-
-      # prevent updates
-      sed -i -E 's/executeDownload\([^)]+\)\{/executeDownload(){return;/g' $out/resources/app/build/main/main-entry-*.mjs
-
-      # hide version status element on about page otherwise a error message is shown
-      sed -i '$ a\.subview-prefs-about > div:nth-child(2) {display: none;}' $out/resources/app/build/renderer/PrefsPanes-*.css
-    '';
-  };
+  inherit (stdenvNoCC.hostPlatform) isDarwin system;
+  sources = import ./sources.nix { inherit fetchurl; };
+  inherit (sources.${system}) src version;
 in
-appimageTools.wrapAppImage {
-  inherit pname version;
-
-  src = appimageContents;
-
-  extraPkgs = pkgs: [ pkgs.libsecret ];
-
-  extraInstallCommands = ''
-    install -Dm 644 ${appimageContents}/beepertexts.png $out/share/icons/hicolor/512x512/apps/beepertexts.png
-    install -Dm 644 ${appimageContents}/beepertexts.desktop -t $out/share/applications/
-    substituteInPlace $out/share/applications/beepertexts.desktop --replace-fail "AppRun" "beeper"
-
-    . ${makeWrapper}/nix-support/setup-hook
-    wrapProgram $out/bin/beeper \
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}} --no-update" \
-      --set APPIMAGE beeper
-  '';
-
-  passthru = {
-    updateScript = lib.getExe (writeShellApplication {
-      name = "update-beeper";
-      runtimeInputs = [
-        curl
-        common-updater-scripts
-      ];
-      text = ''
-        set -o errexit
-        latestLinux="$(curl --silent --output /dev/null --write-out "%{redirect_url}\n" https://api.beeper.com/desktop/download/linux/x64/stable/com.automattic.beeper.desktop)"
-        version="$(echo "$latestLinux" | grep --only-matching --extended-regexp '[0-9]+\.[0-9]+\.[0-9]+')"
-        update-source-version beeper "$version"
-      '';
-    });
-
-    # needed for nix-update
-    inherit src;
-  };
+callPackage (if isDarwin then ./darwin.nix else ./linux.nix) {
+  inherit src version;
+  pname = "beeper";
+  passthru.updateScript = ./update.sh;
 
   meta = {
     description = "Universal chat app";
@@ -79,10 +23,11 @@ appimageTools.wrapAppImage {
     '';
     homepage = "https://beeper.com";
     license = lib.licenses.unfree;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
     maintainers = with lib.maintainers; [
       jshcmpbll
       zh4ngx
     ];
-    platforms = [ "x86_64-linux" ];
+    platforms = builtins.attrNames sources;
   };
 }
diff --git a/pkgs/by-name/be/beeper/sources.nix b/pkgs/by-name/be/beeper/sources.nix
new file mode 100644
index 000000000000..d7cd7f0a0259
--- /dev/null
+++ b/pkgs/by-name/be/beeper/sources.nix
@@ -0,0 +1,33 @@
+# Generated by ./update.sh - do not update manually!
+# Last updated: 2026-01-03
+{ fetchurl }:
+{
+  aarch64-darwin = {
+    version = "4.2.367";
+    src = fetchurl {
+      url = "https://beeper-desktop.download.beeper.com/builds/Beeper-4.2.367-arm64-mac.zip";
+      hash = "sha256-9Vebh5CHo1ZeAbWLpbKMo2j/fwUCUWpng76KDZcSMUw=";
+    };
+  };
+  x86_64-darwin = {
+    version = "4.2.367";
+    src = fetchurl {
+      url = "https://beeper-desktop.download.beeper.com/builds/Beeper-4.2.367-mac.zip";
+      hash = "sha256-bRrsnjuK4iwJNxyW785hI8dIMnTS5HVnLIKO2sqTwV0=";
+    };
+  };
+  aarch64-linux = {
+    version = "4.2.367";
+    src = fetchurl {
+      url = "https://beeper-desktop.download.beeper.com/builds/Beeper-4.2.367-arm64.AppImage";
+      hash = "sha256-lHZHo9Tc1B1Zi9IXT3rBCtqtB7sSEZRMYsP9vPehzXk=";
+    };
+  };
+  x86_64-linux = {
+    version = "4.2.367";
+    src = fetchurl {
+      url = "https://beeper-desktop.download.beeper.com/builds/Beeper-4.2.367-x86_64.AppImage";
+      hash = "sha256-t2knYAy6G/Xd/dOAvqA+wiTa6K//maHiwjY7Apshjhk=";
+    };
+  };
+}
diff --git a/pkgs/by-name/be/beeper/update.sh b/pkgs/by-name/be/beeper/update.sh
new file mode 100755
index 000000000000..8d0693235a2c
--- /dev/null
+++ b/pkgs/by-name/be/beeper/update.sh
@@ -0,0 +1,57 @@
+#!/usr/bin/env nix-shell
+#! nix-shell -i bash --pure -p cacert curl nix
+set -euo pipefail
+cd "$(readlink -e "$(dirname "${BASH_SOURCE[0]}")")"
+
+extract_version () {
+  echo "$1" | grep --only-matching --extended-regexp '[0-9]+\.[0-9]+\.[0-9]+'
+}
+version_hash () {
+  url=$(curl --silent --output /dev/null --write-out '%{redirect_url}\n' "$1")
+  version=$(extract_version "$url")
+  output=$(nix-prefetch-url "$url")
+  hash=$(nix --extra-experimental-features nix-command hash convert "sha256:$output")
+  echo "$url" "$version" "$hash"
+}
+
+read aarch64_darwin_url aarch64_darwin_version aarch64_darwin_hash < <(version_hash https://api.beeper.com/desktop/download/macos/arm64/stable/com.automattic.beeper.desktop)
+read x86_64_darwin_url x86_64_darwin_version x86_64_darwin_hash < <(version_hash https://api.beeper.com/desktop/download/macos/x64/stable/com.automattic.beeper.desktop)
+read aarch64_linux_url aarch64_linux_version aarch64_linux_hash < <(version_hash https://api.beeper.com/desktop/download/linux/arm64/stable/com.automattic.beeper.desktop)
+read x86_64_linux_url x86_64_linux_version x86_64_linux_hash < <(version_hash https://api.beeper.com/desktop/download/linux/x64/stable/com.automattic.beeper.desktop)
+
+
+cat >sources.nix <<EOF
+# Generated by ./update.sh - do not update manually!
+# Last updated: $(date +%F)
+{ fetchurl }:
+{
+  aarch64-darwin = {
+    version = "$aarch64_darwin_version";
+    src = fetchurl {
+      url = "$aarch64_darwin_url";
+      hash = "$aarch64_darwin_hash";
+    };
+  };
+  x86_64-darwin = {
+    version = "$x86_64_darwin_version";
+    src = fetchurl {
+      url = "$x86_64_darwin_url";
+      hash = "$x86_64_darwin_hash";
+    };
+  };
+  aarch64-linux = {
+    version = "$aarch64_linux_version";
+    src = fetchurl {
+      url = "$aarch64_linux_url";
+      hash = "$aarch64_linux_hash";
+    };
+  };
+  x86_64-linux = {
+    version = "$x86_64_linux_version";
+    src = fetchurl {
+      url = "$x86_64_linux_url";
+      hash = "$x86_64_linux_hash";
+    };
+  };
+}
+EOF
