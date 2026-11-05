From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] openrct2: move assets out of passthru, rewrite update script
Date: Thu, 05 Nov 2026 19:45:13 +0000
Message-ID: <583759.patch.6531dc5d759f@nixpkgs.nixlore.dev>
In-Reply-To: <583759@nixpkgs.nixlore.dev>
References: <583759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583759/commits/6531dc5d759fcea0ba13222a28ea3495a9b94384
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openrct2/package.nix | 66 ++++++++++++++--------------
 pkgs/by-name/op/openrct2/update.sh   | 53 +++++++---------------
 2 files changed, 48 insertions(+), 71 deletions(-)

diff --git a/pkgs/by-name/op/openrct2/package.nix b/pkgs/by-name/op/openrct2/package.nix
index 8a83ac744b6c..19ab991b0b39 100644
--- a/pkgs/by-name/op/openrct2/package.nix
+++ b/pkgs/by-name/op/openrct2/package.nix
@@ -56,31 +56,27 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-tEwTrk0iYBco/N4fa7HEwDKRo/WJihQEzVevzul/nKg=";
   };
 
-  passthru = {
-    updateScript = ./update.sh;
-
-    objects-version = "1.8.0";
-    openmusic-version = "1.6.1";
-    opensfx-version = "1.0.6";
-    title-sequences-version = "0.5.6";
-
-    assets = {
-      objects = fetchurl {
-        url = "https://github.com/OpenRCT2/objects/releases/download/v${finalAttrs.passthru.objects-version}/objects.zip";
-        hash = "sha256-lJvuXKyelBvmO7kjt5JzilB8FVpv6nPtqwsjvt4h0wI=";
-      };
-      openmusic = fetchurl {
-        url = "https://github.com/OpenRCT2/OpenMusic/releases/download/v${finalAttrs.passthru.openmusic-version}/openmusic.zip";
-        hash = "sha256-mUs1DTsYDuHLlhn+J/frrjoaUjKEDEvUeonzP6id4aE=";
-      };
-      opensfx = fetchurl {
-        url = "https://github.com/OpenRCT2/OpenSoundEffects/releases/download/v${finalAttrs.passthru.opensfx-version}/opensound.zip";
-        hash = "sha256-BrkPPhnCFnUt9EHVUbJqnj4bp3Vb3SECUEtzv5k2CL4=";
-      };
-      title-sequences = fetchurl {
-        url = "https://github.com/OpenRCT2/title-sequences/releases/download/v${finalAttrs.passthru.title-sequences-version}/title-sequences.zip";
-        hash = "sha256-N6womFuvGDuuJ69ycQYTWV9oPcJIksBZiftr/QFr210=";
-      };
+  objectsVersion = "1.8.0";
+  openmusicVersion = "1.6.1";
+  opensfxVersion = "1.0.6";
+  titleSequencesVersion = "0.5.6";
+
+  assets = {
+    objects = fetchurl {
+      url = "https://github.com/OpenRCT2/objects/releases/download/v${finalAttrs.objectsVersion}/objects.zip";
+      hash = "sha256-lJvuXKyelBvmO7kjt5JzilB8FVpv6nPtqwsjvt4h0wI=";
+    };
+    openmusic = fetchurl {
+      url = "https://github.com/OpenRCT2/OpenMusic/releases/download/v${finalAttrs.openmusicVersion}/openmusic.zip";
+      hash = "sha256-mUs1DTsYDuHLlhn+J/frrjoaUjKEDEvUeonzP6id4aE=";
+    };
+    opensfx = fetchurl {
+      url = "https://github.com/OpenRCT2/OpenSoundEffects/releases/download/v${finalAttrs.opensfxVersion}/opensound.zip";
+      hash = "sha256-BrkPPhnCFnUt9EHVUbJqnj4bp3Vb3SECUEtzv5k2CL4=";
+    };
+    title-sequences = fetchurl {
+      url = "https://github.com/OpenRCT2/title-sequences/releases/download/v${finalAttrs.titleSequencesVersion}/title-sequences.zip";
+      hash = "sha256-N6womFuvGDuuJ69ycQYTWV9oPcJIksBZiftr/QFr210=";
     };
   };
 
@@ -135,16 +131,16 @@ stdenv.mkDerivation (finalAttrs: {
   postUnpack = ''
     export OPENRCT2_ASSETS_DIR=$sourceRoot/${if stdenv.hostPlatform.isDarwin then "build" else "data"}
     mkdir -p $OPENRCT2_ASSETS_DIR/{object,sequence}
-    unzip -o ${finalAttrs.passthru.assets.objects} -d $OPENRCT2_ASSETS_DIR/object
-    unzip -o ${finalAttrs.passthru.assets.openmusic} -d $OPENRCT2_ASSETS_DIR
-    unzip -o ${finalAttrs.passthru.assets.opensfx} -d $OPENRCT2_ASSETS_DIR
-    unzip -o ${finalAttrs.passthru.assets.title-sequences} -d $OPENRCT2_ASSETS_DIR/sequence
+    unzip -o ${finalAttrs.assets.objects} -d $OPENRCT2_ASSETS_DIR/object
+    unzip -o ${finalAttrs.assets.openmusic} -d $OPENRCT2_ASSETS_DIR
+    unzip -o ${finalAttrs.assets.opensfx} -d $OPENRCT2_ASSETS_DIR
+    unzip -o ${finalAttrs.assets.title-sequences} -d $OPENRCT2_ASSETS_DIR/sequence
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    printf '%s' "${finalAttrs.passthru.assets.objects.url}" > $sourceRoot/build/object/objects.zip.zipversion
-    printf '%s' "${finalAttrs.passthru.assets.title-sequences.url}" > $sourceRoot/build/sequence/title-sequences.zip.zipversion
-    printf '%s' "${finalAttrs.passthru.assets.opensfx.url}" > $sourceRoot/build/opensound.zip.zipversion
-    printf '%s' "${finalAttrs.passthru.assets.openmusic.url}" > $sourceRoot/build/openmusic.zip.zipversion
+    printf '%s' "${finalAttrs.assets.objects.url}" > $sourceRoot/build/object/objects.zip.zipversion
+    printf '%s' "${finalAttrs.assets.title-sequences.url}" > $sourceRoot/build/sequence/title-sequences.zip.zipversion
+    printf '%s' "${finalAttrs.assets.opensfx.url}" > $sourceRoot/build/opensound.zip.zipversion
+    printf '%s' "${finalAttrs.assets.openmusic.url}" > $sourceRoot/build/openmusic.zip.zipversion
   '';
 
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
@@ -193,7 +189,7 @@ stdenv.mkDerivation (finalAttrs: {
         lib.mapAttrsToList (assetName: asset: ''
           grep -qF '"${asset.url}"' assets.json \
             || (echo "${assetName} differs from expected version!"; exit 1)
-        '') finalAttrs.passthru.assets
+        '') finalAttrs.assets
       )
     );
 
@@ -215,6 +211,8 @@ stdenv.mkDerivation (finalAttrs: {
           ${lib.optionalString (rct2Path != null) "--add-flags '--rct2-data-path=\"${rct2Path}\"'"}
       '';
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     description = "Open source re-implementation of RollerCoaster Tycoon 2";
     longDescription = ''
diff --git a/pkgs/by-name/op/openrct2/update.sh b/pkgs/by-name/op/openrct2/update.sh
index 348525f907e2..65cec5ef901f 100755
--- a/pkgs/by-name/op/openrct2/update.sh
+++ b/pkgs/by-name/op/openrct2/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -I nixpkgs=./. -i bash -p coreutils gnused curl common-updater-scripts jq ripgrep
+#!nix-shell -I nixpkgs=./. -i bash -p coreutils gnused curl common-updater-scripts jq
 
 set -euo pipefail
 
@@ -16,48 +16,27 @@ fi
 
 echo "$package updating from $current_version to $latest_version"
 
-echo "Getting new asset versions ..."
-
 latest_assets=$(curl -fsSL "https://raw.githubusercontent.com/OpenRCT2/OpenRCT2/refs/tags/v${latest_version}/assets.json")
 
-current_objects_version="$(rg -oP 'objects-version\s*=\s*"\K[^"]+' "$package_file")"
-current_openmusic_version="$(rg -oP 'openmusic-version\s*=\s*"\K[^"]+' "$package_file")"
-current_opensfx_version="$(rg -oP 'opensfx-version\s*=\s*"\K[^"]+' "$package_file")"
-current_title_sequences_version="$(rg -oP 'title-sequences-version\s*=\s*"\K[^"]+' "$package_file")"
-
-declare -A new_versions
-declare -A new_sris
-
-for asset in objects openmusic opensfx title-sequences; do
-  url=$(echo "$latest_assets" | jq -r --arg a "$asset" '.[$a].url')
-  hex=$(echo "$latest_assets" | jq -r --arg a "$asset" '.[$a].sha256')
-  version=$(echo "$url" | grep -oP '(?<=/download/v)[^/]+')
+declare -A version_vars=(
+  [objects]=objectsVersion
+  [openmusic]=openmusicVersion
+  [opensfx]=opensfxVersion
+  [title-sequences]=titleSequencesVersion
+)
+
+for asset in "${!version_vars[@]}"; do
+  url=$(jq -er --arg a "$asset" '.[$a].url' <<<"$latest_assets")
+  hex=$(jq -er --arg a "$asset" '.[$a].sha256' <<<"$latest_assets")
+  version=$(sed -E 's|.*/download/v([^/]+)/.*|\1|' <<<"$url")
   sri=$(nix hash convert --hash-algo sha256 --from base16 --to sri "$hex")
 
-  new_versions[$asset]="$version"
-  new_sris[$asset]="$sri"
-
   echo "$asset version: $version | sri: $sri"
-done
 
-# Update version strings
-sed -i \
-  -e "s|objects-version = \"${current_objects_version}\"|objects-version = \"${new_versions[objects]}\"|" \
-  -e "s|openmusic-version = \"${current_openmusic_version}\"|openmusic-version = \"${new_versions[openmusic]}\"|" \
-  -e "s|opensfx-version = \"${current_opensfx_version}\"|opensfx-version = \"${new_versions[opensfx]}\"|" \
-  -e "s|title-sequences-version = \"${current_title_sequences_version}\"|title-sequences-version = \"${new_versions[title-sequences]}\"|" \
-  "$package_file"
-
-declare -A asset_url_fragments
-asset_url_fragments[objects]="objects.zip"
-asset_url_fragments[openmusic]="openmusic.zip"
-asset_url_fragments[opensfx]="opensound.zip"
-asset_url_fragments[title-sequences]="title-sequences.zip"
-
-for asset in objects openmusic opensfx title-sequences; do
-  old_sri=$(rg -A2 "${asset_url_fragments[$asset]}" "$package_file" | rg -oP 'sha256-[^"]+')
-  sed -i "s|$old_sri|${new_sris[$asset]}|" "$package_file"
+  sed -i \
+    -e "s|${version_vars[$asset]} = \"[^\"]*\"|${version_vars[$asset]} = \"$version\"|" \
+    -e "/^ *$asset = fetchurl {/,/};/ s|hash = \"[^\"]*\"|hash = \"$sri\"|" \
+    "$package_file"
 done
 
-echo "Updating $package from $current_version to $latest_version ..."
 update-source-version "$package" "$latest_version"
