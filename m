From: "Bohdan Tkachenko" <bohdant@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antigravity-hub: add darwin support
Date: Thu, 24 Sep 2026 10:42:47 +0000
Message-ID: <566473.patch.f3424b7bc499@nixpkgs.nixlore.dev>
In-Reply-To: <566473@nixpkgs.nixlore.dev>
References: <566473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566473/commits/f3424b7bc499a571d20c65fb90d0c50c7d8b6522
X-GitHub-Login: BohdanTkachenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream publishes signed Antigravity.app bundles as zip archives next to
the Linux tarballs. Package the aarch64-darwin build into
$out/Applications with a wrapper in $out/bin, and skip fixup so the code
signature stays intact.

The update script now also reads the macOS manifest and refuses to update
unless both platforms point at the same version and build ID.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/an/antigravity-hub/package.nix | 83 ++++++++++++++-------
 pkgs/by-name/an/antigravity-hub/update.sh   | 24 ++++--
 2 files changed, 75 insertions(+), 32 deletions(-)

diff --git a/pkgs/by-name/an/antigravity-hub/package.nix b/pkgs/by-name/an/antigravity-hub/package.nix
index 66b9904ccfb9..ec8105d975c0 100644
--- a/pkgs/by-name/an/antigravity-hub/package.nix
+++ b/pkgs/by-name/an/antigravity-hub/package.nix
@@ -31,24 +31,30 @@
   libxrandr,
   makeDesktopItem,
   makeShellWrapper,
+  makeWrapper,
   nspr,
   nss,
   pango,
   pipewire,
   systemd,
