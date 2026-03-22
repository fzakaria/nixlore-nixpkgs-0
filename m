From: "Ian Holloway" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] claude-desktop: init at 1.1.7714
Date: Sun, 22 Mar 2026 01:00:51 +0000
Message-ID: <502081.patch.44e2864f0690@nixpkgs.nixlore.dev>
In-Reply-To: <502081@nixpkgs.nixlore.dev>
References: <502081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502081/commits/44e2864f06902581b6d7474ee12d1848589dd737
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/claude-desktop/package.nix | 67 ++++++++++++++++++++++
 pkgs/by-name/cl/claude-desktop/update.sh   | 32 +++++++++++
 2 files changed, 99 insertions(+)
 create mode 100644 pkgs/by-name/cl/claude-desktop/package.nix
 create mode 100755 pkgs/by-name/cl/claude-desktop/update.sh

diff --git a/pkgs/by-name/cl/claude-desktop/package.nix b/pkgs/by-name/cl/claude-desktop/package.nix
new file mode 100644
index 000000000000..38b27a22c012
--- /dev/null
+++ b/pkgs/by-name/cl/claude-desktop/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  unzip,
+  makeBinaryWrapper,
+  versionCheckHook,
+  writeShellScript,
+  xcbuild,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "claude-desktop";
+  version = "1.1.7714";
+  release = "3bd6f69326a0abac98bb269c29140e2a543cad64";
+
+  src = fetchurl {
+    url = "https://downloads.claude.ai/releases/darwin/universal/${finalAttrs.version}/Claude-${finalAttrs.release}.zip";
+    hash = "sha256-JeT0NYGteP0eU0/7AYaN9px4dpu4PiQkecg4WxN4RE4=";
+  };
+
+  dontUnpack = true;
+  # Keep upstream app bundle as-is.
+  dontFixup = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    unzip
+    makeBinaryWrapper
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    unzip -q "$src"
+
+    mkdir -p "$out/Applications"
+    cp -R "Claude.app" "$out/Applications/Claude.app"
+
+    # Nix-managed installs are immutable, so disable the app's self-updater.
+    makeBinaryWrapper "$out/Applications/Claude.app/Contents/MacOS/Claude" "$out/bin/claude-desktop" \
+      --set DISABLE_AUTOUPDATER 1
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = writeShellScript "version-check" ''
+    ${xcbuild}/bin/PlistBuddy -c "Print :CFBundleShortVersionString" "$1"
+  '';
+  versionCheckProgramArg = [ "${placeholder "out"}/Applications/Claude.app/Contents/Info.plist" ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Anthropic's official Claude AI desktop app";
+    homepage = "https://claude.com/download";
+    downloadPage = "https://claude.com/download";
+    changelog = "https://downloads.claude.ai/releases/darwin/universal/RELEASES.json";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ IanHollow ];
+    platforms = lib.platforms.darwin;
+    mainProgram = "claude-desktop";
+  };
+})
diff --git a/pkgs/by-name/cl/claude-desktop/update.sh b/pkgs/by-name/cl/claude-desktop/update.sh
new file mode 100755
index 000000000000..212a5597aeff
--- /dev/null
+++ b/pkgs/by-name/cl/claude-desktop/update.sh
@@ -0,0 +1,32 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq openssl gnused common-updater-scripts
+# shellcheck shell=bash
+
+set -euo pipefail
+
+script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
+nixpkgs_root=$(git -C "$script_dir" rev-parse --show-toplevel)
+
+releases_url="https://downloads.claude.ai/releases/darwin/universal/RELEASES.json"
+package_file="$nixpkgs_root/pkgs/by-name/cl/claude-desktop/package.nix"
+
+release_data=$(curl --silent --show-error --fail "$releases_url")
+
+version=$(jq -er '.currentRelease' <<<"$release_data")
+url=$(jq -er --arg version "$version" '.releases[] | select(.version == $version) | .updateTo.url' <<<"$release_data")
+
+[[ -n "$url" ]]
+
+release=$(sed -E 's|.*/Claude-([0-9a-f]+)\.zip$|\1|' <<<"$url")
+if ! [[ "$release" =~ ^[0-9a-f]+$ ]]; then
+  echo "Could not extract release hash from URL: $url" >&2
+  exit 1
+fi
+
+hash="sha256-$(curl --silent --show-error --fail --location "$url" | openssl dgst -sha256 -binary | openssl base64)"
+
+sed -i -E \
+  's|(release = )"[0-9a-f]+";|\1"'"$release"'";|' \
+  "$package_file"
+
+update-source-version claude-desktop "$version" "$hash" --file="$package_file"
