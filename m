From: "first-uninteresting-username" <janekmusin@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] slick: init at 2.0.166
Date: Sun, 22 Nov 2026 20:43:00 +0000
Message-ID: <591836.patch.b93af75cc441@nixpkgs.nixlore.dev>
In-Reply-To: <591836@nixpkgs.nixlore.dev>
References: <591836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591836/commits/b93af75cc4416af0ba49a35f3ab8719f49777b1f
X-GitHub-Login: first-uninteresting-username
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/sl/slick/node-modules.nix |  53 ++++++++
 pkgs/by-name/sl/slick/package.nix      | 166 +++++++++++++++++++++++++
 pkgs/by-name/sl/slick/update.sh        |  23 ++++
 3 files changed, 242 insertions(+)
 create mode 100644 pkgs/by-name/sl/slick/node-modules.nix
 create mode 100644 pkgs/by-name/sl/slick/package.nix
 create mode 100755 pkgs/by-name/sl/slick/update.sh

diff --git a/pkgs/by-name/sl/slick/node-modules.nix b/pkgs/by-name/sl/slick/node-modules.nix
new file mode 100644
index 000000000000..cd68a7d8dfca
--- /dev/null
+++ b/pkgs/by-name/sl/slick/node-modules.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenvNoCC,
+  slick,
+  bun,
+  writableTmpDirAsHomeHook,
+}:
+stdenvNoCC.mkDerivation {
+  pname = "${slick.pname}-node-modules";
+  inherit (slick) version src;
+
+  impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [
+    "GIT_PROXY_COMMAND"
+    "SOCKS_SERVER"
+  ];
+
+  nativeBuildInputs = [
+    bun
+    writableTmpDirAsHomeHook
+  ];
+
+  dontConfigure = true;
+  dontFixup = true;
+
+  buildPhase = ''
+    runHook preBuild
+
+    export BUN_INSTALL_CACHE_DIR=$(mktemp -d)
+
+    bun install \
+      --cpu="*" \
+      --os="*" \
+      --force \
+      --frozen-lockfile \
+      --ignore-scripts \
+      --linker=hoisted \
+      --no-progress
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -R node_modules $out
+
+    runHook postInstall
+  '';
+
+  outputHash = "sha256-ky1bFuC7cBKN15RtZcUWmwxlAL3h/Q9NhuTSbPwXTLU=";
+  outputHashAlgo = "sha256";
+  outputHashMode = "recursive";
+}
diff --git a/pkgs/by-name/sl/slick/package.nix b/pkgs/by-name/sl/slick/package.nix
new file mode 100644
index 000000000000..27f153bc7f40
--- /dev/null
+++ b/pkgs/by-name/sl/slick/package.nix
@@ -0,0 +1,166 @@
+{
+  lib,
+  stdenv,
+  callPackage,
+  fetchFromGitHub,
+  nodejs_24,
+  jq,
+  makeWrapper,
+  makeDesktopItem,
+  copyDesktopItems,
+  electron_45,
+  git,
+  slack,
+}:
+let
+  electron = electron_45;
+
+  slackResources =
+    if stdenv.hostPlatform.isDarwin then
+      "${slack}/Applications/Slack.app/Contents/Resources"
+    else
+      "${slack}/lib/slack/resources";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "slick";
+  version = "2.0.166";
+
+  src = fetchFromGitHub {
+    owner = "3kh0";
+    repo = "slick";
+    tag = "v${lib.versions.patch finalAttrs.version}";
+    hash = "sha256-j5Ax9cCaitk9Bi6Z6L0OfzJiWwxLpTnvFuZoQsl9kXo=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+  __darwinAllowLocalNetworking = true;
+
+  # Disable the macOS Slack updater, it tries to replace Slack.app,
+  # which is in the read-only store and updated by nixpkgs
+  postPatch = ''
+    substituteInPlace src/desktop/slackUpdater.ts \
+      --replace-fail "if (!MAC) {" "if (true) {"
+  '';
+
+  node-modules = callPackage ./node-modules.nix { slick = finalAttrs.finalPackage; };
+
+  nativeBuildInputs = [
+    nodejs_24
+    jq
+    makeWrapper
+    copyDesktopItems
+  ];
+
+  env = {
+    SLICK_BUILD = lib.versions.patch finalAttrs.version;
+    SLICK_VERSION = finalAttrs.version;
+    ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+  };
+
+  configurePhase = ''
+    runHook preConfigure
+
+    cp -R ${finalAttrs.node-modules} node_modules
+    chmod -R u+w node_modules
+    patchShebangs node_modules
+
+    runHook postConfigure
+  '';
+
+  preBuild = ''
+    upstreamElectron=$(jq -r '.devDependencies.electron' package.json | tr -d '^~' | cut -d. -f1)
+    if [ "$upstreamElectron" != "${lib.versions.major electron.version}" ]; then
+      echo "ERROR: upstream expects Electron $upstreamElectron, nixpkgs provides ${electron.version}"
+      exit 1
+    fi
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    node scripts/build.ts desktop
+
+    runHook postBuild
+  '';
+
+  doCheck = true;
+
+  nativeCheckInputs = [ git ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    export NODE_OPTIONS='--test-skip-pattern="code pack"${lib.optionalString stdenv.hostPlatform.isDarwin " --test-skip-pattern=\"stages and waits for explicit apply\" --test-skip-pattern=\"installs a staged update\" --test-skip-pattern=\"failed provenance cleans staging\""}'
+    npm test
+
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    resources=$out/share/slick/resources
+    mkdir -p $resources
+    cp -r dist/desktop $resources/app
+    cp -r dist/desktop/slick.js dist/desktop/monaco $resources/
+    cp -r themes $resources/themes
+    cp -r assets/tray $resources/tray
+
+    for size in 16 32 64 128 256 512 1024; do
+      install -Dm644 assets/desktop-linux/$size.png \
+        $out/share/icons/hicolor/''${size}x''${size}/apps/dev.slick.Slick.png
+    done
+    install -Dm644 assets/desktop.svg $out/share/icons/hicolor/scalable/apps/dev.slick.Slick.svg
+
+    makeWrapper ${lib.getExe electron} $out/bin/slick \
+      --add-flags $resources/app \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
+      --set-default SLICK_SLACK_RESOURCES ${slackResources} \
+      --set SLICK_RESOURCES_PATH $resources \
+      --set SLICK_CODE_UPDATES 0
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  desktopItems = lib.optionals stdenv.hostPlatform.isLinux [
+    (makeDesktopItem {
+      name = "dev.slick.Slick";
+      desktopName = "Slick";
+      genericName = "Slack client";
+      comment = finalAttrs.meta.description;
+      exec = "slick %U";
+      icon = "dev.slick.Slick";
+      startupWMClass = "Slick";
+      mimeTypes = [ "x-scheme-handler/slack" ];
+      categories = [
+        "Network"
+        "InstantMessaging"
+        "Chat"
+      ];
+    })
+  ];
+
+  meta = {
+    description = "Slack desktop client mod adding plugins and themes";
+    homepage = "https://slickclient.net/";
+    changelog = "https://github.com/3kh0/slick/releases/tag/${finalAttrs.src.tag}";
+    # Slick's own code is GPL-3.0, but it runs Slack's unfree app bundle
+    license = with lib.licenses; [
+      gpl3Only
+      unfree
+    ];
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryNativeCode
+    ];
+    maintainers = with lib.maintainers; [ first-uninteresting-username ];
+    mainProgram = "slick";
+    inherit (slack.meta) platforms;
+    broken =
+      slack ? electronVersion
+      && lib.versions.major slack.electronVersion != lib.versions.major electron.version;
+  };
+})
diff --git a/pkgs/by-name/sl/slick/update.sh b/pkgs/by-name/sl/slick/update.sh
new file mode 100755
index 000000000000..38eea7c1ceb3
--- /dev/null
+++ b/pkgs/by-name/sl/slick/update.sh
@@ -0,0 +1,23 @@
+#!/usr/bin/env nix-shell
+#! nix-shell -i bash -p cacert curl jq nix nix-update
+
+set -euo pipefail
+
+package_dir=$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")
+curl_args=(-sfL ${GITHUB_TOKEN:+-H "Authorization: Bearer $GITHUB_TOKEN"})
+
+tag=$(curl "${curl_args[@]}" https://api.github.com/repos/3kh0/slick/releases/latest | jq -r .tag_name)
+
+electron_major=$(
+  curl "${curl_args[@]}" "https://raw.githubusercontent.com/3kh0/slick/$tag/package.json" |
+    jq -r .devDependencies.electron | tr -d '^~' | cut -d. -f1
+)
+
+if [[ $(nix-instantiate --eval --expr "(import ./. { }) ? electron_$electron_major") != true ]]; then
+  echo "slick $tag needs electron_$electron_major, which is not in nixpkgs yet" >&2
+  exit 1
+fi
+
+sed -i -E "s/electron_[0-9]+/electron_$electron_major/g" "$package_dir/package.nix"
+
+nix-update slick --version "2.0.${tag#v}" --subpackage node-modules
