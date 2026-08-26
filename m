From: "KintaraVault" <246695982+KintaraVault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] yandex-music: 5.63.1 -> 5.116.3
Date: Wed, 26 Aug 2026 00:25:12 +0000
Message-ID: <556576.patch.71c07afa0aa8@nixpkgs.nixlore.dev>
In-Reply-To: <556576@nixpkgs.nixlore.dev>
References: <556576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556576/commits/71c07afa0aa8ae1536009ef07fe1401370b7bad0
X-GitHub-Login: KintaraVault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch to the official Linux client distributed as an Electron .deb
via the stable update feed on desktop.app.music.yandex.net, replacing
the Windows .exe repack from cucumber-sp/yandex-music-linux. The
repack-specific patches and package options (tray style, dev tools,
custom title bar, vibe animation FPS) are no longer needed, and a
simple update script reading the official latest-linux.yml feed is
added. The tray icon assets, which the official layout places next to
the Electron binary, are packed into app.asar and resolved via
__dirname so the tray icon works with the nixpkgs electron.

Assisted-by: ox-alpha
---
 pkgs/by-name/ya/yandex-music/package.nix  | 122 +++++++---------------
 pkgs/by-name/ya/yandex-music/update.sh    |  71 ++-----------
 pkgs/by-name/ya/yandex-music/ym_info.json |   6 --
 3 files changed, 45 insertions(+), 154 deletions(-)
 delete mode 100644 pkgs/by-name/ya/yandex-music/ym_info.json

diff --git a/pkgs/by-name/ya/yandex-music/package.nix b/pkgs/by-name/ya/yandex-music/package.nix
index f4bc3c210871..baf9e7c0ede3 100644
--- a/pkgs/by-name/ya/yandex-music/package.nix
+++ b/pkgs/by-name/ya/yandex-music/package.nix
@@ -1,122 +1,78 @@
 {
-  fetchurl,
-  stdenvNoCC,
   lib,
+  stdenvNoCC,
+  fetchurl,
+  dpkg,
   makeWrapper,
-  p7zip,
   asar,
-  jq,
-  python3,
   electron,
-  fetchFromGitHub,
-  electronArguments ? "",
-
-  # Whether to enable tray menu by default
-  trayEnabled ? true,
-  # Style of tray: 1 - default style, 2 - mono black, 3 - mono white
-  trayStyle ? 1,
-  # Whether to leave application in tray disregarding of its play state
-  trayAlways ? false,
-  # Whether to enable developers tools
-  devTools ? false,
-  # Vibe animation FPS can be  from 0 (black screen) to any reasonable number.
-  # Recommended 25 - 144. Default 25.
-  vibeAnimationMaxFps ? 25,
-  # Yandex Music's custom Windows-styled titlebar. Also makes the window frameless.
-  customTitleBar ? false,
 }:
