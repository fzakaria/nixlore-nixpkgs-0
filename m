From: "pwnwriter" <hi@pwnwriter.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] screendrop: init at 0.31.3
Date: Fri, 28 Aug 2026 16:14:31 +0000
Message-ID: <557444.patch.8d07413c4314@nixpkgs.nixlore.dev>
In-Reply-To: <557444@nixpkgs.nixlore.dev>
References: <557444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557444/commits/8d07413c4314d6b1b9772eccb9fbca94fd2a7ae8
X-GitHub-Login: pwnwriter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/screendrop/package.nix  | 57 +++++++++++++++++++++++++
 pkgs/by-name/sc/screendrop/sources.json | 14 ++++++
 pkgs/by-name/sc/screendrop/update.sh    | 55 ++++++++++++++++++++++++
 3 files changed, 126 insertions(+)
 create mode 100644 pkgs/by-name/sc/screendrop/package.nix
 create mode 100644 pkgs/by-name/sc/screendrop/sources.json
 create mode 100755 pkgs/by-name/sc/screendrop/update.sh

diff --git a/pkgs/by-name/sc/screendrop/package.nix b/pkgs/by-name/sc/screendrop/package.nix
new file mode 100644
index 000000000000..78673f9d8503
--- /dev/null
+++ b/pkgs/by-name/sc/screendrop/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  undmg,
+}:
+
+let
+  sources = lib.importJSON ./sources.json;
+  platform =
+    sources.platforms.${stdenvNoCC.hostPlatform.system}
+      or (throw "Unsupported platform: ${stdenvNoCC.hostPlatform.system}");
+in
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "screendrop";
+  inherit (sources) version;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchurl {
+    url = "https://github.com/fayazara/Screendrop/releases/download/${sources.tag}/${platform.filename}";
+    inherit (platform) hash;
+  };
+
+  sourceRoot = "Screendrop.app";
+
+  nativeBuildInputs = [
+    undmg
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/Applications/Screendrop.app"
+    cp -R . "$out/Applications/Screendrop.app"
+
+    mkdir -p "$out/bin"
+    ln -s "$out/Applications/Screendrop.app/Contents/MacOS/Screendrop" "$out/bin/screendrop"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Native macOS screenshot and screen recording tool";
+    homepage = "https://github.com/fayazara/Screendrop";
+    changelog = "https://github.com/fayazara/Screendrop/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.cc0;
+    maintainers = with lib.maintainers; [ pwnwriter ];
+    mainProgram = "screendrop";
+    platforms = lib.attrNames sources.platforms;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+})
diff --git a/pkgs/by-name/sc/screendrop/sources.json b/pkgs/by-name/sc/screendrop/sources.json
new file mode 100644
index 000000000000..0a783c4787a4
--- /dev/null
+++ b/pkgs/by-name/sc/screendrop/sources.json
@@ -0,0 +1,14 @@
+{
+  "version": "0.31.3",
+  "tag": "v0.31.3",
+  "platforms": {
+    "x86_64-darwin": {
+      "filename": "Screendrop.dmg",
+      "hash": "sha256-Sh8GRKu51Bo4UFvyaxMfqcPnQaE7FNTwTG54Tnkr9ls="
+    },
+    "aarch64-darwin": {
+      "filename": "Screendrop.dmg",
+      "hash": "sha256-Sh8GRKu51Bo4UFvyaxMfqcPnQaE7FNTwTG54Tnkr9ls="
+    }
+  }
+}
diff --git a/pkgs/by-name/sc/screendrop/update.sh b/pkgs/by-name/sc/screendrop/update.sh
new file mode 100755
index 000000000000..bb0a54698796
--- /dev/null
+++ b/pkgs/by-name/sc/screendrop/update.sh
@@ -0,0 +1,55 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq nix
+
+set -euo pipefail
+
+cd "$(dirname "$0")"
+
+repo="fayazara/Screendrop"
+
+old_version=$(jq -r ".version" sources.json)
+
+release=$(curl -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} \
+  "https://api.github.com/repos/${repo}/releases/latest")
+
+tag=$(jq -r ".tag_name" <<< "$release")
+
+if [[ -z "$tag" || "$tag" == "null" ]]; then
+    echo "No Screendrop release found"
+    exit 1
+fi
+
+version="${tag#v}"
+
+if [[ "$old_version" == "$version" ]]; then
+    echo "screendrop is already up to date at $version"
+    exit 0
+fi
+
+echo "Updating screendrop from $old_version to $version"
+
+filename=$(jq -r '.assets[] | select(.name == "Screendrop.dmg") | .name' <<< "$release")
+
+if [[ -z "$filename" || "$filename" == "null" ]]; then
+    echo "No Screendrop.dmg release asset found for $tag"
+    exit 1
+fi
+
+url="https://github.com/${repo}/releases/download/${tag}/${filename}"
+sha256hash="$(nix-prefetch-url --type sha256 "$url")"
+hash="$(nix hash convert --to sri --hash-algo sha256 "$sha256hash")"
+
+sources_tmp="$(mktemp)"
+jq -n --arg v "$version" --arg t "$tag" '{version: $v, tag: $t, platforms: {}}' > "$sources_tmp"
+
+for platform in x86_64-darwin aarch64-darwin; do
+    jq --arg platform "$platform" \
+       --arg filename "$filename" \
+       --arg hash "$hash" \
+       '.platforms += {($platform): {filename: $filename, hash: $hash}}' \
+       "$sources_tmp" > "${sources_tmp}.tmp" && mv "${sources_tmp}.tmp" "$sources_tmp"
+done
+
+mv "$sources_tmp" sources.json
+
+echo "Updated screendrop to $version (tag: $tag)"
