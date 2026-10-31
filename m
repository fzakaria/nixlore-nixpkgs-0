From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] chatgpt: use nix-built primary runtime
Date: Sat, 31 Oct 2026 08:20:41 +0000
Message-ID: <581299.patch.7fd479cae2bb@nixpkgs.nixlore.dev>
In-Reply-To: <581299@nixpkgs.nixlore.dev>
References: <581299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581299/commits/7fd479cae2bb86a7884897b667eedde782a470d5
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The app downloads its Codex primary runtime into ~/.cache/codex-runtimes,
whose unpatched binaries do not run on NixOS. Package the runtime, point
the app at it and disable the in-app installer and updater. Upstream does
not publish a runtime for aarch64-linux yet.

update.sh now also tracks the runtime version.

Assisted-by: Claude Opus 5.5
---
 pkgs/by-name/ch/chatgpt/package.nix         |  85 +++++++--
 pkgs/by-name/ch/chatgpt/primary-runtime.nix |  97 ++++++++++
 pkgs/by-name/ch/chatgpt/source.json         |  10 +-
 pkgs/by-name/ch/chatgpt/update.sh           | 189 ++++++++++++--------
 4 files changed, 287 insertions(+), 94 deletions(-)
 create mode 100644 pkgs/by-name/ch/chatgpt/primary-runtime.nix

diff --git a/pkgs/by-name/ch/chatgpt/package.nix b/pkgs/by-name/ch/chatgpt/package.nix
index c58058d6324e..9dc8b3899acb 100644
--- a/pkgs/by-name/ch/chatgpt/package.nix
+++ b/pkgs/by-name/ch/chatgpt/package.nix
@@ -64,6 +64,9 @@
   xdg-utils,
   # override to null to use bundled codex
   codex,
+  # overriding to true greatly reduces the closure size,
+  # but requires nix-ld on NixOS.
+  skip-primary-runtime ? false,
 }:
 let
   inherit (stdenv.hostPlatform) isLinux isDarwin system;
@@ -78,27 +81,69 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
   __structuredAttrs = true;
 