+  unzip,
   wrapGAppsHook3,
 }:
 
 let
   sources = {
     x86_64-linux = {
-      arch = "x64";
+      platform = "linux-x64";
       hash = "sha256-/C4q9JpFrv7pVYvOVqqku94A1WDTVDV68bg0qd1DzTM=";
     };
     aarch64-linux = {
-      arch = "arm";
+      platform = "linux-arm";
       hash = "sha256-cgSbIH0cF5qFJKTc8TxPhtjLulmdhF/cRX3g9/ES6Rg=";
     };
+    aarch64-darwin = {
+      platform = "darwin-arm";
+      hash = "sha256-0XWhNL4ssGNB2jJs4OqLgu3PaDaRBwP5hRKAMa1kP5w=";
+    };
   };
 in
 stdenv.mkDerivation (finalAttrs: {
@@ -60,24 +66,30 @@ stdenv.mkDerivation (finalAttrs: {
       source =
         sources.${stdenv.hostPlatform.system}
           or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+      ext = if stdenv.hostPlatform.isDarwin then "zip" else "tar.gz";
     in
     fetchurl {
-      url = "https://storage.googleapis.com/antigravity-public/antigravity-hub/${finalAttrs.version}-${finalAttrs.passthru.buildId}/linux-${source.arch}/Antigravity.tar.gz";
+      url = "https://storage.googleapis.com/antigravity-public/antigravity-hub/${finalAttrs.version}-${finalAttrs.passthru.buildId}/${source.platform}/Antigravity.${ext}";
       inherit (source) hash;
     };
 
   __structuredAttrs = true;
   strictDeps = true;
 
-  nativeBuildInputs = [
-    asar
-    autoPatchelfHook
-    copyDesktopItems
-    makeShellWrapper
-    wrapGAppsHook3
-  ];
+  nativeBuildInputs =
+    lib.optionals stdenv.hostPlatform.isLinux [
+      asar
+      autoPatchelfHook
+      copyDesktopItems
+      makeShellWrapper
+      wrapGAppsHook3
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      makeWrapper
+      unzip
+    ];
 
-  buildInputs = [
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
     at-spi2-atk
     at-spi2-core
@@ -105,21 +117,23 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   # Loaded with dlopen() by the main binary, so autoPatchelfHook cannot discover them.
-  runtimeDependencies = map lib.getLib [
-    libnotify
-    libpulseaudio
-    libsecret
-    pipewire
-  ];
+  runtimeDependencies = lib.optionals stdenv.hostPlatform.isLinux (
+    map lib.getLib [
+      libnotify
+      libpulseaudio
+      libsecret
+      pipewire
+    ]
+  );
   # The bundled ANGLE libraries (libEGL.so, libGLESv2.so) dlopen() the system GL
   # libraries. runtimeDependencies only applies to executables, so extend the
   # RUNPATH of every patched ELF file instead.
-  appendRunpaths = [ "${lib.getLib libGL}/lib" ];
+  appendRunpaths = lib.optionals stdenv.hostPlatform.isLinux [ "${lib.getLib libGL}/lib" ];
 
   # The wrapper is created in postFixup to add the Wayland flags.
   dontWrapGApps = true;
 
-  desktopItems = [
+  desktopItems = lib.optionals stdenv.hostPlatform.isLinux [
     (makeDesktopItem {
       name = "antigravity-hub";
       desktopName = "Antigravity";
@@ -132,17 +146,32 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
-  installPhase = ''
-    runHook preInstall
+  installPhase =
+    if stdenv.hostPlatform.isDarwin then
+      ''
+        runHook preInstall
 
-    mkdir -p $out/share/antigravity
-    cp -r . $out/share/antigravity
+        mkdir -p $out/Applications/Antigravity.app
+        cp -R . $out/Applications/Antigravity.app
+        makeWrapper $out/Applications/Antigravity.app/Contents/MacOS/Antigravity $out/bin/antigravity
 
-    asar extract-file resources/app.asar icon.png
-    install -Dm644 icon.png $out/share/icons/hicolor/512x512/apps/antigravity.png
+        runHook postInstall
+      ''
+    else
+      ''
+        runHook preInstall
 
-    runHook postInstall
-  '';
+        mkdir -p $out/share/antigravity
+        cp -r . $out/share/antigravity
+
+        asar extract-file resources/app.asar icon.png
+        install -Dm644 icon.png $out/share/icons/hicolor/512x512/apps/antigravity.png
+
+        runHook postInstall
+      '';
+
+  # Stripping or patching files inside the app bundle would invalidate its code signature.
+  dontFixup = stdenv.hostPlatform.isDarwin;
 
   # wrapGAppsHook3 provides makeBinaryWrapper, which cannot expand the shell
   # variables in --add-flags, hence makeShellWrapper.
diff --git a/pkgs/by-name/an/antigravity-hub/update.sh b/pkgs/by-name/an/antigravity-hub/update.sh
index 76e3462322d5..76cff914a97c 100755
--- a/pkgs/by-name/an/antigravity-hub/update.sh
+++ b/pkgs/by-name/an/antigravity-hub/update.sh
@@ -4,13 +4,27 @@
 set -euo pipefail
 
 packageFile=pkgs/by-name/an/antigravity-hub/package.nix
-manifestUrl=https://antigravity-hub-auto-updater-974169037036.us-central1.run.app/manifest/latest-x64-linux.yml
+manifestBaseUrl=https://antigravity-hub-auto-updater-974169037036.us-central1.run.app/manifest
 
 # Download URLs embed a build ID next to the version, e.g.
 # https://storage.googleapis.com/antigravity-public/antigravity-hub/2.12.2-6298742303883264/linux-x64/Antigravity.AppImage
-manifest=$(curl -sSfL "$manifestUrl")
-read -r latestVersion latestUrl < <(yq '.version + " " + .files[0].url' <<<"$manifest")
-latestBuildId=$(cut -d/ -f6 <<<"$latestUrl" | cut -d- -f2)
+readManifest() {
+    local manifest url
+    manifest=$(curl -sSfL "$manifestBaseUrl/$1.yml")
+    read -r version url < <(yq '.version + " " + .files[0].url' <<<"$manifest")
+    buildId=$(cut -d/ -f6 <<<"$url" | cut -d- -f2)
+}
+
+# All platforms share one version and build ID, so only update once both
+# manifests agree.
+readManifest latest-x64-linux
+latestVersion=$version
+latestBuildId=$buildId
+readManifest latest-arm64-mac
+if [[ "$version-$buildId" != "$latestVersion-$latestBuildId" ]]; then
+    echo "Linux ($latestVersion-$latestBuildId) and macOS ($version-$buildId) releases differ, not updating" >&2
+    exit 1
+fi
 
 currentVersion=$(nix-instantiate --eval --raw -E "with import ./. {}; antigravity-hub.version")
 if [[ "$currentVersion" == "$latestVersion" ]]; then
@@ -24,7 +38,7 @@ sed -i \
     -e "s/buildId = \"[0-9]*\";/buildId = \"$latestBuildId\";/" \
     "$packageFile"
 
-for system in x86_64-linux aarch64-linux; do
+for system in x86_64-linux aarch64-linux aarch64-darwin; do
     url=$(nix-instantiate --eval --raw --system "$system" -E "with import ./. {}; antigravity-hub.src.url")
     hash=$(nix store prefetch-file --json "$url" | jq -r .hash)
     update-source-version antigravity-hub "$latestVersion" "$hash" --system="$system" --ignore-same-version
