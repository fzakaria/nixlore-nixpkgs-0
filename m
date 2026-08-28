From: "pwnwriter" <hi@pwnwriter.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinycast: init at 0.10.3-beta.72
Date: Fri, 28 Aug 2026 15:58:38 +0000
Message-ID: <557439.patch.ac87400e6a97@nixpkgs.nixlore.dev>
In-Reply-To: <557439@nixpkgs.nixlore.dev>
References: <557439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557439/commits/ac87400e6a978dd655c049667372d014ee8ff438
X-GitHub-Login: pwnwriter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinycast/package.nix  | 57 +++++++++++++++++++++++++++
 pkgs/by-name/ti/tinycast/sources.json |  5 +++
 pkgs/by-name/ti/tinycast/update.sh    | 55 ++++++++++++++++++++++++++
 3 files changed, 117 insertions(+)
 create mode 100644 pkgs/by-name/ti/tinycast/package.nix
 create mode 100644 pkgs/by-name/ti/tinycast/sources.json
 create mode 100755 pkgs/by-name/ti/tinycast/update.sh

diff --git a/pkgs/by-name/ti/tinycast/package.nix b/pkgs/by-name/ti/tinycast/package.nix
new file mode 100644
index 000000000000..ba2bc43e39a4
--- /dev/null
+++ b/pkgs/by-name/ti/tinycast/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  _7zz,
+}:
+
+let
+  sources = lib.importJSON ./sources.json;
+in
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "tinycast";
+  inherit (sources) version;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    url = "https://github.com/abue-ammar/tinycast/releases/download/${sources.tag}/Tinycast-${sources.version}.dmg";
+    inherit (sources) hash;
+  };
+
+  dontPatch = true;
+  dontConfigure = true;
+  dontBuild = true;
+  dontFixup = true;
+
+  # Tinycast.dmg is APFS formatted, which is unsupported by undmg.
+  nativeBuildInputs = [ _7zz ];
+
+  sourceRoot = "Tinycast Beta.app";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/Applications/Tinycast Beta.app"
+    cp -R . "$out/Applications/Tinycast Beta.app"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Beta release of Tinycast, a native macOS launcher, hotkeys, and clipboard history";
+    homepage = "https://github.com/abue-ammar/tinycast";
+    changelog = "https://github.com/abue-ammar/tinycast/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ pwnwriter ];
+    platforms = [
+      "aarch64-darwin"
+      "x86_64-darwin"
+    ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
diff --git a/pkgs/by-name/ti/tinycast/sources.json b/pkgs/by-name/ti/tinycast/sources.json
new file mode 100644
index 000000000000..191c11f96853
--- /dev/null
+++ b/pkgs/by-name/ti/tinycast/sources.json
@@ -0,0 +1,5 @@
+{
+  "version": "0.10.3-beta.72",
+  "tag": "v0.10.3-beta.72",
+  "hash": "sha256-MMayl8yMZApInUH2SGzIycmvvgUWAR0E951pqwKEHQY="
+}
diff --git a/pkgs/by-name/ti/tinycast/update.sh b/pkgs/by-name/ti/tinycast/update.sh
new file mode 100755
index 000000000000..322017177628
--- /dev/null
+++ b/pkgs/by-name/ti/tinycast/update.sh
@@ -0,0 +1,55 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq nix
+
+set -euo pipefail
+
+cd "$(dirname "$0")"
+
+repo="abue-ammar/tinycast"
+old_version=$(jq -r ".version" sources.json)
+
+release=$(curl -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} \
+  "https://api.github.com/repos/${repo}/releases?per_page=100" \
+  | jq '
+    [
+      .[]
+      | select(.prerelease == true)
+      | select(.tag_name | test("^v[0-9]+\\.[0-9]+\\.[0-9]+-beta\\.[0-9]+$"))
+    ]
+    | sort_by(.published_at)
+    | last
+  ')
+
+tag=$(jq -r ".tag_name" <<< "$release")
+version="${tag#v}"
+
+if [[ -z "$tag" || "$tag" == "null" ]]; then
+  echo "No Tinycast beta release found"
+  exit 1
+fi
+
+if [[ "$old_version" == "$version" ]]; then
+  echo "tinycast is already up to date at $version"
+  exit 0
+fi
+
+echo "Updating tinycast from $old_version to $version"
+
+asset_url=$(jq -r --arg name "Tinycast-${version}.dmg" '.assets[] | select(.name == $name) | .browser_download_url' <<< "$release")
+
+if [[ -z "$asset_url" || "$asset_url" == "null" ]]; then
+  echo "No Tinycast Beta DMG asset found for $tag"
+  exit 1
+fi
+
+sha256hash="$(nix-prefetch-url --type sha256 "$asset_url")"
+hash="$(nix hash convert --to sri --hash-algo sha256 "$sha256hash")"
+
+jq -n \
+  --arg version "$version" \
+  --arg tag "$tag" \
+  --arg hash "$hash" \
+  '{version: $version, tag: $tag, hash: $hash}' \
+  > sources.json
+
+echo "Updated tinycast to $version (tag: $tag)"
