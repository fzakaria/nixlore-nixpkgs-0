From: "Jay Turner" <jay@turnr.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitsquid: init at 2.13.5
Date: Tue, 20 Oct 2026 13:31:01 +0000
Message-ID: <576404.patch.31bdce5b7d53@nixpkgs.nixlore.dev>
In-Reply-To: <576404@nixpkgs.nixlore.dev>
References: <576404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576404/commits/31bdce5b7d53d58664be0804d171f902fca78c88
X-GitHub-Login: TurnrDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex
---
 pkgs/by-name/gi/gitsquid/package.nix | 61 ++++++++++++++++++++++++++++
 pkgs/by-name/gi/gitsquid/update.sh   | 25 ++++++++++++
 2 files changed, 86 insertions(+)
 create mode 100644 pkgs/by-name/gi/gitsquid/package.nix
 create mode 100755 pkgs/by-name/gi/gitsquid/update.sh

diff --git a/pkgs/by-name/gi/gitsquid/package.nix b/pkgs/by-name/gi/gitsquid/package.nix
new file mode 100644
index 000000000000..378ad22af4b1
--- /dev/null
+++ b/pkgs/by-name/gi/gitsquid/package.nix
@@ -0,0 +1,61 @@
+{
+  appimageTools,
+  fetchurl,
+  lib,
+  stdenv,
+}:
+
+let
+  pname = "gitsquid";
+  version = "2.13.5";
+
+  srcs = {
+    x86_64-linux = fetchurl {
+      url = "https://github.com/TheMax98000/gitsquid-releases/releases/download/v${version}/GitSquid_${version}_amd64.AppImage";
+      hash = "sha256-EicW1jTGCo1Azrh8OIw/vVwC79BNujomN5+ypk7uG9A=";
+    };
+    aarch64-linux = fetchurl {
+      url = "https://github.com/TheMax98000/gitsquid-releases/releases/download/v${version}/GitSquid_${version}_aarch64.AppImage";
+      hash = "sha256-I3kR8Mc4AWCcxn4ftN0OZxoAOonOsarudYq3wtNrdmk=";
+    };
+  };
+
+  appimageSrc =
+    srcs.${stdenv.hostPlatform.system}
+      or (throw "gitsquid: unsupported system ${stdenv.hostPlatform.system}");
+
+  src = appimageTools.extract {
+    inherit pname version;
+    src = appimageSrc;
+
+    # The AppImage bundles Wayland libraries from its build environment. These
+    # are incompatible with newer host Mesa versions and cause WebKitGTK to
+    # abort with EGL_BAD_PARAMETER, leaving an empty window.
+    postExtract = ''
+      rm $out/usr/lib/libwayland-*.so*
+    '';
+  };
+in
+appimageTools.wrapAppImage {
+  inherit pname version src;
+
+  extraInstallCommands = ''
+    install -Dm444 ${src}/usr/share/applications/GitSquid.desktop \
+      $out/share/applications/GitSquid.desktop
+    cp -r ${src}/usr/share/icons $out/share/
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Cross-platform graphical client for Git";
+    homepage = "https://gitsquid.dev/";
+    downloadPage = "https://github.com/TheMax98000/gitsquid-releases/releases";
+    changelog = "https://github.com/TheMax98000/gitsquid-releases/releases/tag/v${version}";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ TurnrDev ];
+    platforms = builtins.attrNames srcs;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    mainProgram = "gitsquid";
+  };
+}
diff --git a/pkgs/by-name/gi/gitsquid/update.sh b/pkgs/by-name/gi/gitsquid/update.sh
new file mode 100755
index 000000000000..2129f095b469
--- /dev/null
+++ b/pkgs/by-name/gi/gitsquid/update.sh
@@ -0,0 +1,25 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p common-updater-scripts curl jq
+# shellcheck shell=bash
+
+set -euo pipefail
+
+scriptDir=$(cd "${BASH_SOURCE[0]%/*}" && pwd)
+nixpkgs=$(realpath "$scriptDir"/../../../..)
+
+echo >&2 "=== Obtaining the latest GitSquid release..."
+version=$(curl -fsSL https://api.github.com/repos/TheMax98000/gitsquid-releases/releases/latest | jq -r '.tag_name | ltrimstr("v")')
+
+declare -A appimages=(
+  ["x86_64-linux"]="https://github.com/TheMax98000/gitsquid-releases/releases/download/v${version}/GitSquid_${version}_amd64.AppImage"
+  ["aarch64-linux"]="https://github.com/TheMax98000/gitsquid-releases/releases/download/v${version}/GitSquid_${version}_aarch64.AppImage"
+)
+
+for arch in "${!appimages[@]}"; do
+  echo >&2 "=== Downloading ${arch} package and computing its hash..."
+  hash=$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url "${appimages[${arch}]}")")
+  echo >&2 "=== Updating package.nix for ${arch}..."
+  (cd "$nixpkgs" && update-source-version gitsquid "$version" "$hash" --system="$arch" --ignore-same-version)
+done
+
+echo >&2 "=== Done!"
