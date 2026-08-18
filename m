From: "Omar Jatoi" <git@omarjatoi.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cursor-origin-cli: init at 2026.08.18-07-32-40-5c3b379
Date: Tue, 18 Aug 2026 13:38:52 +0000
Message-ID: <553923.patch.b33416727330@nixpkgs.nixlore.dev>
In-Reply-To: <553923@nixpkgs.nixlore.dev>
References: <553923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553923/commits/b334167273305306212e68604a754b084404375b
X-GitHub-Login: omarjatoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: GPT-5.6 Sol
---
 pkgs/by-name/cu/cursor-origin-cli/package.nix | 73 +++++++++++++++++++
 pkgs/by-name/cu/cursor-origin-cli/update.sh   | 48 ++++++++++++
 2 files changed, 121 insertions(+)
 create mode 100644 pkgs/by-name/cu/cursor-origin-cli/package.nix
 create mode 100755 pkgs/by-name/cu/cursor-origin-cli/update.sh

diff --git a/pkgs/by-name/cu/cursor-origin-cli/package.nix b/pkgs/by-name/cu/cursor-origin-cli/package.nix
new file mode 100644
index 000000000000..b64b9d046801
--- /dev/null
+++ b/pkgs/by-name/cu/cursor-origin-cli/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  versionCheckHook,
+}:
+
+let
+  inherit (stdenv) hostPlatform;
+  sources = {
+    aarch64-darwin = fetchurl {
+      url = "https://downloads.cursor.com/co/2026.08.18-07-32-40-5c3b379/darwin-arm64/co.tar.gz";
+      hash = "sha256-hMK2v1Y0tp8V21RVk6ry9ihD+/02hiRn4gEMm5Whi8E=";
+    };
+    aarch64-linux = fetchurl {
+      url = "https://downloads.cursor.com/co/2026.08.18-07-32-40-5c3b379/linux-arm64/co.tar.gz";
+      hash = "sha256-MCxixYhhEU381gDIjDTseP6R7yKCGGOyVRnlRONHAr4=";
+    };
+    x86_64-linux = fetchurl {
+      url = "https://downloads.cursor.com/co/2026.08.18-07-32-40-5c3b379/linux-x64/co.tar.gz";
+      hash = "sha256-pL5U3XFUqfkHdsh0QMHPr0Jb24Yu35GXulbVfvXMj7U=";
+    };
+  };
+in
+stdenv.mkDerivation {
+  pname = "cursor-origin-cli";
+  version = "2026.08.18-07-32-40-5c3b379";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = sources.${hostPlatform.system};
+
+  # The source tarball does not have a single top-level directory.
+  preUnpack = ''
+    mkdir source
+    cd source
+  '';
+  sourceRoot = ".";
+
+  nativeBuildInputs = lib.optionals hostPlatform.isLinux [ autoPatchelfHook ];
+
+  dontBuild = true;
+  dontStrip = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 origin $out/bin/origin
+
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru = {
+    inherit sources;
+    updateScript = ./update.sh;
+  };
+
+  meta = {
+    description = "CLI for Cursor's Origin code hosting platform";
+    homepage = "https://cursor.com/docs/origin/cli";
+    downloadPage = "https://downloads.cursor.com/origin/install.sh";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ omarjatoi ];
+    mainProgram = "origin";
+    platforms = builtins.attrNames sources;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+}
diff --git a/pkgs/by-name/cu/cursor-origin-cli/update.sh b/pkgs/by-name/cu/cursor-origin-cli/update.sh
new file mode 100755
index 000000000000..659bc2db9771
--- /dev/null
+++ b/pkgs/by-name/cu/cursor-origin-cli/update.sh
@@ -0,0 +1,48 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl common-updater-scripts nix
+
+set -euo pipefail
+
+installer=$(curl -fsSL https://downloads.cursor.com/origin/install.sh)
+latest_block=$(sed -n '/^latest)$/,/^  esac$/p' <<< "$installer")
+version=$(sed -n 's/^  version="\([^"]*\)"/\1/p' <<< "$latest_block")
+
+if [[ -z "$version" ]]; then
+  echo "Could not determine the latest Cursor Origin version" >&2
+  exit 1
+fi
+
+current_version=$(nix eval --raw -f . cursor-origin-cli.version)
+if [[ "$version" == "$current_version" ]]; then
+  echo "cursor-origin-cli is already up to date at $current_version"
+  exit 0
+fi
+
+declare -A upstream_platforms=(
+  [aarch64-darwin]="darwin-arm64"
+  [aarch64-linux]="linux-arm64"
+  [x86_64-linux]="linux-x64"
+)
+
+for platform in "${!upstream_platforms[@]}"; do
+  upstream_platform=${upstream_platforms[$platform]}
+  url=$(awk -v platform="$upstream_platform" '
+    $0 == "  " platform ")" { found = 1 }
+    found && /url=/ { sub(/^.*url="/, ""); sub(/"$/, ""); print; exit }
+  ' <<< "$latest_block")
+  sha256=$(awk -v platform="$upstream_platform" '
+    $0 == "  " platform ")" { found = 1 }
+    found && /sha=/ { sub(/^.*sha="/, ""); sub(/"$/, ""); print; exit }
+  ' <<< "$latest_block")
+
+  if [[ -z "$url" || -z "$sha256" ]]; then
+    echo "Could not determine the URL and hash for $upstream_platform" >&2
+    exit 1
+  fi
+
+  hash=$(nix hash convert --hash-algo sha256 --to sri "$sha256")
+  update-source-version cursor-origin-cli "$version" "$hash" "$url" \
+    --system="$platform" \
+    --source-key="sources.$platform" \
+    --ignore-same-version
+done
