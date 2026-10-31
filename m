From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] folia-major: package windowtolayer for the wallpaper mode
Date: Sat, 31 Oct 2026 20:47:40 +0000
Message-ID: <581532.patch.09785f4dc2d6@nixpkgs.nixlore.dev>
In-Reply-To: <581532@nixpkgs.nixlore.dev>
References: <581532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581532/commits/09785f4dc2d6119ca478469ca0f9b8a64aa83185
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 5.5
---
 pkgs/by-name/fo/folia-major/package.nix  | 23 ++++++++++++++
 pkgs/by-name/fo/folia-major/sources.json | 12 +++++++-
 pkgs/by-name/fo/folia-major/update.sh    | 39 ++++++++++++++++++++++--
 3 files changed, 71 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/folia-major/package.nix b/pkgs/by-name/fo/folia-major/package.nix
index 4acfe06f9037..a353e6b0cd71 100644
--- a/pkgs/by-name/fo/folia-major/package.nix
+++ b/pkgs/by-name/fo/folia-major/package.nix
@@ -4,7 +4,9 @@
   buildNpmPackage,
   fetchFromGitHub,
   fetchurl,
+  fetchFromGitLab,
   callPackage,
+  windowtolayer,
   jq,
   imagemagick,
   makeWrapper,
@@ -90,6 +92,12 @@ buildNpmPackage (finalAttrs: {
     mkdir -p build/ffmpeg/${platformDir} build/mnn/${platformDir} models
     ln -s ${lib.getExe' ffmpeg_8 "ffmpeg"} build/ffmpeg/${platformDir}/ffmpeg
     ln -s ${finalAttrs.passthru.folia-mnn}/lib/* build/mnn/${platformDir}/
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    ln -s ${lib.getExe finalAttrs.passthru.windowtolayer} build/windowtolayer
+    ln -s ${finalAttrs.passthru.windowtolayer.src}/COPYING build/windowtolayer-COPYING
+  ''
+  + ''
     ${lib.concatMapStrings (model: ''
       ln -s ${model} models/${model.name}
     '') finalAttrs.passthru.models}
@@ -142,6 +150,21 @@ buildNpmPackage (finalAttrs: {
       inherit (finalAttrs) version src meta;
       inherit (finalAttrs.passthru) sources;
     };
+    # Linux wallpaper mode, upstream builds it in packaging/linux/build-windowtolayer.mjs
+    windowtolayer = windowtolayer.overrideAttrs (old: {
+      inherit (finalAttrs.passthru.sources.windowtolayer) version cargoHash;
+      src = fetchFromGitLab {
+        domain = "gitlab.freedesktop.org";
+        owner = "mstoeckl";
+        repo = "windowtolayer";
+        inherit (finalAttrs.passthru.sources.windowtolayer) rev hash;
+      };
+      patches =
+        old.patches or [ ]
+        ++ map (
+          patch: "${finalAttrs.src}/packaging/linux/patches/${patch}"
+        ) finalAttrs.passthru.sources.windowtolayer.patches;
+    });
     models = map fetchurl finalAttrs.passthru.sources.models;
 
     sources = lib.importJSON ./sources.json;
diff --git a/pkgs/by-name/fo/folia-major/sources.json b/pkgs/by-name/fo/folia-major/sources.json
index f227972786fc..2ac1efc9f351 100644
--- a/pkgs/by-name/fo/folia-major/sources.json
+++ b/pkgs/by-name/fo/folia-major/sources.json
@@ -12,5 +12,15 @@
       "url": "https://github.com/chthollyphile/folia-major/releases/download/models-v1/htdemucs-wgsl.bin",
       "hash": "sha256-J9UzGnSk4jsYFys9WdA3jmmP15vA0P7TMW2nfjo32NE="
     }
-  ]
+  ],
+  "windowtolayer": {
+    "version": "0.3.1-unstable-2026-07-29",
+    "rev": "618a482d791e90f4977d643c206417f6aee73936",
+    "hash": "sha256-b2hkhcg+R3QUKw0ghgDb7KEUUPlFIjE7VzZ1Vf2EJag=",
+    "cargoHash": "sha256-MqcutNzorDeYoGKWFbCzIrNuo1w2vwnGEFOuooZwPgk=",
+    "patches": [
+      "windowtolayer-popup-resilience.patch",
+      "windowtolayer-single-layer-window.patch"
+    ]
+  }
 }
diff --git a/pkgs/by-name/fo/folia-major/update.sh b/pkgs/by-name/fo/folia-major/update.sh
index 9610645dde0f..dcd834cd1640 100755
--- a/pkgs/by-name/fo/folia-major/update.sh
+++ b/pkgs/by-name/fo/folia-major/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p bash coreutils gnugrep jq nix nix-update
+#!nix-shell -i bash -p bash coreutils gnugrep git jq nix nix-update
 # shellcheck shell=bash
 
 set -euo pipefail
@@ -36,8 +36,43 @@ while IFS=$'\t' read -r file sha256; do
     '. + [{ url: $url, hash: $hash }]' <<<"$models")
 done < <(jq -r '.models[] | [.file, .sha256] | @tsv' "$manifest")
 
+# windowtolayer, see packaging/linux/build-windowtolayer.mjs
+w2l_script="$src/packaging/linux/build-windowtolayer.mjs"
+w2l_url=$(grep -oP "UPSTREAM_URL = '\K[^']+" "$w2l_script")
+w2l_rev=$(grep -oP "PINNED_REV = '\K[0-9a-f]{40}" "$w2l_script")
+w2l_patches=$(grep -oP "^\s+'\K[^']+\.patch(?=',?$)" "$w2l_script" | jq -Rnc '[inputs]')
+if [[ $(jq -r '.windowtolayer.rev // empty' "$sources") == "$w2l_rev" ]]; then
+  w2l=$(jq -c '.windowtolayer | del(.patches)' "$sources")
+else
+  w2l_git=$(mktemp -d)
+  trap 'rm -rf "$w2l_git"' EXIT
+  git clone --quiet --bare --filter=blob:none "$w2l_url" "$w2l_git"
+  w2l_tag=$(git -C "$w2l_git" describe --tags --abbrev=0 "$w2l_rev")
+  w2l_date=$(git -C "$w2l_git" show -s --format=%cs "$w2l_rev")
+  w2l=$(jq -nc \
+    --arg version "${w2l_tag#v}-unstable-$w2l_date" \
+    --arg rev "$w2l_rev" \
+    --arg hash "$(prefetch_unpack "${w2l_url%.git}/-/archive/$w2l_rev/windowtolayer-$w2l_rev.tar.gz")" \
+    '{ version: $version, rev: $rev, hash: $hash, cargoHash: "" }')
+fi
+w2l=$(jq -c --argjson patches "$w2l_patches" '. + { patches: $patches }' <<<"$w2l")
+
 jq -n \
   --arg rev "$mnn_rev" \
   --arg hash "$mnn_hash" \
   --argjson models "$models" \
-  '{ mnn: { rev: $rev, hash: $hash }, models: $models }' >"$sources"
+  --argjson windowtolayer "$w2l" \
+  '{ mnn: { rev: $rev, hash: $hash }, models: $models, windowtolayer: $windowtolayer }' >"$sources"
+
+if [[ -z $(jq -r '.windowtolayer.cargoHash' "$sources") ]]; then
+  cargo_hash=$(
+    nix-build --no-out-link -A "$attr.windowtolayer.cargoDeps" 2>&1 |
+      grep -oP 'got:\s+\Ksha256-\S+' || true
+  )
+  if [[ -z $cargo_hash ]]; then
+    echo "failed to determine cargoHash of windowtolayer" >&2
+    exit 1
+  fi
+  jq --arg hash "$cargo_hash" '.windowtolayer.cargoHash = $hash' "$sources" >"$sources.tmp"
+  mv "$sources.tmp" "$sources"
+fi
