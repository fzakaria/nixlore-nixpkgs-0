From: "Karol Broda" <karol.broda@titanom.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Mon, 12 Jan 2026 14:27:54 +0000
Message-ID: <479368.patch.451a4234db8f@nixpkgs.nixlore.dev>
In-Reply-To: <479368@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368/commits/451a4234db8f7d6a5bad9020ef82eb81d19067d9
X-GitHub-Login: karol-broda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Alice ✨🌙 Luna <alice@liquidnya.dev>
Co-authored-by: Gutyina Gergő <gutyina.gergo.2@gmail.com>
---
 pkgs/by-name/hy/hytale-launcher/package.nix | 156 ++++++++++++++++++++
 pkgs/by-name/hy/hytale-launcher/pin.json    |   7 +
 pkgs/by-name/hy/hytale-launcher/update.sh   |  51 +++++++
 3 files changed, 214 insertions(+)
 create mode 100644 pkgs/by-name/hy/hytale-launcher/package.nix
 create mode 100644 pkgs/by-name/hy/hytale-launcher/pin.json
 create mode 100755 pkgs/by-name/hy/hytale-launcher/update.sh

diff --git a/pkgs/by-name/hy/hytale-launcher/package.nix b/pkgs/by-name/hy/hytale-launcher/package.nix
new file mode 100644
index 000000000000..23846db7aa44
--- /dev/null
+++ b/pkgs/by-name/hy/hytale-launcher/package.nix
@@ -0,0 +1,156 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  buildFHSEnv,
+  makeWrapper,
+  makeDesktopItem,
+  writeScript,
+  gtk3,
+  nss,
+  libsecret,
+  libsoup_3,
+  gdk-pixbuf,
+  glib,
+  webkitgtk_4_1,
+  xdg-utils,
+  temurin-bin-25,
+  libGL,
+  alsa-lib,
+  udev,
+  libx11,
+  libxcursor,
+  libxrandr,
+  libxi,
+  icu,
+  openssl,
+  version ? null,
+  hytaleHashes ? null,
+}:
+
+let
+  sources = lib.importJSON ./pin.json;
+
+  finalVersion = if version != null then version else sources.version;
+  finalHytaleHashes = if hytaleHashes != null then hytaleHashes else sources.hashes;
+
+  # TODO: add icon once a stable versioned source is available
+  desktopItem = makeDesktopItem {
+    name = "hytale-launcher";
+    desktopName = "Hytale Launcher";
+    exec = "hytale-launcher";
+    comment = "Official launcher for Hytale";
+    categories = [ "Game" ];
+    terminal = false;
+    startupWMClass = "com.hypixel.HytaleLauncher";
+  };
+
+  os = if stdenv.hostPlatform.system == "x86_64-linux" then "linux" else "darwin";
+  arch = if stdenv.hostPlatform.system == "x86_64-linux" then "amd64" else "arm64";
+
+  src = fetchzip {
+    url = "https://launcher.hytale.com/builds/release/${os}/${arch}/hytale-launcher-${finalVersion}.zip";
+    hash =
+      finalHytaleHashes.${stdenv.hostPlatform.system}
+        or (throw "unsupported system: ${stdenv.hostPlatform.system}");
+    stripRoot = false;
+  };
+
+  fhsEnv = buildFHSEnv {
+    pname = "hytale-launcher";
+    version = finalVersion;
+
+    targetPkgs = pkgs: [
+      # launcher dependencies (webkit/tauri)
+      gtk3
+      nss
+      libsecret
+      libsoup_3
+      gdk-pixbuf
+      glib
+      webkitgtk_4_1
+      xdg-utils
+      # graphics
+      libGL
+      # audio
+      alsa-lib
+      # input/display
+      udev
+      libx11
+      libxcursor
+      libxrandr
+      libxi
+      # .NET runtime dependencies :(
+      icu
+      openssl
+      # misc
+      stdenv.cc.cc.lib
+    ];
+
+    runScript = "${src}/hytale-launcher";
+
+    extraBwrapArgs = [
+      "--setenv __NV_DISABLE_EXPLICIT_SYNC 1"
+      "--setenv WEBKIT_DISABLE_DMABUF_RENDERER 1"
+      # taken from the flatpak at https://launcher.hytale.com/builds/release/linux/amd64/hytale-launcher-latest.flatpak
+      "--setenv WEBKIT_DISABLE_COMPOSITING_MODE 1"
+      "--setenv DESKTOP_STARTUP_ID com.hypixel.HytaleLauncher"
+      "--setenv JAVA_HOME ${temurin-bin-25}"
+    ];
+
+    extraInstallCommands = ''
+      mkdir -p $out/share/applications
+      cp ${desktopItem}/share/applications/*.desktop $out/share/applications/
+    '';
+
+    passthru = {
+      inherit src;
+      updateScript = ./update.sh;
+    };
+
+    meta = {
+      description = "Official launcher for Hytale";
+      longDescription = ''
+        Official launcher for Hytale, an upcoming block-based game from Hypixel Studios.
+
+        Note: The launcher's built-in auto-update mechanism will not work on NixOS
+        due to the immutable nature of the Nix store. You may see an error message
+        about "failed to remove existing executable: read-only file system", this
+        is expected and the launcher will continue to work. Updates must be applied
+        by updating the nixpkgs package.
+      '';
+      homepage = "https://hytale.com";
+      license = lib.licenses.unfree;
+      maintainers = with lib.maintainers; [
+        gepbird
+        karol-broda
+        liquidnya
+      ];
+      mainProgram = "hytale-launcher";
+      platforms = [
+        "x86_64-linux"
+        "aarch64-darwin"
+      ];
+      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    };
+  };
+
+  darwinPackage = stdenv.mkDerivation {
+    pname = "hytale-launcher";
+    version = finalVersion;
+    inherit src;
+
+    nativeBuildInputs = [ makeWrapper ];
+
+    installPhase = ''
+      runHook preInstall
+      mkdir -p "$out/Applications" "$out/bin"
+      cp -r hytale-launcher.app "$out/Applications/"
+      makeWrapper "$out/Applications/hytale-launcher.app/Contents/MacOS/hytale-launcher" "$out/bin/hytale-launcher"
+      runHook postInstall
+    '';
+
+    inherit (fhsEnv) passthru meta;
+  };
+in
+if stdenv.hostPlatform.isDarwin then darwinPackage else fhsEnv
diff --git a/pkgs/by-name/hy/hytale-launcher/pin.json b/pkgs/by-name/hy/hytale-launcher/pin.json
new file mode 100644
index 000000000000..48eeb81ff7bd
--- /dev/null
+++ b/pkgs/by-name/hy/hytale-launcher/pin.json
@@ -0,0 +1,7 @@
+{
+  "version": "2026.03.03-a4f6003",
+  "hashes": {
+    "x86_64-linux": "sha256-AiNtOekw3LxhIX4WLlmO3lTvC0RWkueQ1+aWhugX3Aw=",
+    "aarch64-darwin": "sha256-nhSraSCxuXyI29+ge9biwoUZiiWn6eHMBnQVIwkXWXU="
+  }
+}
diff --git a/pkgs/by-name/hy/hytale-launcher/update.sh b/pkgs/by-name/hy/hytale-launcher/update.sh
new file mode 100755
index 000000000000..d705e925da29
--- /dev/null
+++ b/pkgs/by-name/hy/hytale-launcher/update.sh
@@ -0,0 +1,51 @@
+#!/usr/bin/env nix-shell
+#!nix-shell --pure -I nixpkgs=./. -i bash -p bash curl cacert jq nix nix-prefetch
+
+launcherJson=$(curl -s https://launcher.hytale.com/version/release/launcher.json)
+
+function launcherJq() {
+  echo "$launcherJson" | jq --raw-output "$@"
+}
+
+latestVersion=$(launcherJq '.version')
+if [[ $latestVersion == "$UPDATE_NIX_OLD_VERSION" ]]; then
+  echo "package is up-to-date"
+  exit 0
+fi
+
+function selectUrlAndHash() {
+  local os="$1"
+  local arch="$2"
+  # shellcheck disable=SC2016
+  launcherJq --arg os "$os" --arg arch "$arch" '[.download_url[$os][$arch].url, .download_url[$os][$arch].sha256] | join(" ")'
+}
+
+function prefetch() {
+  nix store prefetch-file --json --hash-type sha256 "$@" | jq --raw-output '[.hash, .storePath] | join(" ")'
+}
+
+function fetchzipFile() {
+  local file="$1"
+  shift
+  # keep a reference to the store path to keep it in the sandbox
+  derivationArgs="{ src = builtins.storePath $(echo -n "$file" | jq -Rsa '.'); }"
+  nix-prefetch -I nixpkgs=./. --quiet fetchzip --url "file://$file" --derivationArgs --expr "$derivationArgs" "$@"
+}
+
+function update() {
+  local system="$1"
+  shift
+  read -r url expectedHash < <(selectUrlAndHash "$@")
+  read -r _zipHash zipPath < <(prefetch --expected-hash "$expectedHash" "$url")
+  hash=$(fetchzipFile "$zipPath" --no-stripRoot)
+
+  currentPin="$(dirname "${BASH_SOURCE[0]}")/pin.json"
+  newPin=$(mktemp)
+  jq --arg ver "$latestVersion" --arg sys "$system" --arg hash "$hash" \
+     '.version = $ver | .hashes[$sys] = $hash' \
+     "$currentPin" > "$newPin"
+  mv "$newPin" "$currentPin"
+}
+
+update "x86_64-linux" "linux" "amd64"
+update "aarch64-darwin" "darwin" "arm64"
