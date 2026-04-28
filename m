From: "Tom Oostveen" <tomoostveen.06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github-desktop-bin: init at 3.6.2
Date: Tue, 28 Apr 2026 17:56:44 +0000
Message-ID: <514489.patch.1ccf711b92e9@nixpkgs.nixlore.dev>
In-Reply-To: <514489@nixpkgs.nixlore.dev>
References: <514489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514489/commits/1ccf711b92e925c53345c0afc4a692c3a85b9fe1
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/gi/github-desktop-bin/package.nix | 49 +++++++++++++++++++
 .../by-name/gi/github-desktop-bin/source.json |  4 ++
 pkgs/by-name/gi/github-desktop-bin/update.sh  | 21 ++++++++
 3 files changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/gi/github-desktop-bin/package.nix
 create mode 100644 pkgs/by-name/gi/github-desktop-bin/source.json
 create mode 100755 pkgs/by-name/gi/github-desktop-bin/update.sh

diff --git a/pkgs/by-name/gi/github-desktop-bin/package.nix b/pkgs/by-name/gi/github-desktop-bin/package.nix
new file mode 100644
index 000000000000..c927ecf76b35
--- /dev/null
+++ b/pkgs/by-name/gi/github-desktop-bin/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+
+  makeWrapper,
+  unzip,
+
+  github-desktop,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "github-desktop-bin";
+  version = "3.6.2";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchurl finalAttrs.passthru.source;
+
+  nativeBuildInputs = [
+    makeWrapper
+    unzip
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    cp -r * $out/Applications
+    makeWrapper \
+      $out/Applications/GitHub\ Desktop.app/Contents/MacOS/GitHub\ Desktop \
+      $out/bin/github-desktop
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = ./update.sh;
+    source = lib.importJSON ./source.json;
+  };
+
+  meta = {
+    inherit (github-desktop.meta) description homepage;
+    maintainers = [ lib.maintainers.dtomvan ];
+    platforms = [ "aarch64-darwin" ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+})
diff --git a/pkgs/by-name/gi/github-desktop-bin/source.json b/pkgs/by-name/gi/github-desktop-bin/source.json
new file mode 100644
index 000000000000..cfc07f4343c3
--- /dev/null
+++ b/pkgs/by-name/gi/github-desktop-bin/source.json
@@ -0,0 +1,4 @@
+{
+  "url": "https://desktop.githubusercontent.com/releases/3.6.2-57f0b637/GitHubDesktop-arm64.zip",
+  "hash": "sha256:0z008kb6dz8m9nvdms488hc9j1gj97f1jxwwr20nb14ia46y7w6h"
+}
diff --git a/pkgs/by-name/gi/github-desktop-bin/update.sh b/pkgs/by-name/gi/github-desktop-bin/update.sh
new file mode 100755
index 000000000000..3f8e666d46d6
--- /dev/null
+++ b/pkgs/by-name/gi/github-desktop-bin/update.sh
@@ -0,0 +1,21 @@
+#!/usr/bin/env nix-shell
+#! nix-shell -I ../../../.. -i bash -p coreutils curl jq gnused nix
+
+set -euo pipefail
+
+cd "$(dirname "${BASH_SOURCE[0]}")"
+
+apiResponse="$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} https://api.github.com/repos/desktop/desktop/releases/latest)"
+
+newVersion="$(jq -r .tag_name <<<"$apiResponse" | sed 's|^release-||')"
+
+sed -i -e "/version =/ s|\".*\"|\"$newVersion\"|" package.nix
+
+new_url="$(jq -r .body <<<"$apiResponse" | grep -oE 'https://desktop.githubusercontent.com/releases/.*/GitHubDesktop-arm64\.zip')"
+new_hash="sha256:$(nix-prefetch-url --type sha256 "$new_url")"
+
+jq --null-input \
+  --arg url "$new_url" \
+  --arg hash "$new_hash" \
+  '{ url: $url, hash: $hash }' \
+  >source.json
