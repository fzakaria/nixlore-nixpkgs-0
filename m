From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] scala-cli: rework update script
Date: Fri, 14 Aug 2026 21:12:47 +0000
Message-ID: <552789.patch.ee891b64f753@nixpkgs.nixlore.dev>
In-Reply-To: <552789@nixpkgs.nixlore.dev>
References: <552789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552789/commits/ee891b64f7538232576dfeb4c5263d5256f6555c
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replaces the script with the one bloop grew, which is the same script:
shellcheck runs over it at build time, it refuses to downgrade, it fails
loudly when the release stops shipping an asset it needs, it writes
sources.json through a temporary file, and it supports the `commit`
updateScript feature.

Like bloop's it takes no arguments. The repository moves into sources.json
so that the release URL is written down once, and the sections of assets
to refresh are read from the file rather than passed in, which is what
lets one script serve this package and bloop, whose sources.json also has
a completions section.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/sc/scala-cli/package.nix  |  17 ++-
 pkgs/by-name/sc/scala-cli/sources.json |   1 +
 pkgs/by-name/sc/scala-cli/update.nix   | 204 ++++++++++++++++++-------
 3 files changed, 162 insertions(+), 60 deletions(-)

diff --git a/pkgs/by-name/sc/scala-cli/package.nix b/pkgs/by-name/sc/scala-cli/package.nix
index 894d42f38580..e0c66ca84152 100644
--- a/pkgs/by-name/sc/scala-cli/package.nix
+++ b/pkgs/by-name/sc/scala-cli/package.nix
@@ -16,7 +16,7 @@
 let
   pname = "scala-cli";
   sources = lib.importJSON ./sources.json;
-  inherit (sources) version assets;
+  inherit (sources) repo version assets;
 
   platforms = builtins.attrNames assets;
 in