-  postPatch = lib.optionalString isLinux ''
-    # autoPatchelf moves PT_INTERP beyond detect-libc's 2 KiB limit.
-    # Its process.report fallback crashes Electron.
-    asar extract usr/lib/chatgpt/resources/app.asar app
-    substituteInPlace app/node_modules/@parcel/watcher/index.js \
-      --replace-fail 'const family = familySync();' "const family = '${stdenv.hostPlatform.libc}';"
-    # Don't pack packages that were originally unpacked
-    unpackedDirs="$(
-      # Only descend into @scope directories
-      find usr/lib/chatgpt/resources/app.asar.unpacked/node_modules \
-        -mindepth 1 -maxdepth 2 \
-        ! -name '@*' -printf '%P\n' -prune |
-        paste -sd,
-    )"
-    asar pack app usr/lib/chatgpt/resources/app.asar \
-      --unpack-dir "node_modules/{$unpackedDirs}"
-  '';
+  postPatch =
+    lib.optionalString isLinux ''
+      # autoPatchelf moves PT_INTERP beyond detect-libc's 2 KiB limit.
+      # Its process.report fallback crashes Electron.
+      asar extract usr/lib/chatgpt/resources/app.asar app
+      substituteInPlace app/node_modules/@parcel/watcher/index.js \
+        --replace-fail 'const family = familySync();' "const family = '${stdenv.hostPlatform.libc}';"
+    ''
+    # Use the Nix-built primary runtime instead of downloading an unpatched one.
+    # Anchors avoid minified names that change between releases.
+    + lib.optionalString (finalAttrs.passthru.primaryRuntime != null) ''
+      # Like --replace-fail, but requires an exact match count across the bundle.
+      replaceInBundle() {
+        local mode=-F
+        if [[ $1 == -E ]]; then
+          mode=-E
+          shift
+        fi
+        local expected=$1 from=$2 to=$3 found
+        found=$({ grep -oh "$mode" -- "$from" app/.vite/build/*.js || true; } | wc -l)
+        if (( found != expected )); then
+          echo "expected $expected occurrence(s) of '$from', found $found" >&2
+          exit 1
+        fi
+        if [[ $mode == -F ]]; then
+          substituteInPlace $(grep -lF -- "$from" app/.vite/build/*.js) --replace-fail "$from" "$to"
+        else
+          sed -i -E "s#$from#$to#g" $(grep -lE -- "$from" app/.vite/build/*.js)
+        fi
+      }
+
+      # Resolve the default runtime root to the nix store.
+      replaceInBundle 4 'homedir(),".cache","codex-runtimes")' 'homedir()&&"${finalAttrs.passthru.primaryRuntime}/lib")'
+
+      # Refuse to install or update it.
+      replaceInBundle 1 '="manual_install"}){' '="manual_install"}){throw Error("The Codex runtime is managed by Nix.");'
+      replaceInBundle 1 'getStaticDisabledReason(){' 'getStaticDisabledReason(){return"managed-by-nix";'
+
+      # Sync its bundled plugins at startup like the read-only Windows runtime, from a writable copy.
+      replaceInBundle 1 '.resolve()))return()=>void 0;' '.resolve())&&!1)return()=>void 0;'
+      replaceInBundle 1 '"framework"===(0,' '!0||"framework"===(0,'
+      replaceInBundle -E 1 '\.rename\(([A-Za-z0-9_$]+),([A-Za-z0-9_$]+)\),\2\}finally\{' \
+        '.rename(\1,\2),require("node:child_process").execFileSync("${lib.getExe' coreutils "chmod"}",["-R","u+w",\2]),\2}finally{'
+
+      for js in app/.vite/build/*.js; do node --check "$js"; done
+    ''
+    + lib.optionalString isLinux ''
+      # Don't pack packages that were originally unpacked
+      unpackedDirs="$(
+        # Only descend into @scope directories
+        find usr/lib/chatgpt/resources/app.asar.unpacked/node_modules \
+          -mindepth 1 -maxdepth 2 \
+          ! -name '@*' -printf '%P\n' -prune |
+          paste -sd,
+      )"
+      asar pack app usr/lib/chatgpt/resources/app.asar \
+        --unpack-dir "node_modules/{$unpackedDirs}"
+    '';
 
   nativeBuildInputs = [
     makeWrapper
   ]
+  ++ lib.optionals (finalAttrs.passthru.primaryRuntime != null) [ nodejs-slim ]
   ++ lib.optionals isDarwin [
     unzip
     patchelf
@@ -188,7 +233,6 @@ stdenv.mkDerivation (finalAttrs: {
         find "$resources" -type f -name '*.musl.node' -delete
       ''
       + ''
-
         ln -sf ${lib.getExe tectonic-unwrapped} "$resources/tectonic/tectonic"
         ln -sf ${lib.getExe ripgrep} "$resources/rg"
         mkdir -p "$resources/cua_node/bin"
@@ -259,6 +303,11 @@ stdenv.mkDerivation (finalAttrs: {
     updateScript = ./update.sh;
     sources = lib.importJSON ./source.json;
     source = finalAttrs.passthru.sources.${system} or (throw "chatgpt is not supported on ${system}");
+    primaryRuntime =
+      if !skip-primary-runtime && (finalAttrs.passthru.source.primaryRuntime or null) != null then
+        callPackage ./primary-runtime.nix { inherit (finalAttrs.passthru) source sources; }
+      else
+        null;
     launcher = callPackage ./launcher.nix { };
   };
 
diff --git a/pkgs/by-name/ch/chatgpt/primary-runtime.nix b/pkgs/by-name/ch/chatgpt/primary-runtime.nix
new file mode 100644
index 000000000000..11ac3c09e75c
--- /dev/null
+++ b/pkgs/by-name/ch/chatgpt/primary-runtime.nix
@@ -0,0 +1,97 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  bash,
+  gitMinimal,
+  jq,
+  curl,
+  expat,
+  fontconfig,
+  freetype,
+  icu,
+  lcms2,
+  libjpeg,
+  libpng,
+  libxcrypt-legacy,
+  libxml2,
+  nspr,
+  nss,
+  openjpeg,
+  pixman,
+  zlib,
+
+  source,
+  sources,
+}:
+let
+  inherit (stdenv.hostPlatform.node) arch platform;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "chatgpt-primary-runtime";
+  inherit (source.primaryRuntime) version;
+  src = fetchurl source.primaryRuntime.src;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    jq
+  ];
+  buildInputs = [
+    stdenv.cc.cc.lib
+    curl
+    expat
+    fontconfig
+    freetype
+    icu
+    lcms2
+    libjpeg
+    libpng
+    libxcrypt-legacy
+    libxml2
+    nspr
+    nss
+    openjpeg
+    pixman
+    zlib
+  ];
+
+  # Sorting ELF program headers makes the bundled Node segfault.
+  patchelfFlags = [ "--no-sort" ];
+  dontBuild = true;
+  dontStrip = true;
+  strictDeps = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    root="$out/lib/codex-primary-runtime"
+    mkdir -p "$root"
+    cp -a . "$root/"
+    jq -e --arg version ${lib.escapeShellArg finalAttrs.version} \
+      --arg platform ${lib.escapeShellArg platform} --arg arch ${lib.escapeShellArg arch} \
+      '.bundleVersion == $version and .targetPlatform == $platform and .targetArch == $arch' \
+      "$root/runtime.json"
+
+    # Bundled Git requires Debian's libcurl-gnutls ABI, which Nixpkgs does not provide.
+    rm -r "$root/dependencies/native/git"
+    rm "$root/dependencies/bin/fallback/git"
+    ln -s ${lib.getExe gitMinimal} "$root/dependencies/bin/fallback/git"
+    find "$root" \
+      \( -name 'libstdc++.so*' -o -name 'libgcc_s.so*' \) -delete
+
+    HOST_PATH="$root/dependencies/python/bin:$root/dependencies/node/bin:${lib.makeBinPath [ bash ]}" \
+      patchShebangs --host "$root"
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Workspace runtime bundled with ChatGPT";
+    homepage = "https://developers.openai.com/codex/app";
+    license = lib.licenses.unfree;
+    platforms = lib.attrNames (
+      lib.filterAttrs (system: value: (value.primaryRuntime or null) != null) sources
+    );
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+})
diff --git a/pkgs/by-name/ch/chatgpt/source.json b/pkgs/by-name/ch/chatgpt/source.json
index f96d63ae5bb0..8e990795e42d 100644
--- a/pkgs/by-name/ch/chatgpt/source.json
+++ b/pkgs/by-name/ch/chatgpt/source.json
@@ -11,13 +11,21 @@
     "src": {
       "url": "https://persistent.oaistatic.com/codex-app-prod/linux/deb/pool/main/c/chatgpt/chatgpt_26.1111.21308_arm64.deb",
       "hash": "sha256-xcWqCQlo73oosnyu09AzdIidfIJQdogU60yuXZudmiU="
-    }
+    },
+    "primaryRuntime": null
   },
   "x86_64-linux": {
     "version": "26.1111.21308",
     "src": {
       "url": "https://persistent.oaistatic.com/codex-app-prod/linux/deb/pool/main/c/chatgpt/chatgpt_26.1111.21308_amd64.deb",
       "hash": "sha256-S0Q7xVc1ChsZO8LxuuIHyeo8n7XZT3yUpdPbqotVI1I="
+    },
+    "primaryRuntime": {
+      "version": "26.1030.10813",
+      "src": {
+        "url": "https://persistent.oaistatic.com/codex-primary-runtime/26.1030.10813/codex-primary-runtime-linux-x64-26.1030.10813.tar.xz",
+        "hash": "sha256-PP4SGXSACkAYYk7dIvQqDlfocoWQQgzVMG9v0Zfxe7I="
+      }
     }
   }
 }
diff --git a/pkgs/by-name/ch/chatgpt/update.sh b/pkgs/by-name/ch/chatgpt/update.sh
index fd5078d2be60..b7bd64c7b26f 100755
--- a/pkgs/by-name/ch/chatgpt/update.sh
+++ b/pkgs/by-name/ch/chatgpt/update.sh
@@ -1,103 +1,142 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl gzip jq libxml2
-# shellcheck shell=bash
+#!nix-shell -i bash -p asar curl dpkg gzip jq libxml2
+# shellcheck shell=bash disable=SC2016
 
 set -o errexit
 set -o nounset
 set -o pipefail
+shopt -s inherit_errexit
 
 BASE_URL="https://persistent.oaistatic.com/codex-app-prod"
-DARWIN_APPCAST_URL="$BASE_URL/appcast.xml"
-LINUX_REPOSITORY_URL="$BASE_URL/linux/deb"
+# Mirrors the app's primary runtime resolver for public builds (release "latest").
+RUNTIME_ARTIFACT="codex-primary-runtime"
+RUNTIME_LAYER="2096615506"
+RUNTIME_MANIFEST_BASE_URL="https://persistent.oaistatic.com"
+STATSIG_API="https://ab.chatgpt.com/v1"
 
 SOURCE_JSON=${SOURCE_JSON:-"$(dirname "${BASH_SOURCE[0]}")/source.json"}
+work=$(mktemp -d)
+updated=$(mktemp "$SOURCE_JSON.XXXXXXXX")
+trap 'rm -rf -- "$work"; rm -f -- "$updated"' EXIT
+cp "$SOURCE_JSON" "$work/source.json"
 
-get_field() {
-  local field="$1"
-  local metadata="$2"
+fetch() {
+  curl --fail --location --silent --show-error --connect-timeout 15 --max-time 120 "$@"
+}
 
-  sed -n "s/^$field: //p" <<< "$metadata" | head -n 1
+update_json() {
+  jq "$@" "$work/source.json" > "$work/next.json"
+  mv "$work/next.json" "$work/source.json"
 }
 
-fetch_linux_metadata() {
-  local architecture="$1"
+single_line() {
+  [[ -n "$2" && "$2" != *$'\n'* ]] || { echo "Expected exactly one $1" >&2; exit 1; }
+  printf '%s\n' "$2"
+}
 
-  curl --fail --location --silent --show-error \
-    "$LINUX_REPOSITORY_URL/dists/stable/main/binary-$architecture/Packages.gz" \
-    | gzip --decompress --stdout
+get_field() {
+  sed -n "s/^$1: //p" <<< "$2" | head -n 1
 }
 
-DARWIN_XML=$(curl --fail --location --silent --show-error "$DARWIN_APPCAST_URL")
+source_hash() {
+  local system="$1" version="$2" url="$3"
+  local old_hash
+  old_hash=$(jq -r --arg system "$system" --arg version "$version" --arg url "$url" \
+    '.[$system] | select(.version == $version and .src.url == $url) | .src.hash' "$SOURCE_JSON")
+  if [[ -n "$old_hash" ]]; then
+    printf '%s\n' "$old_hash"
+  else
+    nix --extra-experimental-features nix-command hash convert \
+      --hash-algo sha256 "$(nix-prefetch-url "$url")"
+  fi
+}
+
+DARWIN_XML=$(fetch "$BASE_URL/appcast.xml")
 DARWIN_VERSION=$(xmllint --xpath '/rss/channel/item[1]/*[local-name()="shortVersionString"]/text()' - <<< "$DARWIN_XML")
 DARWIN_URL=$(xmllint --xpath 'string(//item[1]/enclosure/@url)' - <<< "$DARWIN_XML")
+DARWIN_HASH=$(source_hash aarch64-darwin "$DARWIN_VERSION" "$DARWIN_URL")
+update_json --arg version "$DARWIN_VERSION" --arg url "$DARWIN_URL" --arg hash "$DARWIN_HASH" \
+  '.["aarch64-darwin"] |= (.version = $version | .src = {url: $url, hash: $hash})'
 
-for pair in \
-  "x86_64-linux amd64" \
-  "aarch64-linux arm64"; do
+for pair in "x86_64-linux amd64" "aarch64-linux arm64"; do
   read -r system architecture <<< "$pair"
-  metadata=$(fetch_linux_metadata "$architecture")
-
+  metadata=$(fetch "$BASE_URL/linux/deb/dists/stable/main/binary-$architecture/Packages.gz" | gzip --decompress --stdout)
   [[ $(get_field Package "$metadata") == chatgpt ]]
   [[ $(get_field Architecture "$metadata") == "$architecture" ]]
-
   version=$(get_field Version "$metadata")
-  filename=$(get_field Filename "$metadata")
+  url="$BASE_URL/linux/deb/$(get_field Filename "$metadata")"
+  hash=$(source_hash "$system" "$version" "$url")
+  update_json --arg system "$system" --arg version "$version" --arg url "$url" --arg hash "$hash" \
+    '.[$system] |= (.version = $version | .src = {url: $url, hash: $hash})'
+done
 
-  if [[ "$system" == x86_64-linux ]]; then
-    AMD64_VERSION=$version
-    AMD64_URL="$LINUX_REPOSITORY_URL/$filename"
-  else
-    ARM64_VERSION=$version
-    ARM64_URL="$LINUX_REPOSITORY_URL/$filename"
+# Use the app's pre-auth Statsig client to resolve the runtime config.
+deb=$(nix-prefetch-url --print-path \
+  "$(jq -r '.["x86_64-linux"].src.url' "$work/source.json")" \
+  "$(jq -r '.["x86_64-linux"].src.hash' "$work/source.json")" | tail -n 1)
+dpkg-deb --fsys-tarfile "$deb" | tar -x -C "$work" ./usr/lib/chatgpt/resources/app.asar
+asar_path="$work/usr/lib/chatgpt/resources/app.asar"
+mkdir "$work/app"
+while IFS= read -r asset; do
+  (cd "$work/app" && asar extract-file "$asar_path" "${asset#/}")
+done < <(asar list "$asar_path" | grep -E '^/\.vite/build/[^/]+\.js$')
+statsig_key=$(single_line "Statsig client key" \
+  "$(grep -ohE 'sdkKey:"client-[A-Za-z0-9]+"' "$work/app/"*.js | cut -d '"' -f 2 | sort -u)")
+
+# Only the Linux app bundle is patched to use a Nix-managed runtime.
+for entry in \
+  "x86_64-linux linux x64 linux-x86_64" \
+  "aarch64-linux linux arm64 linux-aarch64"; do
+  read -r system platform arch config_platform <<< "$entry"
+  version=$(jq -r --arg system "$system" '.[$system].version' "$work/source.json")
+
+  # Same user shape as the app's pre-auth Statsig client.
+  jq -n --arg version "$version" --arg platform "$platform" \
+    '{user: {customIDs: {stableID: "nixpkgs-update"}, appVersion: $version, custom: {platform: $platform}}, hash: "djb2"}' \
+    > "$work/statsig-request.json"
+  fetch --config <(printf 'header = "STATSIG-API-KEY: %s"\n' "$statsig_key") \
+    --header 'Content-Type: application/json' --data "@$work/statsig-request.json" \
+    --output "$work/statsig.json" "$STATSIG_API/initialize"
+  jq --arg layer "$RUNTIME_LAYER" --arg artifact "$RUNTIME_ARTIFACT" \
+    '.layer_configs[$layer].value[$artifact] // {}' "$work/statsig.json" > "$work/config.json"
+
+  # 1. The config's "latest" entry for this platform takes precedence.
+  jq --arg key "$config_platform" \
+    '.latest as $release | $release.platforms[$key]? // empty
+      | {bundleVersion: $release.bundleVersion, archiveUrl: .providers[0].url, archiveSha256: .digest, format}' \
+    "$work/config.json" > "$work/runtime.json"
+
+  # 2. Otherwise fall back to the public LATEST.json manifest.
+  if [[ ! -s "$work/runtime.json" ]]; then
+    base_url=$(jq -r --arg default "$RUNTIME_MANIFEST_BASE_URL" '.baseUrl // $default | sub("/+$"; "")' "$work/config.json")
+    manifest_url="$base_url/$RUNTIME_ARTIFACT/latest/$platform-$arch/LATEST.json"
+    status=$(curl --location --silent --show-error --connect-timeout 15 --max-time 120 \
+      --output "$work/runtime.json" --write-out '%{http_code}' "$manifest_url")
+    if [[ "$status" == 404 ]]; then
+      echo "No upstream primary runtime for $system" >&2
+      update_json --arg system "$system" '.[$system].primaryRuntime = null'
+      continue
+    fi
+    [[ "$status" == 200 ]] || { echo "$manifest_url returned HTTP $status" >&2; exit 1; }
   fi
+
+  jq -e '(.bundleVersion | type == "string" and length > 0)
+      and (.archiveUrl | type == "string" and startswith("https://"))
+      and (.archiveSha256 | type == "string" and test("^[0-9a-fA-F]{64}$"))
+      and ((.format // (.archiveUrl | capture("\\.(?<f>tar\\.(?:gz|xz)|zip)$").f // "tar.xz") | ascii_downcase)
+        | IN("tar.gz", "tar.xz"))' \
+    "$work/runtime.json" >/dev/null \
+    || { echo "Unsupported primary runtime for $system: $(cat "$work/runtime.json")" >&2; exit 1; }
+  runtime_hash=$(nix --extra-experimental-features nix-command hash convert \
+    --hash-algo sha256 --to sri "$(jq -r '.archiveSha256' "$work/runtime.json")")
+  update_json --arg system "$system" --arg hash "$runtime_hash" --slurpfile runtime "$work/runtime.json" \
+    '.[$system].primaryRuntime = {version: $runtime[0].bundleVersion, src: {url: $runtime[0].archiveUrl, hash: $hash}}'
 done
 
-if [[ -f "$SOURCE_JSON" ]] && jq -e \
-  --arg darwin_version "$DARWIN_VERSION" \
-  --arg darwin_url "$DARWIN_URL" \
-  --arg amd64_version "$AMD64_VERSION" \
-  --arg amd64_url "$AMD64_URL" \
-  --arg arm64_version "$ARM64_VERSION" \
-  --arg arm64_url "$ARM64_URL" \
-  '.["aarch64-darwin"].version == $darwin_version
-    and .["aarch64-darwin"].src.url == $darwin_url
-    and .["x86_64-linux"].version == $amd64_version
-    and .["x86_64-linux"].src.url == $amd64_url
-    and .["aarch64-linux"].version == $arm64_version
-    and .["aarch64-linux"].src.url == $arm64_url' \
-  "$SOURCE_JSON" >/dev/null; then
-  echo "chatgpt is already up to date" >&2
-  exit 0
+jq . "$work/source.json" > "$updated"
+if cmp --silent "$updated" "$SOURCE_JSON"; then
+  echo "chatgpt and its primary runtimes are already up to date" >&2
+else
+  chmod 644 "$updated"
+  mv "$updated" "$SOURCE_JSON"
 fi
-
-DARWIN_HASH=$(nix --extra-experimental-features nix-command hash convert \
-  --hash-algo sha256 "$(nix-prefetch-url "$DARWIN_URL")")
-AMD64_HASH=$(nix --extra-experimental-features nix-command hash convert \
-  --hash-algo sha256 "$(nix-prefetch-url "$AMD64_URL")")
-ARM64_HASH=$(nix --extra-experimental-features nix-command hash convert \
-  --hash-algo sha256 "$(nix-prefetch-url "$ARM64_URL")")
-
-jq -n \
-  --arg darwin_version "$DARWIN_VERSION" \
-  --arg darwin_url "$DARWIN_URL" \
-  --arg darwin_hash "$DARWIN_HASH" \
-  --arg amd64_version "$AMD64_VERSION" \
-  --arg amd64_url "$AMD64_URL" \
-  --arg amd64_hash "$AMD64_HASH" \
-  --arg arm64_version "$ARM64_VERSION" \
-  --arg arm64_url "$ARM64_URL" \
-  --arg arm64_hash "$ARM64_HASH" \
-  '{
-    "aarch64-darwin": {
-      "version": $darwin_version,
-      "src": { "url": $darwin_url, "hash": $darwin_hash }
-    },
-    "aarch64-linux": {
-      "version": $arm64_version,
-      "src": { "url": $arm64_url, "hash": $arm64_hash }
-    },
-    "x86_64-linux": {
-      "version": $amd64_version,
-      "src": { "url": $amd64_url, "hash": $amd64_hash }
-    }
-  }' > "$SOURCE_JSON"
