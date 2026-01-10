From: "Ludovic Vanasse" <mail@ludovicvanasse.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tracecompass: init at 11.2.0
Date: Sat, 10 Jan 2026 19:03:14 +0000
Message-ID: <478786.patch.2697b466c21b@nixpkgs.nixlore.dev>
In-Reply-To: <478786@nixpkgs.nixlore.dev>
References: <478786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478786/commits/2697b466c21baf98cf3fd8f67075e25343499bce
X-GitHub-Login: lvanasse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tracecompass/package.nix | 181 +++++++++++++++++++++++
 pkgs/by-name/tr/tracecompass/update.sh   |  61 ++++++++
 2 files changed, 242 insertions(+)
 create mode 100644 pkgs/by-name/tr/tracecompass/package.nix
 create mode 100755 pkgs/by-name/tr/tracecompass/update.sh

diff --git a/pkgs/by-name/tr/tracecompass/package.nix b/pkgs/by-name/tr/tracecompass/package.nix
new file mode 100644
index 000000000000..199a5925c708
--- /dev/null
+++ b/pkgs/by-name/tr/tracecompass/package.nix
@@ -0,0 +1,181 @@
+{
+  coreutils,
+  fetchurl,
+  fontconfig,
+  freetype,
+  glib,
+  gsettings-desktop-schemas,
+  gtk3,
+  jdk21,
+  lib,
+  libx11,
+  libxrender,
+  libxtst,
+  makeDesktopItem,
+  makeWrapper,
+  imagemagick,
+  shared-mime-info,
+  stdenv,
+  testers,
+  webkitgtk_4_1,
+  xvfb-run,
+  zlib,
+}:
+
+let
+  version = "11.2.0";
+  buildId = "20251212-2003";
+  archiveName = "trace-compass-${version}-${buildId}-linux.gtk.x86_64.tar.gz";
+
+  desktopItem = makeDesktopItem {
+    name = "tracecompass";
+    exec = "tracecompass";
+    icon = "tracecompass";
+    comment = "Trace Compass";
+    desktopName = "Trace Compass";
+    categories = [
+      "Development"
+      "Profiling"
+    ];
+  };
+in
+stdenv.mkDerivation (finalAttrs: rec {
+  pname = "tracecompass";
+  inherit version;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Use the upstream RCP release tarball; building Trace Compass from source
+  # would require a much heavier Eclipse/Tycho build pipeline.
+  src = fetchurl {
+    url = "https://download.eclipse.org/tracecompass/releases/${version}/rcp/${archiveName}";
+    hash = "sha256-QNJAJkgpV8v94IJx/jnQQ5HhX0kuASET3ywa/nfhsEs=";
+  };
+
+  sourceRoot = "trace-compass";
+
+  nativeBuildInputs = [
+    makeWrapper
+    imagemagick
+  ];
+
+  postPatch = ''
+        substituteInPlace tracecompass.ini \
+          --replace-fail '-vmargs' "-vm
+    ${lib.getExe jdk21}
+    -vmargs"
+  '';
+
+  dontBuild = true;
+  dontConfigure = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -r . $out/trace-compass
+
+    patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" $out/trace-compass/tracecompass
+
+    mkdir -p $out/bin
+    makeWrapper $out/trace-compass/tracecompass $out/bin/tracecompass \
+      --prefix PATH : ${lib.makeBinPath [ jdk21 ]} \
+      --set JAVA_HOME ${jdk21} \
+      --prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          fontconfig
+          freetype
+          glib
+          gtk3
+          libx11
+          libxrender
+          libxtst
+          webkitgtk_4_1
+          zlib
+        ]
+      } \
+      --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH" \
+      --set-default GDK_BACKEND x11 \
+      --run 'if [[ " $* " != *" -configuration "* ]]; then
+         set -- -configuration "$HOME/.tracecompass/${version}/configuration" "$@"
+       fi'
+
+
+    mkdir -p $out/share/applications
+    cp ${desktopItem}/share/applications/* $out/share/applications
+
+    for size in 16 24 32 48 64 128 256; do
+      dir="$out/share/icons/hicolor/''${size}x''${size}/apps"
+      mkdir -p "$dir"
+      magick icon.xpm -resize "''${size}x''${size}" \
+        "$dir/tracecompass.png"
+    done
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = ./update.sh;
+    tests.smoke = testers.runCommand {
+      name = "tracecompass-smoke-test";
+      nativeBuildInputs = [
+        coreutils
+        xvfb-run
+      ];
+      meta.timeout = 120;
+      script = ''
+        export HOME=$(mktemp -d)
+        export XDG_CACHE_HOME="$HOME/.cache"
+        export XDG_CONFIG_HOME="$HOME/.config"
+
+        workspace="$HOME/workspace"
+        mkdir -p "$workspace"
+        logFile="$workspace/.metadata/.log"
+
+        if timeout 30s xvfb-run -s "-screen 0 1920x1080x24" \
+          ${lib.getExe finalAttrs.finalPackage} \
+            --launcher.suppressErrors \
+            -nosplash \
+            -application org.eclipse.tracecompass.rcp.ui.application \
+            -data "$workspace" \
+            -configuration "$HOME/.tracecompass/${version}/configuration" \
+            -vmargs -Djava.awt.headless=true
+        then
+          echo "Trace Compass exited before the timeout" >&2
+          if [ -f "$logFile" ]; then
+            cat "$logFile" >&2
+          fi
+          exit 1
+        else
+          status=$?
+          if [ "$status" -ne 124 ]; then
+            echo "Trace Compass failed with status $status" >&2
+            if [ -f "$logFile" ]; then
+              cat "$logFile" >&2
+            fi
+            exit $status
+          fi
+        fi
+
+        touch $out
+      '';
+    };
+  };
+
+  meta = with lib; {
+    description = "Eclipse Trace Compass trace event analyzer";
+    longDescription = ''
+      Trace Compass is an Eclipse application for analyzing and visualizing traces and logs.
+      It helps diagnose performance issues in the Linux kernel, Android, and other systems
+      by understanding what the system is doing over time.
+    '';
+    homepage = "https://www.eclipse.org/tracecompass/";
+    changelog = "https://github.com/eclipse-tracecompass/org.eclipse.tracecompass/wiki/New_In_Trace_Compass";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = licenses.epl20;
+    maintainers = with maintainers; [ lvanasse ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "tracecompass";
+  };
+})
diff --git a/pkgs/by-name/tr/tracecompass/update.sh b/pkgs/by-name/tr/tracecompass/update.sh
new file mode 100755
index 000000000000..73b243136c10
--- /dev/null
+++ b/pkgs/by-name/tr/tracecompass/update.sh
@@ -0,0 +1,61 @@
+#!/usr/bin/env bash
+
+set -euo pipefail
+
+SCRIPT_DIR="$(cd -- "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
+REPO_ROOT="$SCRIPT_DIR/../../../.."
+
+if [[ -z ${IN_NIX_SHELL:-} ]]; then
+  cmd=(bash "$0" "$@")
+  exec nix-shell -I "nixpkgs=$REPO_ROOT" -p bash curl gnused gnugrep coreutils common-updater-scripts nix \
+    --command "$(printf '%q ' "${cmd[@]}")"
+fi
+
+cd "$REPO_ROOT"
+
+RELEASES_ROOT="https://download.eclipse.org/tracecompass/releases"
+
+latest_version=$(
+  curl -fsSL "${RELEASES_ROOT}/" \
+    | grep -oP "/tracecompass/releases/\\K[0-9.]+(?=')" \
+    | grep -E '[0-9]' \
+    | sort -V \
+    | sed -n '$p'
+)
+
+if [[ -z ${latest_version:-} ]]; then
+  echo "Failed to detect latest Trace Compass release version from ${RELEASES_ROOT}" >&2
+  exit 1
+fi
+
+release_page=$(curl -fsSL "${RELEASES_ROOT}/${latest_version}/rcp/")
+latest_build=$(
+  printf "%s" "$release_page" \
+    | grep -oP "trace-compass-${latest_version}-\\K[0-9]{8}-[0-9]{4}(?=-linux\\.gtk\\.x86_64\\.tar\\.gz)" \
+    | sort \
+    | sed -n '$p'
+)
+
+if [[ -z ${latest_build:-} ]]; then
+  echo "Failed to detect linux build inside ${RELEASES_ROOT}/${latest_version}/rcp/" >&2
+  exit 1
+fi
+
+version="$latest_version"
+build="$latest_build"
+
+archive="trace-compass-${version}-${build}-linux.gtk.x86_64.tar.gz"
+url="${RELEASES_ROOT}/${version}/rcp/${archive}"
+
+echo "Latest Trace Compass: version=${version}, build=${build}"
+
+base32_hash=$(nix-prefetch-url --type sha256 "$url")
+hash=$(nix hash to-sri --type sha256 "$base32_hash")
+
+update-source-version tracecompass "$version" "$hash" \
+  --file=pkgs/by-name/tr/tracecompass/package.nix \
+  --ignore-same-version
+
+sed -i -E "0,/buildId = \"[^\"]+\";/s//buildId = \"$build\";/" pkgs/by-name/tr/tracecompass/package.nix
+
+echo "Updated tracecompass to $version ($build)"
