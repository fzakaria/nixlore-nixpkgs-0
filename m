From: "Bohdan Tkachenko" <bohdan@tkachenko.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] antigravity-hub: init at 2.12.2
Date: Mon, 25 May 2026 22:46:58 +0000
Message-ID: <524225.patch.a89bc30a9c73@nixpkgs.nixlore.dev>
In-Reply-To: <524225@nixpkgs.nixlore.dev>
References: <524225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524225/commits/a89bc30a9c73daa959ddf9bd190b0a404fe30ee2
X-GitHub-Login: BohdanTkachenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
Co-Authored-By: Claude Fable 5.1 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01QmmyTLA1NZEP83u9QWQ7kv
---
 pkgs/by-name/an/antigravity-hub/package.nix | 172 ++++++++++++++++++++
 pkgs/by-name/an/antigravity-hub/update.sh   |  31 ++++
 2 files changed, 203 insertions(+)
 create mode 100644 pkgs/by-name/an/antigravity-hub/package.nix
 create mode 100755 pkgs/by-name/an/antigravity-hub/update.sh

diff --git a/pkgs/by-name/an/antigravity-hub/package.nix b/pkgs/by-name/an/antigravity-hub/package.nix
new file mode 100644
index 000000000000..66b9904ccfb9
--- /dev/null
+++ b/pkgs/by-name/an/antigravity-hub/package.nix
@@ -0,0 +1,172 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  alsa-lib,
+  asar,
+  at-spi2-atk,
+  at-spi2-core,
+  atk,
+  autoPatchelfHook,
+  cairo,
+  copyDesktopItems,
+  cups,
+  dbus,
+  expat,
+  glib,
+  gsettings-desktop-schemas,
+  gtk3,
+  libGL,
+  libgbm,
+  libnotify,
+  libpulseaudio,
+  libsecret,
+  libx11,
+  libxcb,
+  libxcomposite,
+  libxdamage,
+  libxext,
+  libxfixes,
+  libxkbcommon,
+  libxrandr,
+  makeDesktopItem,
+  makeShellWrapper,
+  nspr,
+  nss,
+  pango,
+  pipewire,
+  systemd,
+  wrapGAppsHook3,
+}:
+
+let
+  sources = {
+    x86_64-linux = {
+      arch = "x64";
+      hash = "sha256-/C4q9JpFrv7pVYvOVqqku94A1WDTVDV68bg0qd1DzTM=";
+    };
+    aarch64-linux = {
+      arch = "arm";
+      hash = "sha256-cgSbIH0cF5qFJKTc8TxPhtjLulmdhF/cRX3g9/ES6Rg=";
+    };
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "antigravity-hub";
+  version = "2.12.2";
+
+  src =
+    let
+      source =
+        sources.${stdenv.hostPlatform.system}
+          or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+    in
+    fetchurl {
+      url = "https://storage.googleapis.com/antigravity-public/antigravity-hub/${finalAttrs.version}-${finalAttrs.passthru.buildId}/linux-${source.arch}/Antigravity.tar.gz";
+      inherit (source) hash;
+    };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    asar
+    autoPatchelfHook
+    copyDesktopItems
+    makeShellWrapper
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    alsa-lib
+    at-spi2-atk
+    at-spi2-core
+    atk
+    cairo
+    cups
+    dbus
+    expat
+    glib
+    gsettings-desktop-schemas
+    gtk3
+    libgbm
+    libx11
+    libxcb
+    libxcomposite
+    libxdamage
+    libxext
+    libxfixes
+    libxkbcommon
+    libxrandr
+    nspr
+    nss
+    pango
+    systemd
+  ];
+
+  # Loaded with dlopen() by the main binary, so autoPatchelfHook cannot discover them.
+  runtimeDependencies = map lib.getLib [
+    libnotify
+    libpulseaudio
+    libsecret
+    pipewire
+  ];
+  # The bundled ANGLE libraries (libEGL.so, libGLESv2.so) dlopen() the system GL
+  # libraries. runtimeDependencies only applies to executables, so extend the
+  # RUNPATH of every patched ELF file instead.
+  appendRunpaths = [ "${lib.getLib libGL}/lib" ];
+
+  # The wrapper is created in postFixup to add the Wayland flags.
+  dontWrapGApps = true;
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "antigravity-hub";
+      desktopName = "Antigravity";
+      comment = "Manage multiple autonomous agents across independent projects";
+      exec = "antigravity %U";
+      icon = "antigravity";
+      categories = [ "Development" ];
+      mimeTypes = [ "x-scheme-handler/antigravity" ];
+      startupWMClass = "Antigravity";
+    })
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/antigravity
+    cp -r . $out/share/antigravity
+
+    asar extract-file resources/app.asar icon.png
+    install -Dm644 icon.png $out/share/icons/hicolor/512x512/apps/antigravity.png
+
+    runHook postInstall
+  '';
+
+  # wrapGAppsHook3 provides makeBinaryWrapper, which cannot expand the shell
+  # variables in --add-flags, hence makeShellWrapper.
+  postFixup = ''
+    makeShellWrapper $out/share/antigravity/antigravity $out/bin/antigravity \
+      "''${gappsWrapperArgs[@]}" \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
+  '';
+
+  passthru = {
+    # Download URLs embed a build ID next to the version, e.g. `2.12.2-6298742303883264`.
+    buildId = "6298742303883264";
+    updateScript = ./update.sh;
+  };
+
+  meta = {
+    description = "Desktop environment for managing multiple autonomous agents across independent projects";
+    homepage = "https://antigravity.google";
+    changelog = "https://antigravity.google/changelog";
+    downloadPage = "https://antigravity.google/download";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = lib.attrNames sources;
+    mainProgram = "antigravity";
+    maintainers = with lib.maintainers; [ BohdanTkachenko ];
+  };
+})
diff --git a/pkgs/by-name/an/antigravity-hub/update.sh b/pkgs/by-name/an/antigravity-hub/update.sh
new file mode 100755
index 000000000000..76e3462322d5
--- /dev/null
+++ b/pkgs/by-name/an/antigravity-hub/update.sh
@@ -0,0 +1,31 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p bash common-updater-scripts curl jq nix yq-go
+
+set -euo pipefail
+
+packageFile=pkgs/by-name/an/antigravity-hub/package.nix
+manifestUrl=https://antigravity-hub-auto-updater-974169037036.us-central1.run.app/manifest/latest-x64-linux.yml
+
+# Download URLs embed a build ID next to the version, e.g.
+# https://storage.googleapis.com/antigravity-public/antigravity-hub/2.12.2-6298742303883264/linux-x64/Antigravity.AppImage
+manifest=$(curl -sSfL "$manifestUrl")
+read -r latestVersion latestUrl < <(yq '.version + " " + .files[0].url' <<<"$manifest")
+latestBuildId=$(cut -d/ -f6 <<<"$latestUrl" | cut -d- -f2)
+
+currentVersion=$(nix-instantiate --eval --raw -E "with import ./. {}; antigravity-hub.version")
+if [[ "$currentVersion" == "$latestVersion" ]]; then
+    echo "antigravity-hub is up-to-date: $currentVersion"
+    exit 0
+fi
+
+# Bump the version and build ID first so that src.url evaluates to the new downloads.
+sed -i \
+    -e "s/version = \"$currentVersion\";/version = \"$latestVersion\";/" \
+    -e "s/buildId = \"[0-9]*\";/buildId = \"$latestBuildId\";/" \
+    "$packageFile"
+
+for system in x86_64-linux aarch64-linux; do
+    url=$(nix-instantiate --eval --raw --system "$system" -E "with import ./. {}; antigravity-hub.src.url")
+    hash=$(nix store prefetch-file --json "$url" | jq -r .hash)
+    update-source-version antigravity-hub "$latestVersion" "$hash" --system="$system" --ignore-same-version
+done
