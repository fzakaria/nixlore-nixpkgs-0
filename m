From: "Travis Kinney" <travis@traviskinney.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] raindrop: init at 5.7.9
Date: Sun, 02 Aug 2026 00:25:52 +0000
Message-ID: <548272.patch.1b67d588c432@nixpkgs.nixlore.dev>
In-Reply-To: <548272@nixpkgs.nixlore.dev>
References: <548272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548272/commits/1b67d588c4320a9a57155292f0da1ec652f50e30
X-GitHub-Login: travisty-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/raindrop/package.nix  | 135 ++++++++++++++++++++++++++
 pkgs/by-name/ra/raindrop/sources.json |   9 ++
 pkgs/by-name/ra/raindrop/update.sh    |  50 ++++++++++
 3 files changed, 194 insertions(+)
 create mode 100644 pkgs/by-name/ra/raindrop/package.nix
 create mode 100644 pkgs/by-name/ra/raindrop/sources.json
 create mode 100755 pkgs/by-name/ra/raindrop/update.sh

diff --git a/pkgs/by-name/ra/raindrop/package.nix b/pkgs/by-name/ra/raindrop/package.nix
new file mode 100644
index 000000000000..cbbc3e8748f9
--- /dev/null
+++ b/pkgs/by-name/ra/raindrop/package.nix
@@ -0,0 +1,135 @@
+{
+  asar,
+  buildNpmPackage,
+  copyDesktopItems,
+  electron,
+  fetchFromGitHub,
+  lib,
+  makeDesktopItem,
+  makeWrapper,
+}:
+let
+  sources = lib.importJSON ./sources.json;
+  inherit (sources) version;
+
+  webapp = buildNpmPackage {
+    pname = "raindrop-webapp";
+    inherit version;
+
+    src = fetchFromGitHub {
+      owner = "raindropio";
+      repo = "app";
+      rev = sources.webappRev;
+      hash = sources.webappHash;
+    };
+
+    npmDepsHash = sources.webappNpmHash;
+
+    npmBuildScript = "build:electron";
+
+    # The post-install script for @sentry/cli tries to download a native binary
+    # which won't work in the Nix sandbox, and we don't want the telemetry anyway.
+    env.SENTRYCLI_SKIP_DOWNLOAD = "1";
+
+    installPhase = ''
+      runHook preInstall
+      mkdir -p $out
+      cp -r dist/electron/prod/* $out/
+      runHook postInstall
+    '';
+  };
+in
+buildNpmPackage {
+  pname = "raindrop";
+  inherit version;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "raindropio";
+    repo = "desktop";
+    rev = sources.desktopRev;
+    hash = sources.desktopHash;
+  };
+
+  npmDepsHash = sources.desktopNpmHash;
+
+  makeCacheWritable = true;
+  dontNpmBuild = true;
+
+  env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+
+  # The "0.0.0" placeholder is normally replaced by electron-builder at
+  # release time. We skip that process, so we have to patch it ourselves.
+  postPatch = ''
+    substituteInPlace package.json \
+      --replace-fail '"version": "0.0.0"' '"version": "${version}"'
+  '';
+
+  nativeBuildInputs = [
+    asar
+    copyDesktopItems
+    makeWrapper
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/raindrop
+
+    # The path must match how the desktop app references the webapp submodule.
+    mkdir -p app/webapp/dist/electron/prod
+    cp package.json app/
+    cp -r src app/
+    cp -r ${webapp}/* app/webapp/dist/electron/prod/
+    cp -r node_modules app/
+
+    # --ignore-scripts prevents post-install hooks from running (and failing).
+    npm prune --prefix app --omit=dev --ignore-scripts 2>/dev/null || true
+
+    asar pack app $out/share/raindrop/app.asar
+
+    for size in 16 32 48 64 128 256 512; do
+      install -Dm 644 "build/linux/''${size}x''${size}.png" \
+        "$out/share/icons/hicolor/''${size}x''${size}/apps/raindrop.png"
+    done
+
+    makeWrapper ${lib.getExe electron} $out/bin/raindrop \
+      --add-flags $out/share/raindrop/app.asar \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
+      --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
+      --set-default ELECTRON_IS_DEV 0 \
+      --inherit-argv0
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "raindrop";
+      icon = "raindrop";
+      exec = "raindrop %U";
+      desktopName = "Raindrop.io";
+      genericName = "Bookmark Manager";
+      comment = "All-in-one bookmark manager";
+      categories = [
+        "Archiving"
+        "Utility"
+      ];
+      startupWMClass = "Raindrop.io";
+      mimeTypes = [ "x-scheme-handler/rnio" ];
+    })
+  ];
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "All-in-one bookmark manager";
+    homepage = "https://raindrop.io";
+    changelog = "https://github.com/raindropio/desktop/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ travisty- ];
+    mainProgram = "raindrop";
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/by-name/ra/raindrop/sources.json b/pkgs/by-name/ra/raindrop/sources.json
new file mode 100644
index 000000000000..3cabe6ca1149
--- /dev/null
+++ b/pkgs/by-name/ra/raindrop/sources.json
@@ -0,0 +1,9 @@
+{
+  "version": "5.7.9",
+  "desktopRev": "v5.7.9",
+  "desktopHash": "sha256-l80wujoB+tTDg6sE13ilnu/RQxHqqwPDukO+nIfznec=",
+  "desktopNpmHash": "sha256-+m9Fvt3NCvf0DBe/79sPWOgiewfZC4XOV4O7p76uSy8=",
+  "webappRev": "c062e549efc885beaf630e433102f6a2cbbee6b0",
+  "webappHash": "sha256-PrxE2RL+1nEcLPxe5uRHpibokFxzRH+gZqpkw9imeaY=",
+  "webappNpmHash": "sha256-UP3E6ZXRSGJlP+j7qidf2jRSQ3v07ymMhJHm+FvGjQA="
+}
diff --git a/pkgs/by-name/ra/raindrop/update.sh b/pkgs/by-name/ra/raindrop/update.sh
new file mode 100755
index 000000000000..6f5e517a438c
--- /dev/null
+++ b/pkgs/by-name/ra/raindrop/update.sh
@@ -0,0 +1,50 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl git jq nix prefetch-npm-deps
+# shellcheck shell=bash
+
+# Regenerates the hashes in sources.json. Pass a version to pin a
+# release, or no arguments to auto-detect the latest GitHub release.
+
+# Usage: ./update.sh [version]
+
+set -euo pipefail
+
+root="$(git rev-parse --show-toplevel)"
+
+# Outputs the source hash (SRI) and npm deps hash (SRI).
+prefetch() {
+  local this hash path
+  this="$(nix-prefetch-url --unpack --print-path --type sha256 "$1" 2>/dev/null)"
+  hash="$(head -1 <<< "$this")"
+  path="$(tail -1 <<< "$this")"
+  nix hash convert --hash-algo sha256 "$hash"
+  prefetch-npm-deps "${path}/package-lock.json" 2>/dev/null | tail -1
+}
+
+version="${1:-}"
+if [ -z "$version" ]; then
+  version="$(curl -fsSL 'https://api.github.com/repos/raindropio/desktop/releases/latest' | jq -r '.tag_name | ltrimstr("v")')"
+fi
+
+echo "Updating raindrop to v${version}..."
+
+# The webapp is a Git submodule of desktop; the Contents API returns the commit SHA it's pinned to.
+webapp_rev="$(curl -fsSL "https://api.github.com/repos/raindropio/desktop/contents/webapp?ref=v${version}" | jq -r '.sha')"
+
+echo "  Fetching desktop..."
+readarray -t desktop < <(prefetch "https://github.com/raindropio/desktop/archive/refs/tags/v${version}.tar.gz")
+
+echo "  Fetching webapp..."
+readarray -t webapp < <(prefetch "https://github.com/raindropio/app/archive/${webapp_rev}.tar.gz")
+
+jq -n \
+  --arg version "$version" \
+  --arg desktopRev "v${version}" \
+  --arg desktopHash "${desktop[0]}" \
+  --arg desktopNpmHash "${desktop[1]}" \
+  --arg webappRev "$webapp_rev" \
+  --arg webappHash "${webapp[0]}" \
+  --arg webappNpmHash "${webapp[1]}" \
+  '$ARGS.named' > "$root/pkgs/by-name/ra/raindrop/sources.json"
+
+echo "Updated sources.json to v${version}"
