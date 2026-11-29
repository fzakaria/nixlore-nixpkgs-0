From: "Luna Simons" <luna@bddvlpr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pob-redux: init at 0.9.2
Date: Sun, 29 Nov 2026 14:08:35 +0000
Message-ID: <595048.patch.b1db952c13f9@nixpkgs.nixlore.dev>
In-Reply-To: <595048@nixpkgs.nixlore.dev>
References: <595048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595048/commits/b1db952c13f904f2937c892295e07b629165e060
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pob-redux/package.nix  | 140 +++++++++++++++++++++++++
 pkgs/by-name/po/pob-redux/sources.json |  35 +++++++
 pkgs/by-name/po/pob-redux/update.sh    |  58 ++++++++++
 3 files changed, 233 insertions(+)
 create mode 100644 pkgs/by-name/po/pob-redux/package.nix
 create mode 100644 pkgs/by-name/po/pob-redux/sources.json
 create mode 100755 pkgs/by-name/po/pob-redux/update.sh

diff --git a/pkgs/by-name/po/pob-redux/package.nix b/pkgs/by-name/po/pob-redux/package.nix
new file mode 100644
index 000000000000..0593191c685b
--- /dev/null
+++ b/pkgs/by-name/po/pob-redux/package.nix
@@ -0,0 +1,140 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  fetchurl,
+  stdenv,
+
+  bun,
+  cargo-tauri,
+  cmake,
+  git,
+  nodejs,
+  pkg-config,
+  wrapGAppsHook3,
+  writableTmpDirAsHomeHook,
+
+  alsa-lib,
+  dbus,
+  glib,
+  pango,
+  webkitgtk_4_1,
+}:
+let
+  sources = lib.importJSON ./sources.json;
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "pob-redux";
+  version = lib.removePrefix "v" sources.src.tag;
+  src = fetchFromGitHub sources.src;
+
+  nodeModules = stdenv.mkDerivation {
+    pname = "${finalAttrs.version}-node_modules";
+    inherit (finalAttrs) version src;
+
+    nativeBuildInputs = [
+      bun
+      writableTmpDirAsHomeHook
+    ];
+
+    dontConfigure = true;
+
+    buildPhase = ''
+      runHook preBuild
+
+      bun install \
+        --frozen-lockfile \
+        --ignore-scripts \
+        --no-progress
+
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out
+      cp -r node_modules $out/node_modules
+
+      runHook postInstall
+    '';
+
+    outputHash = sources.nodeModules.${stdenv.hostPlatform.system};
+    outputHashMode = "recursive";
+  };
+
+  __structuredAttrs = true;
+
+  inherit (sources) cargoHash;
+
+  nativeBuildInputs = [
+    bun
+    cargo-tauri.hook
+    cmake
+    git
+    nodejs
+    pkg-config
+    rustPlatform.bindgenHook
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ wrapGAppsHook3 ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    alsa-lib
+    dbus
+    glib
+    pango
+    webkitgtk_4_1
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  env = {
+    # Prevent the tests from prompting for a keyring.
+    CI = "true";
+  };
+
+  postPatch = ''
+    substituteInPlace project.inlang/settings.json ${
+      lib.concatMapStringsSep " " (m: "--replace-fail ${m.url} ${m}") (map fetchurl sources.inlangModules)
+    }
+
+    substituteInPlace src-tauri/tauri.conf.json \
+      --replace-fail '"createUpdaterArtifacts": true' '"createUpdaterArtifacts": false'
+
+    cp -r ${finalAttrs.nodeModules}/node_modules .
+    patchShebangs node_modules
+  '';
+
+  preBuild = ''
+    # Bypass the fetching of pob(2) sources by pulling them through Nix.
+    cp -R ${fetchFromGitHub sources.poe2} ../PathOfBuilding-PoE2
+    cp -R ${fetchFromGitHub sources.poe1} ../PathOfBuilding
+    chmod -R u+w ../PathOfBuilding-PoE2 ../PathOfBuilding
+
+    # Nix doesn't provide .git in sources so the commit hash will fail.
+    cargo run -p pob-sync -- \
+      --game poe2 \
+      --tree-assets \
+      --allow-commit-mismatch
+    cargo run -p pob-sync -- \
+      --game poe1 \
+      --tree-assets \
+      --allow-commit-mismatch
+  '';
+
+  preCheck = ''
+    # The item_db test executable can abort after reporting all tests passed.
+    rm crates/pob-engine/tests/item_db.rs
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Modern Path of Building UI for Path of Exile 1 and 2";
+    homepage = "https://github.com/pobredux/pob-redux";
+    mainProgram = "pob-redux";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ bddvlpr ];
+  };
+})
diff --git a/pkgs/by-name/po/pob-redux/sources.json b/pkgs/by-name/po/pob-redux/sources.json
new file mode 100644
index 000000000000..f58228947ea1
--- /dev/null
+++ b/pkgs/by-name/po/pob-redux/sources.json
@@ -0,0 +1,35 @@
+{
+  "src": {
+    "owner": "pobredux",
+    "repo": "pob-redux",
+    "tag": "v0.9.2",
+    "hash": "sha256-xvEE89bcuYTzIdKP8d43jW6aaouSBMDaVSoBQaoNdcc="
+  },
+  "poe1": {
+    "owner": "PathOfBuildingCommunity",
+    "repo": "PathOfBuilding",
+    "rev": "55021d35f0c4c60a34a5abc3408966fe219a4174",
+    "hash": "sha256-tZG4raBbe4VJTnpGC64L86y8I3CkkXh+rxZKxJuxv3E="
+  },
+  "poe2": {
+    "owner": "PathOfBuildingCommunity",
+    "repo": "PathOfBuilding-PoE2",
+    "rev": "85a2b8dbe5b4cfe7b9cd13f5b0e7bf61b64f3326",
+    "hash": "sha256-nVjjUefcdWyoP54FKFOlnjk4pyT19N9efhCbkGoBleM="
+  },
+  "inlangModules": [
+    {
+      "url": "https://cdn.jsdelivr.net/npm/@inlang/plugin-message-format@4.4.0/dist/index.js",
+      "hash": "sha256-lIZViAHAjrsBgiPFHCBEtsPCP8KowOeJSleIKzT+tso="
+    },
+    {
+      "url": "https://cdn.jsdelivr.net/npm/@inlang/plugin-m-function-matcher@2.2.6/dist/index.js",
+      "hash": "sha256-hYYvYwV5O1a/2a/lNosJbmP7Kuqzi3eZwFFRe+NJnAs="
+    }
+  ],
+  "cargoHash": "sha256-793GRwwmqdNN1ex6avYUhHCkZ9jvJC1d5m+/anNht+M=",
+  "nodeModules": {
+    "x86_64-linux": "sha256-hdK8vcwx27DG4kPDJym2QZs3BJKv6n781D0uPfhwID0=",
+    "aarch64-linux": "sha256-CmEie1mMYy9kT97GiRaiLZHRbkMSdcwmtlldamsB/mA="
+  }
+}
diff --git a/pkgs/by-name/po/pob-redux/update.sh b/pkgs/by-name/po/pob-redux/update.sh
new file mode 100755
index 000000000000..9bbbc9cbcbfe
--- /dev/null
+++ b/pkgs/by-name/po/pob-redux/update.sh
@@ -0,0 +1,58 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq nix nurl yq
+
+set -euo pipefail
+sources=pkgs/by-name/po/pob-redux/sources.json
+
+repo=$(jq -r '.src | .owner + "/" + .repo' "$sources")
+tag=$(curl -fsSL "https://api.github.com/repos/$repo/releases/latest" | jq -er .tag_name)
+if [[ $tag == "$(jq -r .src.tag "$sources")" ]]; then
+  exit 0
+fi
+
+release=$(nix --extra-experimental-features nix-command store prefetch-file \
+  --unpack --name source --json "https://github.com/$repo/archive/$tag.tar.gz")
+src=$(jq -er .storePath <<< "$release")
+hash=$(jq -er .hash <<< "$release")
+manifest=$(jq --arg tag "$tag" --arg hash "$hash" '.src += {$tag, $hash}' "$sources")
+
+for game in poe1 poe2; do
+  rev=$(tomlq -er ".$game.commit" "$src/pob-sync.toml")
+  if [[ $rev == "$(jq -r ".$game.rev" "$sources")" ]]; then
+    continue
+  fi
+
+  repo=$(jq -r --arg game "$game" '.[$game] | .owner + "/" + .repo' "$sources")
+  hash=$(nix --extra-experimental-features nix-command store prefetch-file \
+    --unpack --name source --json "https://github.com/$repo/archive/$rev.tar.gz" | jq -er .hash)
+  manifest=$(jq --arg game "$game" --arg rev "$rev" --arg hash "$hash" \
+    '.[$game] += {$rev, $hash}' <<< "$manifest")
+done
+
+modules=$(jq -r '.modules[]' "$src/project.inlang/settings.json" | while IFS= read -r url; do
+  hash=$(nix --extra-experimental-features nix-command store prefetch-file --json "$url" | jq -er .hash) || exit 1
+  jq -n --arg url "$url" --arg hash "$hash" '{$url, $hash}' || exit 1
+done | jq -s '.')
+manifest=$(jq --argjson modules "$modules" '.inlangModules = $modules' <<< "$manifest")
+
+hash=$(nurl --expr "with import ./. {}; (rustPlatform.fetchCargoVendor {
+  src = $src;
+  hash = lib.fakeHash;
+}).vendorStaging")
+manifest=$(jq --arg hash "$hash" '.cargoHash = $hash' <<< "$manifest")
+
+for system in x86_64-linux aarch64-linux; do
+  hash=$(nurl --expr "((import ./. { system = \"$system\"; }).pob-redux.nodeModules.overrideAttrs {
+    src = $src;
+  })")
+  manifest=$(jq --arg system "$system" --arg hash "$hash" \
+    '.nodeModules[$system] = $hash' <<< "$manifest")
+done
+
+tmp=$(mktemp "$sources.XXXXXX")
+trap 'rm -f "$tmp"' EXIT
+
+printf '%s\n' "$manifest" > "$tmp"
+chmod --reference="$sources" "$tmp"
+mv "$tmp" "$sources"
+echo "updated $sources to $tag"