-assert lib.assertMsg (trayStyle >= 1 && trayStyle <= 3) "Tray style must be withing 1 and 3";
-assert lib.assertMsg (vibeAnimationMaxFps >= 0) "Vibe animation max FPS must be greater then 0";
+
 stdenvNoCC.mkDerivation rec {
   pname = "yandex-music";
-  version = "5.63.1";
+  version = "5.116.3";
 
-  src = fetchFromGitHub {
-    owner = "cucumber-sp";
-    repo = "yandex-music-linux";
-    # tags are retagged for some bug fixes
-    rev = "066a6c7f503304d2181db04c5ed379a80f9137b8";
-    hash = "sha256-z+gmUG0/7ykF42+OlFGZC268Tj8+vpfgZRYrW4otpfM=";
+  src = fetchurl {
+    url = "https://desktop.app.music.yandex.net/stable/Yandex_Music_amd64_${version}.deb";
+    hash = "sha256-GvjQiwPN0VrD+Os4b8VNMxT5i4HG4izThZmiCpja9Bg=";
   };
 
   nativeBuildInputs = [
-    p7zip
-    asar
-    jq
-    python3
+    dpkg
     makeWrapper
+    asar
   ];
 
-  passthru.updateScript = ./update.sh;
+  dontConfigure = true;
 
-  ymExe =
-    let
-      ym_info = builtins.fromJSON (builtins.readFile ./ym_info.json);
-    in
-    fetchurl {
-      url = ym_info.exe_link;
-      hash = ym_info.exe_hash;
-    };
+  unpackPhase = ''
+    runHook preUnpack
+    dpkg-deb -x "$src" .
+    runHook postUnpack
+  '';
 
   buildPhase = ''
     runHook preBuild
-    bash "./repack.sh" -o "./app" "$ymExe"
+    asar extract "opt/Яндекс Музыка/resources/app.asar" app
+    cp -r "opt/Яндекс Музыка/resources/assets" app/assets
+    substituteInPlace app/index.js \
+      --replace-fail "process.resourcesPath" "__dirname"
+    asar pack app app.asar
     runHook postBuild
   '';
 
-  config =
-    let
-      inherit (lib) optionalString;
-    in
-    ''
-      ELECTRON_ARGS="${electronArguments}"
-      VIBE_ANIMATION_MAX_FPS=${toString vibeAnimationMaxFps}
-    ''
-    + optionalString trayEnabled ''
-      TRAY_ENABLED=${toString trayStyle}
-    ''
-    + optionalString trayAlways ''
-      ALWAYS_LEAVE_TO_TRAY=1
-    ''
-    + optionalString devTools ''
-      DEV_TOOLS=1
-    ''
-    + optionalString customTitleBar ''
-      CUSTOM_TITLE_BAR=1
-    '';
-
   installPhase = ''
     runHook preInstall
 
-    mkdir -p "$out/share/nodejs"
-    mv app/yandex-music.asar "$out/share/nodejs"
-
-    CONFIG_FILE="$out/share/yandex-music.conf"
-    echo "$config" >> "$CONFIG_FILE"
+    install -Dm644 app.asar "$out/share/yandex-music/app.asar"
 
-    install -Dm755 "$src/templates/yandex-music.sh" "$out/bin/yandex-music"
-    substituteInPlace "$out/bin/yandex-music"                                  \
-      --replace-fail "%electron_path%" "${electron}/bin/electron"              \
-      --replace-fail "%asar_path%" "$out/share/nodejs/yandex-music.asar"
+    for size in 16x16 32x32 48x48 64x64 128x128 256x256 512x512; do
+      install -Dm644 \
+        "usr/share/icons/hicolor/$size/apps/yandexmusic.png" \
+        "$out/share/icons/hicolor/$size/apps/yandexmusic.png"
+    done
 
-    wrapProgram "$out/bin/yandex-music"                                        \
-      --set-default YANDEX_MUSIC_CONFIG "$CONFIG_FILE"
+    install -Dm644 usr/share/applications/yandexmusic.desktop \
+      "$out/share/applications/yandex-music.desktop"
+    substituteInPlace "$out/share/applications/yandex-music.desktop" \
+      --replace-fail 'Exec="/opt/Яндекс Музыка/yandexmusic" %U' "Exec=$out/bin/yandex-music %U"
 
-    install -Dm644 "./app/favicon.png" "$out/share/icons/hicolor/48x48/apps/yandex-music.png"
-    install -Dm644 "./app/favicon.svg" "$out/share/icons/hicolor/scalable/apps/yandex-music.svg"
-
-    install -Dm644 "$src/templates/desktop" "$out/share/applications/yandex-music.desktop"
+    makeWrapper "${electron}/bin/electron" "$out/bin/yandex-music" \
+      --add-flags "$out/share/yandex-music/app.asar" \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto}}"
 
     runHook postInstall
   '';
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     description = "Personal recommendations, selections for any occasion and new music";
     homepage = "https://music.yandex.ru/";
-    downloadPage = "https://music.yandex.ru/download/";
-    changelog = "https://github.com/cucumber-sp/yandex-music-linux/releases/tag/v${version}";
+    downloadPage = "https://desktop.app.music.yandex.net/stable/";
     license = lib.licenses.unfree;
-    platforms = lib.platforms.linux;
+    platforms = [ "x86_64-linux" ];
     maintainers = with lib.maintainers; [ shved ];
+    mainProgram = "yandex-music";
   };
 }
