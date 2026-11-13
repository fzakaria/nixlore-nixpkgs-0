From: "Ephemeral" <ephemeral.those316@slmails.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] morphe-desktop: init at 2.5.0
Date: Fri, 13 Nov 2026 15:34:29 +0000
Message-ID: <587727.patch.251990c6c066@nixpkgs.nixlore.dev>
In-Reply-To: <587727@nixpkgs.nixlore.dev>
References: <587727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587727/commits/251990c6c066136fa1ac982ed32078806b2a4a3e
X-GitHub-Login: Nadim147c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 3.5 Flash-Lite


Co-authored-by: Savyasachee Jha <savyajha@users.noreply.github.com>
---
 pkgs/by-name/mo/morphe-desktop/deps.json   | 107 ++++++++++++++++++
 pkgs/by-name/mo/morphe-desktop/package.nix | 119 +++++++++++++++++++++
 pkgs/by-name/mo/morphe-desktop/update.sh   | 110 +++++++++++++++++++
 3 files changed, 336 insertions(+)
 create mode 100644 pkgs/by-name/mo/morphe-desktop/deps.json
 create mode 100644 pkgs/by-name/mo/morphe-desktop/package.nix
 create mode 100755 pkgs/by-name/mo/morphe-desktop/update.sh

diff --git a/pkgs/by-name/mo/morphe-desktop/deps.json b/pkgs/by-name/mo/morphe-desktop/deps.json
new file mode 100644
index 000000000000..4618110ffe52
--- /dev/null
+++ b/pkgs/by-name/mo/morphe-desktop/deps.json
@@ -0,0 +1,107 @@
+{
+  "app_version": "2.5.0",
+  "x86_64-linux": {
+    "skiko-awt": {
+      "url": "https://repo1.maven.org/maven2/org/jetbrains/skiko/skiko-awt/0.150.2/skiko-awt-0.150.2.jar",
+      "sha256": "0w811shmwqhf6j0d92zim12yj4wxfsgaw8ipvjpb9x9im7csjdkb"
+    },
+    "jna": {
+      "url": "https://repo1.maven.org/maven2/net/java/dev/jna/jna/5.19.1/jna-5.19.1.jar",
+      "sha256": "1bpcmxm3xsllhx42qzlpz8967g1gc14vr97fzigmic7nivfl3cag"
+    },
+    "jna-platform": {
+      "url": "https://repo1.maven.org/maven2/net/java/dev/jna/jna-platform/5.19.1/jna-platform-5.19.1.jar",
+      "sha256": "10ig0nkcbvy8hj1wvq247xb8dc12nqj1b1hn9g1c7sa9nksn8f1v"
+    },
+    "oshi-core": {
+      "url": "https://repo1.maven.org/maven2/com/github/oshi/oshi-core/7.8.0/oshi-core-7.8.0.jar",
+      "sha256": "1lxy46bl9hgb23lpnbdp9118k7d65iv25izlvp7fkcsgylznf53i"
+    },
+    "oshi-common": {
+      "url": "https://repo1.maven.org/maven2/com/github/oshi/oshi-common/7.8.0/oshi-common-7.8.0.jar",
+      "sha256": "0z9asv7rwqjs664mbll2bjpbd2pbw4np08s9fqrkfgpg1zip1mg3"
+    },
+    "skiko-awt-runtime": {
+      "url": "https://repo1.maven.org/maven2/org/jetbrains/skiko/skiko-awt-runtime-linux-x64/0.150.2/skiko-awt-runtime-linux-x64-0.150.2.jar",
+      "sha256": "1hn5w4fi4xzq178fk78r6qj6wyrh6mmnlj3frayd0ks66zxgkhf6"
+    }
+  },
+  "aarch64-linux": {
+    "skiko-awt": {
+      "url": "https://repo1.maven.org/maven2/org/jetbrains/skiko/skiko-awt/0.150.2/skiko-awt-0.150.2.jar",
+      "sha256": "0w811shmwqhf6j0d92zim12yj4wxfsgaw8ipvjpb9x9im7csjdkb"
+    },
+    "jna": {
+      "url": "https://repo1.maven.org/maven2/net/java/dev/jna/jna/5.19.1/jna-5.19.1.jar",
+      "sha256": "1bpcmxm3xsllhx42qzlpz8967g1gc14vr97fzigmic7nivfl3cag"
+    },
+    "jna-platform": {
+      "url": "https://repo1.maven.org/maven2/net/java/dev/jna/jna-platform/5.19.1/jna-platform-5.19.1.jar",
+      "sha256": "10ig0nkcbvy8hj1wvq247xb8dc12nqj1b1hn9g1c7sa9nksn8f1v"
+    },
+    "oshi-core": {
+      "url": "https://repo1.maven.org/maven2/com/github/oshi/oshi-core/7.8.0/oshi-core-7.8.0.jar",
+      "sha256": "1lxy46bl9hgb23lpnbdp9118k7d65iv25izlvp7fkcsgylznf53i"
+    },
+    "oshi-common": {
+      "url": "https://repo1.maven.org/maven2/com/github/oshi/oshi-common/7.8.0/oshi-common-7.8.0.jar",
+      "sha256": "0z9asv7rwqjs664mbll2bjpbd2pbw4np08s9fqrkfgpg1zip1mg3"
+    },
+    "skiko-awt-runtime": {
+      "url": "https://repo1.maven.org/maven2/org/jetbrains/skiko/skiko-awt-runtime-linux-arm64/0.150.2/skiko-awt-runtime-linux-arm64-0.150.2.jar",
+      "sha256": "0ndsvx8y5jqvfnsv3qv6rn7dghzh95bfid6yw2lxw2z5qrbl04ma"
+    }
+  },
+  "x86_64-darwin": {
+    "skiko-awt": {
+      "url": "https://repo1.maven.org/maven2/org/jetbrains/skiko/skiko-awt/0.150.2/skiko-awt-0.150.2.jar",
+      "sha256": "0w811shmwqhf6j0d92zim12yj4wxfsgaw8ipvjpb9x9im7csjdkb"
+    },
+    "jna": {
+      "url": "https://repo1.maven.org/maven2/net/java/dev/jna/jna/5.19.1/jna-5.19.1.jar",
+      "sha256": "1bpcmxm3xsllhx42qzlpz8967g1gc14vr97fzigmic7nivfl3cag"
+    },
+    "jna-platform": {
+      "url": "https://repo1.maven.org/maven2/net/java/dev/jna/jna-platform/5.19.1/jna-platform-5.19.1.jar",
+      "sha256": "10ig0nkcbvy8hj1wvq247xb8dc12nqj1b1hn9g1c7sa9nksn8f1v"
+    },
+    "oshi-core": {
+      "url": "https://repo1.maven.org/maven2/com/github/oshi/oshi-core/7.8.0/oshi-core-7.8.0.jar",
+      "sha256": "1lxy46bl9hgb23lpnbdp9118k7d65iv25izlvp7fkcsgylznf53i"
+    },
+    "oshi-common": {
+      "url": "https://repo1.maven.org/maven2/com/github/oshi/oshi-common/7.8.0/oshi-common-7.8.0.jar",
+      "sha256": "0z9asv7rwqjs664mbll2bjpbd2pbw4np08s9fqrkfgpg1zip1mg3"
+    },
+    "skiko-awt-runtime": {
+      "url": "https://repo1.maven.org/maven2/org/jetbrains/skiko/skiko-awt-runtime-macos-x64/0.150.2/skiko-awt-runtime-macos-x64-0.150.2.jar",
+      "sha256": "15pzrly9yw4r6v2aq773039m2zb90xwf7037cyiankg9fqx1yyzp"
+    }
+  },
+  "aarch64-darwin": {
+    "skiko-awt": {
+      "url": "https://repo1.maven.org/maven2/org/jetbrains/skiko/skiko-awt/0.150.2/skiko-awt-0.150.2.jar",
+      "sha256": "0w811shmwqhf6j0d92zim12yj4wxfsgaw8ipvjpb9x9im7csjdkb"
+    },
+    "jna": {
+      "url": "https://repo1.maven.org/maven2/net/java/dev/jna/jna/5.19.1/jna-5.19.1.jar",
+      "sha256": "1bpcmxm3xsllhx42qzlpz8967g1gc14vr97fzigmic7nivfl3cag"
+    },
+    "jna-platform": {
+      "url": "https://repo1.maven.org/maven2/net/java/dev/jna/jna-platform/5.19.1/jna-platform-5.19.1.jar",
+      "sha256": "10ig0nkcbvy8hj1wvq247xb8dc12nqj1b1hn9g1c7sa9nksn8f1v"
+    },
+    "oshi-core": {
+      "url": "https://repo1.maven.org/maven2/com/github/oshi/oshi-core/7.8.0/oshi-core-7.8.0.jar",
+      "sha256": "1lxy46bl9hgb23lpnbdp9118k7d65iv25izlvp7fkcsgylznf53i"
+    },
+    "oshi-common": {
+      "url": "https://repo1.maven.org/maven2/com/github/oshi/oshi-common/7.8.0/oshi-common-7.8.0.jar",
+      "sha256": "0z9asv7rwqjs664mbll2bjpbd2pbw4np08s9fqrkfgpg1zip1mg3"
+    },
+    "skiko-awt-runtime": {
+      "url": "https://repo1.maven.org/maven2/org/jetbrains/skiko/skiko-awt-runtime-macos-arm64/0.150.2/skiko-awt-runtime-macos-arm64-0.150.2.jar",
+      "sha256": "1v3vdj0bvxc3ib0cmhrx7crwnljqgamw670129a29xqrlngm3smb"
+    }
+  }
+}
diff --git a/pkgs/by-name/mo/morphe-desktop/package.nix b/pkgs/by-name/mo/morphe-desktop/package.nix
new file mode 100644
index 000000000000..479db4d6934a
--- /dev/null
+++ b/pkgs/by-name/mo/morphe-desktop/package.nix
@@ -0,0 +1,119 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  jre,
+  makeDesktopItem,
+  copyDesktopItems,
+  makeWrapper,
+  unzip,
+  imagemagick,
+  wrapGAppsHook3,
+  fontconfig,
+  libGL,
+}:
+
+let
+  dependencies = lib.importJSON ./deps.json;
+  dependenciesJars = map fetchurl (lib.attrValues dependencies.${stdenvNoCC.hostPlatform.system});
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "morphe-desktop";
+  version = "2.5.0";
+
+  src = fetchurl {
+    url = "https://github.com/MorpheApp/morphe-desktop/releases/download/v${finalAttrs.version}/morphe-desktop-${finalAttrs.version}-all.jar";
+    hash = "sha256-1ku5ahoegxIleDeH4f7fXfbjphqQIshtGlQkMslwRr4=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    imagemagick
+    unzip
+    wrapGAppsHook3
+    makeWrapper
+  ];
+
+  buildInputs = [
+    fontconfig
+    libGL
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      desktopName = "Morphe Desktop";
+      genericName = "Android software patcher";
+      name = "morphe-desktop";
+      exec = "morphe-desktop";
+      icon = "morphe-desktop";
+      categories = [ "Utility" ];
+      terminal = false;
+      startupWMClass = "Morphe";
+    })
+  ];
+  dontWrapGApps = true;
+
+  unpackPhase = ''
+    runHook preUnpack
+    unzip $src NOTICE morphe_logo.png
+    runHook postUnpack
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 "$src" "$out/share/morphe-desktop/morphe-desktop.jar"
+    for jar in ${lib.escapeShellArgs dependenciesJars}; do
+      ln -s "$jar" "$out/share/morphe-desktop/$(stripHash "$jar")"
+    done
+    install -Dm644 NOTICE "$out/share/doc/morphe-desktop/NOTICE"
+
+    for size in 16 24 48 64 96 128 256; do
+      mkdir -p "$out/share/icons/hicolor/''${size}x''${size}/apps"
+      magick morphe_logo.png \
+        -background none \
+        -resize "''${size}x''${size}" \
+        "$out/share/icons/hicolor/''${size}x''${size}/apps/morphe-desktop.png"
+    done
+
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    jars=$(printf "%s:" $out/share/morphe-desktop/*)
+    makeWrapper ${lib.getExe jre} "$out/bin/morphe-desktop" \
+      --add-flags "-cp ''${jars%:}" \
+      --add-flags 'app.morphe.MorpheLauncherKt' \
+      --add-flags '--internal-gui-subprocess' \
+      --set _JAVA_AWT_WM_NONREPARENTING 1 \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath finalAttrs.buildInputs} \
+      "''${gappsWrapperArgs[@]}"
+
+    makeWrapper ${lib.getExe jre} "$out/bin/morphe-cli" \
+      --add-flags "-jar $out/share/morphe-desktop/morphe-desktop.jar" \
+      --run ${lib.escapeShellArg ''
+        if [[ "$#" -eq 0 ]]; then
+          exec ${placeholder "out"}/bin/morphe-cli --help
+        fi
+      ''}
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Application that patches Android applications";
+    homepage = "https://morphe.software";
+    changelog = "https://github.com/MorpheApp/morphe-desktop/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    sourceProvenance = [
+      lib.sourceTypes.binaryBytecode
+      lib.sourceTypes.binaryNativeCode
+    ];
+    maintainers = [ lib.maintainers.Nadim147c ];
+    mainProgram = "morphe-desktop";
+    platforms = lib.intersectLists lib.platforms.linux (lib.attrNames dependencies);
+  };
+})
diff --git a/pkgs/by-name/mo/morphe-desktop/update.sh b/pkgs/by-name/mo/morphe-desktop/update.sh
new file mode 100755
index 000000000000..e8dfb230e165
--- /dev/null
+++ b/pkgs/by-name/mo/morphe-desktop/update.sh
@@ -0,0 +1,110 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p coreutils jdk gnused curl nix jq unzip common-updater-scripts
+
+# This script is written by Gemini 3.5 Flash-Lite and edited/verified by human.
+
+set -euo pipefail
+
+REPO="MorpheApp/morphe-desktop"
+echo "Checking latest release for $REPO..."
+
+latest_release="$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sf "https://api.github.com/repos/$REPO/releases/latest")"
+version="$(echo "$latest_release" | jq -r '.tag_name // .name')"
+clean_version="${version#v}"
+
+echo "Latest upstream version: $clean_version"
+
+update-source-version morphe-desktop "$clean_version"
+
+jar_url="$(echo "$latest_release" | jq -r '.assets[]? | select(.name | endswith(".jar")) | .browser_download_url' | head -n 1)"
+
+if [ -z "$jar_url" ] || [ "$jar_url" == "null" ]; then
+  jar_url="https://github.com/$REPO/releases/download/$version/morphe.jar"
+fi
+
+echo "Downloading release jar from $jar_url..."
+tmp_dir="$(mktemp -d)"
+trap 'rm -rf "$tmp_dir"' EXIT
+
+curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sL "$jar_url" -o "$tmp_dir/app.jar"
+
+echo "Extracting BootstrapConstants.class..."
+unzip -q "$tmp_dir/app.jar" "app/morphe/engine/BootstrapConstants.class" -d "$tmp_dir"
+
+CLASS_FILE="$tmp_dir/app/morphe/engine/BootstrapConstants.class"
+if [ ! -f "$CLASS_FILE" ]; then
+  echo "Error: BootstrapConstants.class not found in jar." >&2
+  exit 1
+fi
+
+extract_version() {
+  local field_name="$1"
+  javap -constants "$CLASS_FILE" | grep "$field_name" | sed -E 's/.*"([^"]+)".*/\1/'
+}
+
+fetch_hash() {
+  printf 'Fetching %q...\n' "$1" >&2
+  nix-prefetch-url --type sha256 "$1"
+}
+
+SKIKO_VERSION=$(extract_version "SKIKO_VERSION")
+JNA_VERSION=$(extract_version "JNA_VERSION")
+OSHI_VERSION=$(extract_version "OSHI_VERSION")
+
+TARGETS=(
+  "linux-x64:x86_64-linux"
+  "linux-arm64:aarch64-linux"
+  "macos-x64:x86_64-darwin"
+  "macos-arm64:aarch64-darwin"
+)
+
+# Fetch hashes for platform-neutral dependencies
+SKIKO_AWT_URL="https://repo1.maven.org/maven2/org/jetbrains/skiko/skiko-awt/$SKIKO_VERSION/skiko-awt-$SKIKO_VERSION.jar"
+JNA_URL="https://repo1.maven.org/maven2/net/java/dev/jna/jna/$JNA_VERSION/jna-$JNA_VERSION.jar"
+JNA_PLATFORM_URL="https://repo1.maven.org/maven2/net/java/dev/jna/jna-platform/$JNA_VERSION/jna-platform-$JNA_VERSION.jar"
+OSHI_CORE_URL="https://repo1.maven.org/maven2/com/github/oshi/oshi-core/$OSHI_VERSION/oshi-core-$OSHI_VERSION.jar"
+OSHI_COMMON_URL="https://repo1.maven.org/maven2/com/github/oshi/oshi-common/$OSHI_VERSION/oshi-common-$OSHI_VERSION.jar"
+
+SKIKO_AWT_HASH=$(fetch_hash "$SKIKO_AWT_URL")
+JNA_HASH=$(fetch_hash "$JNA_URL")
+JNA_PLATFORM_HASH=$(fetch_hash "$JNA_PLATFORM_URL")
+OSHI_CORE_HASH=$(fetch_hash "$OSHI_CORE_URL")
+OSHI_COMMON_HASH=$(fetch_hash "$OSHI_COMMON_URL")
+
+# Build per-system JSON structures containing both neutral and runtime dependencies
+SYSTEMS_JSON="{}"
+for pair in "${TARGETS[@]}"; do
+  skiko_target="${pair%%:*}"
+  nix_system="${pair##*:}"
+
+  skiko_runtime_url="https://repo1.maven.org/maven2/org/jetbrains/skiko/skiko-awt-runtime-$skiko_target/$SKIKO_VERSION/skiko-awt-runtime-$skiko_target-$SKIKO_VERSION.jar"
+  skiko_runtime_hash=$(fetch_hash "$skiko_runtime_url")
+
+  system_deps_json=$(jq -n \
+    --arg sa_url "$SKIKO_AWT_URL" --arg sa_hash "$SKIKO_AWT_HASH" \
+    --arg j_url "$JNA_URL" --arg j_hash "$JNA_HASH" \
+    --arg jp_url "$JNA_PLATFORM_URL" --arg jp_hash "$JNA_PLATFORM_HASH" \
+    --arg oc_url "$OSHI_CORE_URL" --arg oc_hash "$OSHI_CORE_HASH" \
+    --arg ocm_url "$OSHI_COMMON_URL" --arg ocm_hash "$OSHI_COMMON_HASH" \
+    --arg sr_url "$skiko_runtime_url" --arg sr_hash "$skiko_runtime_hash" \
+    '{
+      "skiko-awt": { "url": $sa_url, "sha256": $sa_hash },
+      "jna": { "url": $j_url, "sha256": $j_hash },
+      "jna-platform": { "url": $jp_url, "sha256": $jp_hash },
+      "oshi-core": { "url": $oc_url, "sha256": $oc_hash },
+      "oshi-common": { "url": $ocm_url, "sha256": $ocm_hash },
+      "skiko-awt-runtime": { "url": $sr_url, "sha256": $sr_hash }
+    }')
+
+  SYSTEMS_JSON=$(echo "$SYSTEMS_JSON" | jq --arg sys "$nix_system" --argjson deps "$system_deps_json" \
+    '. + {($sys): $deps}')
+done
+
+jq -n \
+  --arg app_ver "$clean_version" \
+  --argjson systems "$SYSTEMS_JSON" \
+  '{
+  app_version: $app_ver
+} + $systems' >./pkgs/by-name/mo/morphe-desktop/deps.json
+
+echo "Successfully updated version to $clean_version and generated deps.json!"