@@ -43,7 +43,7 @@ stdenv.mkDerivation {
           or (throw "Unsupported platform ${stdenv.hostPlatform.system}");
     in
     fetchurl {
-      url = "https://github.com/Virtuslab/scala-cli/releases/download/v${version}/${asset.asset}";
+      url = "https://github.com/${repo}/releases/download/v${version}/${asset.asset}";
       inherit (asset) hash;
     };
   unpackPhase = ''
@@ -94,10 +94,15 @@ stdenv.mkDerivation {
     inherit platforms;
   };
 
-  passthru.updateScript = callPackage ./update.nix { } { inherit platforms pname version; };
+  passthru = {
+    updateScript = {
+      command = lib.getExe (callPackage ./update.nix { });
+      supportedFeatures = [ "commit" ];
+    };
 
-  passthru.tests.version = testers.testVersion {
-    package = scala-cli;
-    command = "scala-cli version --offline";
+    tests.version = testers.testVersion {
+      package = scala-cli;
+      command = "scala-cli version --offline";
+    };
   };
 }
diff --git a/pkgs/by-name/sc/scala-cli/sources.json b/pkgs/by-name/sc/scala-cli/sources.json
index 9ebfcfc5ef63..dc095ab612f0 100644
--- a/pkgs/by-name/sc/scala-cli/sources.json
+++ b/pkgs/by-name/sc/scala-cli/sources.json
@@ -1,4 +1,5 @@
 {
+  "repo": "VirtusLab/scala-cli",
   "version": "1.16.0",
   "assets": {
     "aarch64-darwin": {
diff --git a/pkgs/by-name/sc/scala-cli/update.nix b/pkgs/by-name/sc/scala-cli/update.nix
index d7dfcfc69649..b65775f99a96 100644
--- a/pkgs/by-name/sc/scala-cli/update.nix
+++ b/pkgs/by-name/sc/scala-cli/update.nix
@@ -1,60 +1,156 @@
 {
-  lib,
+  writeShellApplication,
+  coreutils,
   curl,
-  writeShellScript,
-  jq,
-  gnused,
   git,
+  jq,
   nix,
-  coreutils,
-}:
-{
-  platforms,
-  pname,
-  version,
 }:
 
-writeShellScript "${pname}-update-script" ''
-  set -o errexit
-  PATH=${
-    lib.makeBinPath [
-      curl
-      jq
-      gnused
-      git
-      nix
-      coreutils
-    ]
-  }
-
-  latest_version=$(curl -s "https://api.github.com/repos/VirtusLab/scala-cli/releases?per_page=1" | jq ".[0].tag_name" --raw-output | sed 's/^v//')
-
-  if [[ "${version}" = "$latest_version" ]]; then
-      echo "The new version same as the old version."
-      exit 0
-  fi
-
-  nixpkgs=$(git rev-parse --show-toplevel)
-  sources_json="$nixpkgs/pkgs/by-name/sc/scala-cli/sources.json"
-
-  platform_assets=()
-
-  for platform in ${lib.concatStringsSep " " platforms}; do
-    asset=$(jq ".assets.\"$platform\".asset" --raw-output < $sources_json)
-    release_asset_url="https://github.com/Virtuslab/scala-cli/releases/download/v$latest_version/$asset"
-
-    asset_hash=$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url "$release_asset_url")")
-
-    asset_object=$(jq --compact-output --null-input \
-      --arg asset "$asset" \
-      --arg hash "$asset_hash" \
-      --arg platform "$platform" \
-      '{asset: $asset, hash: $hash, platform: $platform}')
-    platform_assets+=($asset_object)
-  done
-
-  printf '%s\n' "''${platform_assets[@]}" | \
-    jq -s "map ( { (.platform): . | del(.platform) }) | add" | \
-    jq --arg version $latest_version \
-      '{ version: $version, assets: . }' > $sources_json
-''
+writeShellApplication {
+  name = "update-scala-cli";
+
+  runtimeInputs = [
+    coreutils
+    curl
+    git
+    jq
+    nix
+  ];
+
+  text = ''
+    # stdout is reserved for the JSON expected by the `commit` updateScript
+    # feature, everything else has to go to stderr.
+    attr_path="''${UPDATE_NIX_ATTR_PATH:-scala-cli}"
+
+    nixpkgs=$(git rev-parse --show-toplevel)
+    position=$(nix-instantiate --eval --json --attr "$attr_path.meta.position" "$nixpkgs" \
+      | jq --raw-output .)
+
+    # Everything else is read out of the file that is about to be rewritten.
+    sources_json="$(dirname "''${position%:*}")/sources.json"
+    repo=$(jq --raw-output .repo "$sources_json")
+    old_version=$(jq --raw-output .version "$sources_json")
+
+    auth=()
+    if [[ -n "''${GITHUB_TOKEN:-}" ]]; then
+      auth=(--header "Authorization: Bearer $GITHUB_TOKEN")
+    fi
+
+    release=$(curl --silent --show-error --fail "''${auth[@]}" \
+      "https://api.github.com/repos/$repo/releases/latest")
+    new_version=$(jq --raw-output '.tag_name // "" | ltrimstr("v")' <<< "$release")
+
+    # both versions end up inside Nix expressions below
+    version_pattern='^[0-9][0-9A-Za-z.+-]*$'
+
+    if [[ ! "$new_version" =~ $version_pattern ]]; then
+      echo "$repo published an implausible version: '$new_version'" >&2
+      exit 1
+    fi
+
+    if [[ ! "$old_version" =~ $version_pattern ]]; then
+      echo "$sources_json holds an implausible version: '$old_version'" >&2
+      exit 1
+    fi
+
+    order=$(nix-instantiate --eval \
+      --expr "builtins.compareVersions \"$new_version\" \"$old_version\"")
+
+    case "$order" in
+      0)
+        echo "$attr_path is already at the latest version $new_version." >&2
+        echo '[]'
+        exit 0
+        ;;
+      -1)
+        echo "refusing to downgrade $attr_path from $old_version to $new_version." >&2
+        exit 1
+        ;;
+    esac
+
+    # An asset that disappeared would otherwise surface as a bare 404 from
+    # nix-prefetch-url further down.
+    known=$(jq '[ to_entries[] | .value | objects | .[].asset ]' "$sources_json")
+    missing=$(jq --raw-output --argjson published "$(jq '[ .assets[].name ]' <<< "$release")" \
+      '[ .[] | select(IN($published[]) | not) ] | join(", ")' <<< "$known")
+
+    if [[ -n "$missing" ]]; then
+      echo "v$new_version does not ship $missing, listed in $sources_json" >&2
+      exit 1
+    fi
+
+    prefetch() {
+      local hash
+      hash=$(nix-prefetch-url --type sha256 \
+        "https://github.com/$repo/releases/download/v$new_version/$1")
+
+      nix-hash --to-sri --type sha256 "$hash"
+    }
+
+    # <section> -> { "<key>": { asset, hash }, ... } for each key in that section
+    collect() {
+      local section="$1"
+      local objects=()
+      local key asset hash
+
+      while read -r key; do
+        asset=$(jq --raw-output --arg section "$section" --arg key "$key" \
+          '.[$section][$key].asset' "$sources_json")
+        hash=$(prefetch "$asset")
+
+        objects+=("$(jq --null-input --compact-output \
+          --arg key "$key" \
+          --arg asset "$asset" \
+          --arg hash "$hash" \
+          '{ ($key): { asset: $asset, hash: $hash } }')")
+      done < <(jq --raw-output --arg section "$section" '.[$section] | keys[]' "$sources_json")
+
+      if [[ ''${#objects[@]} -eq 0 ]]; then
+        echo '{}'
+        return
+      fi
+
+      printf '%s\n' "''${objects[@]}" | jq --slurp add
+    }
+
+    # Every object-valued key is a section of { <key>: { asset, hash } }, repo
+    # and version being strings. Which sections exist is therefore data too.
+    sections='{}'
+
+    while read -r section; do
+      entries=$(collect "$section")
+      sections=$(jq --arg section "$section" --argjson entries "$entries" \
+        '. + { ($section): $entries }' <<< "$sections")
+    done < <(jq --raw-output 'to_entries[] | select(.value | type == "object") | .key' "$sources_json")
+
+    # Write beside the target and move into place, so that a failure cannot
+    # leave a truncated sources.json and an unbuildable package behind.
+    tmp=$(mktemp "$sources_json.XXXXXX")
+    trap 'rm -f "$tmp"' EXIT
+
+    jq --null-input \
+      --arg repo "$repo" \
+      --arg version "$new_version" \
+      --argjson sections "$sections" \
+      '{ repo: $repo, version: $version } + $sections' \
+      > "$tmp"
+
+    chmod --reference="$sources_json" "$tmp"
+    mv "$tmp" "$sources_json"
+
+    jq --null-input --compact-output \
+      --arg attrPath "$attr_path" \
+      --arg oldVersion "$old_version" \
+      --arg newVersion "$new_version" \
+      --arg file "$sources_json" \
+      --arg repo "$repo" \
+      '[ {
+        attrPath: $attrPath,
+        oldVersion: $oldVersion,
+        newVersion: $newVersion,
+        files: [ $file ],
+        commitBody: "https://github.com/\($repo)/releases/tag/v\($newVersion)"
+      } ]'
+  '';
+}