diff --git a/pkgs/by-name/ya/yandex-music/update.sh b/pkgs/by-name/ya/yandex-music/update.sh
index 67d11fa7e5e2..b3fe22d6528f 100755
--- a/pkgs/by-name/ya/yandex-music/update.sh
+++ b/pkgs/by-name/ya/yandex-music/update.sh
@@ -1,70 +1,11 @@
 #!/usr/bin/env nix-shell
-#! nix-shell -i bash -p common-updater-scripts fd jq
+#! nix-shell -i bash -p common-updater-scripts curl
 
 set -eou pipefail
 
-OWNER="cucumber-sp"
-REPO="yandex-music-linux"
-URL="https://api.github.com/repos/$OWNER/$REPO"
-RAW="https://raw.githubusercontent.com/$OWNER/$REPO"
+version="$(
+  curl -fsSL https://desktop.app.music.yandex.net/stable/latest-linux.yml |
+    sed -n 's/^version: \(.*\)$/\1/p'
+)"
 
-attrname="yandex-music"
-latest_release="$(curl --silent "$URL/releases/latest")"
-latest_tag="$(curl --silent "$URL/tags?per_page=1")"
-commit_hash="$(jq -r '.[0].commit.sha' <<<"$latest_tag")"
-tag=$(jq -r '.tag_name' <<<"$latest_release")
-# drop 'v' prefix
-version="${tag#v}"
-
-date=$(jq -r '.created_at' <<<"$latest_release")
-# truncate time
-date=${date%T*}
-
-importTree="(let tree = import ./.; in if builtins.isFunction tree then tree {} else tree)"
-
-# Old version with rc part (e.g. 5.61.1rc3)
-oldVersion=$(nix-instantiate --eval -E "with $importTree; $attrname.version" | tr -d '"')
-# Rc part of old version (without "rc) (e.g. 3)
-oldVersionRc="${oldVersion##*rc}"
-
-# If old version does not have "rc" part - assume rc is 0
-if [ "$oldVersionRc" == "$oldVersion" ]; then
-  oldVersionRc="0"
-fi
-# Old version w/o rc part (e.g 5.61.1)
-oldVersion="${oldVersion%%rc*}"
-# Remove "rc" part from new version. There should be no "rc" part at all but
-# better to play it safe.
-version="${version%%rc*}"
-
-rc=""
-
-# If new version is the same as old version - increase rc and format rc part
-if [ "$version" == "$oldVersion" ]; then
-  rc="rc$((oldVersionRc + 1))";
-fi
-
-# update version; otherwise fail
-update-source-version "$attrname" "$version$rc" --ignore-same-hash --rev="$commit_hash"
-
-# set yandex-music dir
-dir="pkgs/by-name/ya/yandex-music"
-
-# download and save new version of 'exe' file
-ym_info=$(curl --silent "$RAW/$commit_hash/utility/version_info.json" |\
-    jq '.ym')
-
-exe_name="$(jq -r '.exe_name' <<<"$ym_info")"
-exe_link="$(jq -r '.exe_link' <<<"$ym_info")"
-exe_sha256="$(jq -r '.exe_sha256' <<<"$ym_info")"
-exe_hash="$(nix-hash --to-sri --type sha256  "$exe_sha256")"
-
-jq '.' > "$dir/ym_info.json" <<- EOJSON ||\
-        echo "Please run the script in the root of the Nixpkgs repo"
-{
-    "version": "$version",
-    "exe_name": "$exe_name",
-    "exe_link": "$exe_link",
-    "exe_hash": "$exe_hash"
-}
-EOJSON
+update-source-version yandex-music "$version"
diff --git a/pkgs/by-name/ya/yandex-music/ym_info.json b/pkgs/by-name/ya/yandex-music/ym_info.json
deleted file mode 100644
index a5e0dfc5e9cc..000000000000
--- a/pkgs/by-name/ya/yandex-music/ym_info.json
+++ /dev/null
@@ -1,6 +0,0 @@
-{
-  "version": "5.63.1",
-  "exe_name": "Yandex_Music_x64_5.63.1.exe",
-  "exe_link": "https://music-desktop-application.s3.yandex.net/stable/Yandex_Music_x64_5.63.1.exe",
-  "exe_hash": "sha256-mGDjo/HjRRWtCGV95vtBwZpUepR/5opy6NQpM3HBVHo="
-}
