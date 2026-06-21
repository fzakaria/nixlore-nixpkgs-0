From: "Mynacol" <git@mynacol.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] treewide: use source-built rusty-v8 where feasible
Date: Sun, 21 Jun 2026 14:24:41 +0000
Message-ID: <533935.patch.fdc11483eea6@nixpkgs.nixlore.dev>
In-Reply-To: <533935@nixpkgs.nixlore.dev>
References: <533935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533935/commits/fdc11483eea601bf8a2b75b7e047cbed96eab686
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This modifies brioche, codex, codex-acp, goose-cli and spacetimedb to
use a source-built rusty-v8 version using the new buildRustyV8 function.
It also adapts the update scripts to also update the rusty-v8 version as
needed. The update script of codex-acp is noteworthy, as it also needs
to update additional attributes.

The packages vl-convert-python, windmill and router also use rusty-v8,
but ancient versions. They are left as is with binary rusty-v8 versions.

Assisted-by: opencode + deepseek-v4-flash
---
 pkgs/by-name/br/brioche/fetchers.nix        |  20 --
 pkgs/by-name/br/brioche/librusty_v8.nix     |  13 -
 pkgs/by-name/br/brioche/package.nix         |  31 ++-
 pkgs/by-name/br/brioche/update-librusty.sh  |  47 ----
 pkgs/by-name/br/brioche/update.sh           |  25 ++
 pkgs/by-name/co/codex-acp/librusty_v8.nix   |  24 --
 pkgs/by-name/co/codex-acp/package.nix       |  19 +-
 pkgs/by-name/co/codex-acp/update.sh         | 270 ++++++--------------
 pkgs/by-name/co/codex/fetchers.nix          |  20 --
 pkgs/by-name/co/codex/librusty_v8.nix       |  12 -
 pkgs/by-name/co/codex/package.nix           |  21 +-
 pkgs/by-name/co/codex/update.sh             |  26 ++
 pkgs/by-name/go/goose-cli/fetchers.nix      |  21 --
 pkgs/by-name/go/goose-cli/librusty_v8.nix   |  12 -
 pkgs/by-name/go/goose-cli/package.nix       |  22 +-
 pkgs/by-name/go/goose-cli/update.sh         |  25 ++
 pkgs/by-name/sp/spacetimedb/fetchers.nix    |  21 --
 pkgs/by-name/sp/spacetimedb/librusty_v8.nix |  12 -
 pkgs/by-name/sp/spacetimedb/package.nix     |  24 +-
 pkgs/by-name/sp/spacetimedb/update.sh       |  25 ++
 20 files changed, 262 insertions(+), 428 deletions(-)
 delete mode 100644 pkgs/by-name/br/brioche/fetchers.nix
 delete mode 100644 pkgs/by-name/br/brioche/librusty_v8.nix
 delete mode 100755 pkgs/by-name/br/brioche/update-librusty.sh
 create mode 100755 pkgs/by-name/br/brioche/update.sh
 delete mode 100644 pkgs/by-name/co/codex-acp/librusty_v8.nix
 delete mode 100644 pkgs/by-name/co/codex/fetchers.nix
 delete mode 100644 pkgs/by-name/co/codex/librusty_v8.nix
 create mode 100755 pkgs/by-name/co/codex/update.sh
 delete mode 100644 pkgs/by-name/go/goose-cli/fetchers.nix
 delete mode 100644 pkgs/by-name/go/goose-cli/librusty_v8.nix
 create mode 100755 pkgs/by-name/go/goose-cli/update.sh
 delete mode 100644 pkgs/by-name/sp/spacetimedb/fetchers.nix
 delete mode 100644 pkgs/by-name/sp/spacetimedb/librusty_v8.nix
 create mode 100755 pkgs/by-name/sp/spacetimedb/update.sh

diff --git a/pkgs/by-name/br/brioche/fetchers.nix b/pkgs/by-name/br/brioche/fetchers.nix
deleted file mode 100644
index 41b800a6e63c..000000000000
--- a/pkgs/by-name/br/brioche/fetchers.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-# not a stable interface, do not reference outside the windmill package but make a copy if you need
-{
-  lib,
-  stdenv,
-  fetchurl,
-}:
-
-{
-  fetchLibrustyV8 =
-    args:
-    fetchurl {
-      name = "librusty_v8-${args.version}";
-      url = "https://github.com/denoland/rusty_v8/releases/download/v${args.version}/librusty_v8_release_${stdenv.hostPlatform.rust.rustcTarget}.a.gz";
-      sha256 = args.shas.${stdenv.hostPlatform.system};
-      meta = {
-        inherit (args) version;
-        sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-      };
-    };
-}
diff --git a/pkgs/by-name/br/brioche/librusty_v8.nix b/pkgs/by-name/br/brioche/librusty_v8.nix
deleted file mode 100644
index 00cbd562c0ae..000000000000
--- a/pkgs/by-name/br/brioche/librusty_v8.nix
+++ /dev/null
@@ -1,13 +0,0 @@
-# auto-generated file -- DO NOT EDIT!
-{ fetchLibrustyV8 }:
-
-fetchLibrustyV8 {
-  version = "146.9.0";
-  shas = {
-    # NOTE; Follows supported platforms of package (see meta.platforms attribute)!
-    x86_64-linux = "167yh6wabn154axrylam4p76n5a411rqjdgaza4dwsfc5cg2zvv2";
-    aarch64-linux = "1lmpqndmv9lyzsca1sx4prw76fsnk63cr1i15jdmk764j3zyyki6";
-    x86_64-darwin = "1zdlwgq3kgd931ppd9afvqkn45vg8gjsz6k8jb2vnbwzf03grsv0";
-    aarch64-darwin = "0hm2wdkd5palsxdw0r9y5365gdww7f37g5z9260sa639211lipp4";
-  };
-}
diff --git a/pkgs/by-name/br/brioche/package.nix b/pkgs/by-name/br/brioche/package.nix
index e6597a43eebe..fb07a4cb1a02 100644
--- a/pkgs/by-name/br/brioche/package.nix
+++ b/pkgs/by-name/br/brioche/package.nix
@@ -3,19 +3,26 @@
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
-  callPackage,
-  librusty_v8 ? (
-    callPackage ./librusty_v8.nix {
-      inherit (callPackage ./fetchers.nix { }) fetchLibrustyV8;
-    }
-  ),
+  buildRustyV8,
   openssl,
   tzdata,
   versionCheckHook,
-  _experimental-update-script-combinators,
-  nix-update-script,
 }:
 
+let
+  librusty_v8 = buildRustyV8 rec {
+    version = "146.9.0";
+    src = fetchFromGitHub {
+      owner = "denoland";
+      repo = "rusty_v8";
+      tag = "v${version}";
+      fetchSubmodules = true;
+      hash = "sha256-7nmt+gQDwJS+Xz4yfbBAPlEn7gx+sxIPyTyy5BPF2tQ=";
+    };
+    cargoHash = "sha256-iqJ9xLHXsMgJu2HzIlA8/GrI9Q7bUg2NsuA/8hsNkQk=";
+  };
+in
+
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "brioche";
   version = "0.1.7";
@@ -51,10 +58,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   versionCheckProgramArg = "--version";
   doInstallCheck = true;
 
-  passthru.updateScript = _experimental-update-script-combinators.sequence [
-    (nix-update-script { })
-    ./update-librusty.sh
-  ];
+  passthru = {
+    updateScript = ./update.sh;
+    inherit librusty_v8;
+  };
 
   meta = {
     description = "Package manager for building and running complex software projects";
diff --git a/pkgs/by-name/br/brioche/update-librusty.sh b/pkgs/by-name/br/brioche/update-librusty.sh
deleted file mode 100755
index 0ba452c803f5..000000000000
--- a/pkgs/by-name/br/brioche/update-librusty.sh
+++ /dev/null
@@ -1,47 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p gnugrep gnused nix jq
-# shellcheck shell=bash
-
-set -eu -o pipefail
-
-echo "librusty_v8: UPDATING"
-
-# ASSUMES; The Cargo.lock file is located at <REPO>/backend/Cargo.toml
-
-BRIOCHE_LATEST_VERSION=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} --silent --fail --location "https://api.github.com/repos/brioche-dev/brioche/releases/latest" | jq --raw-output .tag_name)
-CARGO_LOCK=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} --silent --fail --location "https://github.com/brioche-dev/brioche/raw/$BRIOCHE_LATEST_VERSION/Cargo.lock")
-
-PACKAGE_DIR=$(dirname "$(readlink --canonicalize-existing "${BASH_SOURCE[0]}")")
-OUTPUT_FILE="$PACKAGE_DIR/librusty_v8.nix"
-NEW_VERSION=$(echo "$CARGO_LOCK" | grep --after-context 5 'name = "v8"' | grep 'version =' | sed -E 's/version = "//;s/"//')
-
-CURRENT_VERSION=""
-if [ -f "$OUTPUT_FILE" ]; then
-  CURRENT_VERSION="$(grep 'version =' "$OUTPUT_FILE" | sed -E 's/version = "//;s/"//')"
-fi
-
-if [ "$CURRENT_VERSION" == "$NEW_VERSION" ]; then
-  echo "No update needed, $CURRENT_VERSION is already latest"
-  exit 0
-fi
-
-TEMP_FILE="$OUTPUT_FILE.tmp"
-cat >"$TEMP_FILE" <<EOF
-# auto-generated file -- DO NOT EDIT!
-{ fetchLibrustyV8 }:
-
-fetchLibrustyV8 {
-  version = "$NEW_VERSION";
-  shas = {
-    # NOTE; Follows supported platforms of package (see meta.platforms attribute)!
-    x86_64-linux = "$(nix-prefetch-url --type sha256 https://github.com/denoland/rusty_v8/releases/download/v"$NEW_VERSION"/librusty_v8_release_x86_64-unknown-linux-gnu.a.gz)";
-    aarch64-linux = "$(nix-prefetch-url --type sha256 https://github.com/denoland/rusty_v8/releases/download/v"$NEW_VERSION"/librusty_v8_release_aarch64-unknown-linux-gnu.a.gz)";
-    x86_64-darwin = "$(nix-prefetch-url --type sha256 https://github.com/denoland/rusty_v8/releases/download/v"$NEW_VERSION"/librusty_v8_release_x86_64-apple-darwin.a.gz)";
-    aarch64-darwin = "$(nix-prefetch-url --type sha256 https://github.com/denoland/rusty_v8/releases/download/v"$NEW_VERSION"/librusty_v8_release_aarch64-apple-darwin.a.gz)";
-  };
-}
-EOF
-
-mv "$TEMP_FILE" "$OUTPUT_FILE"
-
-echo "librusty_v8: UPDATE DONE"
diff --git a/pkgs/by-name/br/brioche/update.sh b/pkgs/by-name/br/brioche/update.sh
new file mode 100755
index 000000000000..d72b4a9f13d7
--- /dev/null
+++ b/pkgs/by-name/br/brioche/update.sh
@@ -0,0 +1,25 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nix-update curl yq
+
+set -euo pipefail
+
+# Update brioche
+old_version="$(nix-instantiate --raw --eval -A brioche.version)"
+nix-update brioche
+new_version="$(nix-instantiate --raw --eval -A brioche.version)"
+
+if [ "$old_version" = "$new_version" ]; then
+  echo "No brioche update, nothing to do"
+  exit 0
+fi
+
+# Extract v8 version from brioche's Cargo.lock
+new_v8_version="$(curl -sL "https://raw.githubusercontent.com/brioche-dev/brioche/refs/tags/v$new_version/Cargo.lock" | \
+  tomlq -r '.package[] | select(.name == "v8") | .version')"
+
+echo "Updating librusty_v8 to $new_v8_version"
+
+# Update librusty_v8 via nix-update on the passthru
+nix-update brioche.librusty_v8 "--version=$new_v8_version" --override-filename pkgs/by-name/br/brioche/package.nix
+
+echo "Updated brioche to $new_version with rusty-v8 $new_v8_version"
diff --git a/pkgs/by-name/co/codex-acp/librusty_v8.nix b/pkgs/by-name/co/codex-acp/librusty_v8.nix
deleted file mode 100644
index c2f00c5fe62e..000000000000
--- a/pkgs/by-name/co/codex-acp/librusty_v8.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-# auto-generated file -- DO NOT EDIT!
-{
-  lib,
-  stdenv,
-  fetchurl,
-}:
-
-fetchurl {
-  name = "librusty_v8-146.4.0";
-  url = "https://github.com/denoland/rusty_v8/releases/download/v146.4.0/librusty_v8_release_${stdenv.hostPlatform.rust.rustcTarget}.a.gz";
-  hash =
-    {
-      x86_64-linux = "sha256-5ktNmeSuKTouhGJEqJuAF4uhA4LBP7WRwfppaPUpEVM=";
-      aarch64-linux = "sha256-2/FlsHyBvbBUvARrQ9I+afz3vMGkwbW0d2mDpxBi7Ng=";
-      x86_64-darwin = "sha256-YwzSQPG77NsHFBfcGDh6uBz2fFScHFFaC0/Pnrpke7c=";
-      aarch64-darwin = "sha256-v+LJvjKlbChUbw+WWCXuaPv2BkBfMQzE4XtEilaM+Yo=";
-    }
-    .${stdenv.hostPlatform.system}
-      or (throw "librusty_v8 146.4.0 is not available for ${stdenv.hostPlatform.system}");
-  meta = {
-    version = "146.4.0";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-  };
-}
diff --git a/pkgs/by-name/co/codex-acp/package.nix b/pkgs/by-name/co/codex-acp/package.nix
index e32beee8a39f..3bc6e9fa2f8a 100644
--- a/pkgs/by-name/co/codex-acp/package.nix
+++ b/pkgs/by-name/co/codex-acp/package.nix
@@ -1,16 +1,26 @@
 {
   lib,
   stdenv,
-  callPackage,
   fetchFromGitHub,
   rustPlatform,
   pkg-config,
   openssl,
   libcap,
   bubblewrap,
-  librusty_v8 ? callPackage ./librusty_v8.nix { },
+  buildRustyV8,
 }:
 let
+  librusty_v8 = buildRustyV8 rec {
+    version = "146.4.0";
+    src = fetchFromGitHub {
+      owner = "denoland";
+      repo = "rusty_v8";
+      tag = "v${version}";
+      fetchSubmodules = true;
+      hash = "sha256-ABlfRtfkxyOCs8dpsSBx3UMYYRz9rUAb7N6CpQgZdMU=";
+    };
+    cargoHash = "sha256-R629/gy46x5pXR9Ig0XCcv42nGHhq0e+n/QaNDCAvXs=";
+  };
   # codex-acp 0.13.0 pins openai/codex rust-v0.128.0 in Cargo.lock.
   codexRev = "e4310be51f617f5e60382038fa9cbf53a2429ca4";
   codexHash = "sha256-v2W0eslPOPHxHX76+bnkE/f4y+MnQuopeOoAC5X16TA=";
@@ -62,7 +72,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   doCheck = false;
 
-  passthru.updateScript = ./update.sh;
+  passthru = {
+    updateScript = ./update.sh;
+    inherit librusty_v8;
+  };
 
   meta = {
     description = "An ACP-compatible coding agent powered by Codex";
diff --git a/pkgs/by-name/co/codex-acp/update.sh b/pkgs/by-name/co/codex-acp/update.sh
index 2a8328e7bcf5..2cac1c38054d 100755
--- a/pkgs/by-name/co/codex-acp/update.sh
+++ b/pkgs/by-name/co/codex-acp/update.sh
@@ -1,210 +1,92 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p bash cacert common-updater-scripts coreutils curl gnutar jq nix-update
+#!nix-shell -i bash -p nix-update curl yq
 
 set -euo pipefail
 
-PACKAGE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
-NIXPKGS_ROOT="$(realpath "$PACKAGE_DIR/../../../..")"
-PACKAGE_NIX="$PACKAGE_DIR/package.nix"
-LIBRUSTY_V8_NIX="$PACKAGE_DIR/librusty_v8.nix"
-ATTR_PATH=codex-acp
-OWNER="zed-industries"
-REPO="codex-acp"
-
-github_api_get() {
-  local url="$1"
-  local curl_args=(
-    --fail
-    --silent
-    --show-error
-    -H "Accept: application/vnd.github+json"
-  )
-
-  if [[ -n "${GITHUB_TOKEN:-}" ]]; then
-    curl_args+=(-H "Authorization: Bearer ${GITHUB_TOKEN}")
-  fi
-
-  curl "${curl_args[@]}" "$url"
-}
+# Update codex-acp
+old_version="$(nix-instantiate --raw --eval -A codex-acp.version)"
+nix-update codex-acp
+new_version="$(nix-instantiate --raw --eval -A codex-acp.version)"
 
-normalize_version() {
-  local version="$1"
-  echo "${version#v}"
-}
-
-prefetch_sri() {
-  local url="$1"
-  local unpack="${2:-false}"
-  local raw_hash
-  local args=(--type sha256)
-
-  if [[ "$unpack" == "true" ]]; then
-    args+=(--unpack)
-  fi
+if [ "$old_version" = "$new_version" ]; then
+  echo "No codex-acp update, nothing to do"
+  exit 0
+fi
 
-  raw_hash="$(nix-prefetch-url "${args[@]}" "$url")"
-  nix hash convert --to sri --hash-algo sha256 "$raw_hash"
-}
+PACKAGE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
+PACKAGE_NIX="$PACKAGE_DIR/package.nix"
 
-parse_release_metadata() {
-  local cargo_lock="$1"
-  local codex_metadata codex_tag codex_rev v8_version
+# Fetch Cargo.lock for the new version
+cargo_lock="$(curl -sL "https://raw.githubusercontent.com/zed-industries/codex-acp/refs/tags/v$new_version/Cargo.lock")"
 
-  codex_metadata="$(
-    sed -nE 's|.*git\+https://github\.com/openai/codex\?tag=([^#"]+)#([0-9a-f]+).*|\1 \2|p' "$cargo_lock" \
-      | head -n1
-  )"
-  if [[ -z "$codex_metadata" ]]; then
-    echo "Could not find pinned openai/codex dependency in Cargo.lock" >&2
-    return 1
-  fi
-  read -r codex_tag codex_rev <<<"$codex_metadata"
-  if [[ -z "$codex_tag" || -z "$codex_rev" ]]; then
-    echo "Could not parse pinned openai/codex dependency in Cargo.lock" >&2
-    return 1
-  fi
+# Extract v8 version from Cargo.lock
+new_v8_version="$(echo "$cargo_lock" | tomlq -r '.package[] | select(.name == "v8") | .version')"
 
-  v8_version="$(
-    awk '
-      /^\[\[package\]\]$/ { in_pkg = 1; is_v8 = 0; next }
-      in_pkg && /^name = "v8"$/ { is_v8 = 1; next }
-      in_pkg && is_v8 && /^version = "/ {
-        gsub(/^version = "/, "")
-        gsub(/"$/, "")
-        print
-        exit
-      }
-    ' "$cargo_lock"
-  )"
-  if [[ -z "$v8_version" ]]; then
-    echo "Could not find v8 package version in Cargo.lock" >&2
-    return 1
-  fi
+echo "Updating librusty_v8 to $new_v8_version"
 
-  printf '%s\n%s\n%s\n' "$codex_tag" "$codex_rev" "$v8_version"
-}
+# Update librusty_v8 via nix-update on the passthru
+nix-update codex-acp.librusty_v8 "--version=$new_v8_version" --override-filename pkgs/by-name/co/codex-acp/package.nix
 
-update_codex_pins() {
-  local tmp
-  tmp="$(mktemp)"
+# Extract pinned openai/codex source from Cargo.lock (first match)
+codex_source="$(echo "$cargo_lock" | tomlq -r 'limit(1; .package[] | select(.source // "" | contains("github.com/openai/codex")) | .source)')"
+if [[ -z "$codex_source" ]]; then
+  echo "Could not find pinned openai/codex dependency in Cargo.lock" >&2
+  exit 1
+fi
+codex_tag="$(echo "$codex_source" | sed -nE 's/.*\?tag=([^#]+).*/\1/p')"
+codex_rev="$(echo "$codex_source" | sed -nE 's/.*#([0-9a-f]+)$/\1/p')"
+if [[ -z "$codex_tag" || -z "$codex_rev" ]]; then
+  echo "Could not parse pinned openai/codex dependency from Cargo.lock" >&2
+  exit 1
+fi
 
-  awk \
-    -v latest_version="$latest_version" \
-    -v codex_tag="$CODEX_TAG" \
-    -v codex_rev="$CODEX_REV" \
-    -v codex_hash="$CODEX_HASH" '
-    /# codex-acp [^ ]+ pins openai\/codex rust-v[0-9.]+ in Cargo.lock\./ {
-      comment_count++
-      sub(/# codex-acp [^ ]+ pins openai\/codex rust-v[0-9.]+ in Cargo.lock\./, "# codex-acp " latest_version " pins openai/codex " codex_tag " in Cargo.lock.")
+echo "pinned codex tag: $codex_tag"
+echo "pinned codex rev: $codex_rev"
+
+# Prefetch codex source hash
+codex_hash="$(nix-prefetch-url --type sha256 --unpack "https://github.com/openai/codex/archive/${codex_rev}.tar.gz")"
+codex_hash="$(nix hash to-sri --type sha256 "$codex_hash")"
+
+# Update codexRev, codexHash, and the comment in package.nix
+tmp="$(mktemp)"
+awk \
+  -v codex_rev="$codex_rev" \
+  -v codex_hash="$codex_hash" \
+  -v codex_tag="$codex_tag" \
+  -v new_version="$new_version" '
+  BEGIN {
+    comment_count = 0
+    rev_count = 0
+    hash_count = 0
+  }
+  /codexRev = "[0-9a-f]+";/ {
+    rev_count++
+    sub(/codexRev = "[0-9a-f]+";/, "codexRev = \"" codex_rev "\";")
+  }
+  /codexHash = "sha256-[^"]+";/ {
+    hash_count++
+    sub(/codexHash = "sha256-[^"]+";/, "codexHash = \"" codex_hash "\";")
+  }
+  /# codex-acp [^ ]+ pins openai\/codex/ {
+    comment_count++
+    sub(/# codex-acp [^ ]+ pins openai\/codex [^ ]+ in Cargo\.lock\./, "# codex-acp " new_version " pins openai/codex " codex_tag " in Cargo.lock.")
+  }
+  { print }
+  END {
+    if (comment_count != 1) {
+      print "Failed to update codex pin comment in package.nix" > "/dev/stderr"
+      exit 1
     }
-    /codexRev = "[0-9a-f]+";/ {
-      rev_count++
-      sub(/codexRev = "[0-9a-f]+";/, "codexRev = \"" codex_rev "\";")
+    if (rev_count != 1) {
+      print "Failed to update codexRev in package.nix" > "/dev/stderr"
+      exit 1
     }
-    /codexHash = "sha256-[^"]+";/ {
-      hash_count++
-      sub(/codexHash = "sha256-[^"]+";/, "codexHash = \"" codex_hash "\";")
+    if (hash_count != 1) {
+      print "Failed to update codexHash in package.nix" > "/dev/stderr"
+      exit 1
     }
-    { print }
-    END {
-      if (comment_count != 1) {
-        print "Failed to update codex pin comment in package.nix" > "/dev/stderr"
-        exit 1
-      }
-      if (rev_count != 1) {
-        print "Failed to update codexRev in package.nix" > "/dev/stderr"
-        exit 1
-      }
-      if (hash_count != 1) {
-        print "Failed to update codexHash in package.nix" > "/dev/stderr"
-        exit 1
-      }
-    }
-  ' "$PACKAGE_NIX" >"$tmp"
-
-  mv "$tmp" "$PACKAGE_NIX"
-}
-
-write_librusty_v8_nix() {
-  cat >"$LIBRUSTY_V8_NIX" <<EOF
-# auto-generated file -- DO NOT EDIT!
-{
-  lib,
-  stdenv,
-  fetchurl,
-}:
-
-fetchurl {
-  name = "librusty_v8-${V8_VERSION}";
-  url = "https://github.com/denoland/rusty_v8/releases/download/v${V8_VERSION}/librusty_v8_release_\${stdenv.hostPlatform.rust.rustcTarget}.a.gz";
-  hash =
-    {
-      x86_64-linux = "${V8_HASH_X86_64_LINUX}";
-      aarch64-linux = "${V8_HASH_AARCH64_LINUX}";
-      x86_64-darwin = "${V8_HASH_X86_64_DARWIN}";
-      aarch64-darwin = "${V8_HASH_AARCH64_DARWIN}";
-    }
-    .\${stdenv.hostPlatform.system}
-    or (throw "librusty_v8 ${V8_VERSION} is not available for \${stdenv.hostPlatform.system}");
-  meta = {
-    version = "${V8_VERSION}";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-  };
-}
-EOF
-}
-
-cd "$NIXPKGS_ROOT"
-
-current_version="$(nix eval --raw -f . "${ATTR_PATH}.version")"
-latest_version="${CODEX_ACP_LATEST_VERSION_OVERRIDE:-}"
-if [[ -z "$latest_version" ]]; then
-  latest_version="$(github_api_get "https://api.github.com/repos/${OWNER}/${REPO}/releases/latest" | jq --raw-output '.tag_name')"
-fi
-latest_version="$(normalize_version "$latest_version")"
-
-echo "latest  version: $latest_version"
-echo "current version: $current_version"
-
-if [[ "$latest_version" == "$current_version" ]]; then
-  echo "codex-acp is already up to date"
-  exit 0
-fi
-
-tmpdir="$(mktemp -d)"
-trap 'rm -rf "$tmpdir"' EXIT
-
-source_tarball="$tmpdir/codex-acp-${latest_version}.tar.gz"
-source_root="$tmpdir/codex-acp-${latest_version}"
-
-curl --fail --silent --show-error --location \
-  "https://github.com/${OWNER}/${REPO}/archive/refs/tags/v${latest_version}.tar.gz" \
-  --output "$source_tarball"
-tar -xzf "$source_tarball" -C "$tmpdir"
-
-mapfile -t release_metadata < <(parse_release_metadata "$source_root/Cargo.lock")
-CODEX_TAG="${release_metadata[0]}"
-CODEX_REV="${release_metadata[1]}"
-V8_VERSION="${release_metadata[2]}"
-export CODEX_REV
-
-echo "pinned codex tag: $CODEX_TAG"
-echo "pinned codex rev: $CODEX_REV"
-echo "pinned v8 version: $V8_VERSION"
-
-src_hash="$(prefetch_sri "https://github.com/${OWNER}/${REPO}/archive/refs/tags/v${latest_version}.tar.gz" true)"
-CODEX_HASH="$(prefetch_sri "https://github.com/openai/codex/archive/${CODEX_REV}.tar.gz" true)"
-export CODEX_HASH
-
-V8_HASH_X86_64_LINUX="$(prefetch_sri "https://github.com/denoland/rusty_v8/releases/download/v${V8_VERSION}/librusty_v8_release_x86_64-unknown-linux-gnu.a.gz")"
-V8_HASH_AARCH64_LINUX="$(prefetch_sri "https://github.com/denoland/rusty_v8/releases/download/v${V8_VERSION}/librusty_v8_release_aarch64-unknown-linux-gnu.a.gz")"
-V8_HASH_X86_64_DARWIN="$(prefetch_sri "https://github.com/denoland/rusty_v8/releases/download/v${V8_VERSION}/librusty_v8_release_x86_64-apple-darwin.a.gz")"
-V8_HASH_AARCH64_DARWIN="$(prefetch_sri "https://github.com/denoland/rusty_v8/releases/download/v${V8_VERSION}/librusty_v8_release_aarch64-apple-darwin.a.gz")"
-export V8_VERSION V8_HASH_X86_64_LINUX V8_HASH_AARCH64_LINUX V8_HASH_X86_64_DARWIN V8_HASH_AARCH64_DARWIN
-
-update-source-version "$ATTR_PATH" "$latest_version" "$src_hash" --ignore-same-version
-update_codex_pins
-write_librusty_v8_nix
-nix-update "$ATTR_PATH" --version skip
+  }
+' "$PACKAGE_NIX" > "$tmp"
+mv "$tmp" "$PACKAGE_NIX"
 
-echo "updated codex-acp to $latest_version"
+echo "Updated codex-acp to $new_version with rusty-v8 $new_v8_version (codex $codex_tag)"
diff --git a/pkgs/by-name/co/codex/fetchers.nix b/pkgs/by-name/co/codex/fetchers.nix
deleted file mode 100644
index 0835ffdd365a..000000000000
--- a/pkgs/by-name/co/codex/fetchers.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-# not a stable interface, do not reference outside the codex package but make a copy if you need
-{
-  lib,
-  stdenv,
-  fetchurl,
-}:
-
-{
-  fetchLibrustyV8 =
-    args:
-    fetchurl {
-      name = "librusty_v8-${args.version}";
-      url = "https://github.com/denoland/rusty_v8/releases/download/v${args.version}/librusty_v8_release_${stdenv.hostPlatform.rust.rustcTarget}.a.gz";
-      sha256 = args.shas.${stdenv.hostPlatform.system};
-      meta = {
-        inherit (args) version;
-        sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-      };
-    };
-}
diff --git a/pkgs/by-name/co/codex/librusty_v8.nix b/pkgs/by-name/co/codex/librusty_v8.nix
deleted file mode 100644
index 213a3174cee3..000000000000
--- a/pkgs/by-name/co/codex/librusty_v8.nix
+++ /dev/null
@@ -1,12 +0,0 @@
-# auto-generated file -- DO NOT EDIT!
-{ fetchLibrustyV8 }:
-
-fetchLibrustyV8 {
-  version = "146.4.0";
-  shas = {
-    x86_64-linux = "sha256-5ktNmeSuKTouhGJEqJuAF4uhA4LBP7WRwfppaPUpEVM=";
-    aarch64-linux = "sha256-2/FlsHyBvbBUvARrQ9I+afz3vMGkwbW0d2mDpxBi7Ng=";
-    x86_64-darwin = "sha256-YwzSQPG77NsHFBfcGDh6uBz2fFScHFFaC0/Pnrpke7c=";
-    aarch64-darwin = "sha256-v+LJvjKlbChUbw+WWCXuaPv2BkBfMQzE4XtEilaM+Yo=";
-  };
-}
diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
index 13a1a98bf7a9..88d0c47427c1 100644
--- a/pkgs/by-name/co/codex/package.nix
+++ b/pkgs/by-name/co/codex/package.nix
@@ -1,9 +1,8 @@
 {
   lib,
   stdenv,
-  callPackage,
-  rustPlatform,
   fetchFromGitHub,
+  rustPlatform,
   installShellFiles,
   bubblewrap,
   clang,
@@ -11,9 +10,7 @@
   gitMinimal,
   libcap,
   libclang,
-  librusty_v8 ? callPackage ./librusty_v8.nix {
-    inherit (callPackage ./fetchers.nix { }) fetchLibrustyV8;
-  },
+  buildRustyV8,
   livekit-libwebrtc,
   lld,
   makeBinaryWrapper,
@@ -24,6 +21,19 @@
   versionCheckHook,
   installShellCompletions ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
 }:
+let
+  librusty_v8 = buildRustyV8 rec {
+    version = "146.4.0";
+    src = fetchFromGitHub {
+      owner = "denoland";
+      repo = "rusty_v8";
+      tag = "v${version}";
+      fetchSubmodules = true;
+      hash = "sha256-ABlfRtfkxyOCs8dpsSBx3UMYYRz9rUAb7N6CpQgZdMU=";
+    };
+    cargoHash = "sha256-R629/gy46x5pXR9Ig0XCcv42nGHhq0e+n/QaNDCAvXs=";
+  };
+in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "codex";
   version = "0.139.0";
@@ -135,6 +145,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         "^rust-v(\\d+\\.\\d+\\.\\d+)$"
       ];
     };
+    inherit librusty_v8;
   };
 
   meta = {
diff --git a/pkgs/by-name/co/codex/update.sh b/pkgs/by-name/co/codex/update.sh
new file mode 100755
index 000000000000..74c479fc7199
--- /dev/null
+++ b/pkgs/by-name/co/codex/update.sh
@@ -0,0 +1,26 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nix-update curl yq
+
+set -euo pipefail
+
+# Update codex
+old_version="$(nix-instantiate --raw --eval -A codex.version)"
+nix-update codex
+new_version="$(nix-instantiate --raw --eval -A codex.version)"
+
+if [ "$old_version" = "$new_version" ]; then
+  echo "No codex update, nothing to do"
+  exit 0
+fi
+
+# Extract v8 version from codex's Cargo.lock
+# codex uses rust-v prefix for tags
+new_v8_version="$(curl -sL "https://raw.githubusercontent.com/openai/codex/refs/tags/rust-v$new_version/Cargo.lock" | \
+  tomlq -r '.package[] | select(.name == "v8") | .version')"
+
+echo "Updating librusty_v8 to $new_v8_version"
+
+# Update librusty_v8 via nix-update on the passthru
+nix-update codex.librusty_v8 "--version=$new_v8_version" --override-filename pkgs/by-name/co/codex/package.nix
+
+echo "Updated codex to $new_version with rusty-v8 $new_v8_version"
diff --git a/pkgs/by-name/go/goose-cli/fetchers.nix b/pkgs/by-name/go/goose-cli/fetchers.nix
deleted file mode 100644
index 5fa6745ed073..000000000000
--- a/pkgs/by-name/go/goose-cli/fetchers.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-# not a stable interface, do not reference outside the goose-cli package but make a
-# copy if you need
-{
-  lib,
-  stdenv,
-  fetchurl,
-}:
-
-{
-  fetchLibrustyV8 =
-    args:
-    fetchurl {
-      name = "librusty_v8-${args.version}";
-      url = "https://github.com/denoland/rusty_v8/releases/download/v${args.version}/librusty_v8_release_${stdenv.hostPlatform.rust.rustcTarget}.a.gz";
-      sha256 = args.shas.${stdenv.hostPlatform.system};
-      meta = {
-        inherit (args) version;
-        sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-      };
-    };
-}
diff --git a/pkgs/by-name/go/goose-cli/librusty_v8.nix b/pkgs/by-name/go/goose-cli/librusty_v8.nix
deleted file mode 100644
index 3ace8f706ca8..000000000000
--- a/pkgs/by-name/go/goose-cli/librusty_v8.nix
+++ /dev/null
@@ -1,12 +0,0 @@
-# auto-generated file -- DO NOT EDIT!
-{ fetchLibrustyV8 }:
-
-fetchLibrustyV8 {
-  version = "145.0.0"; # From source's Cargo.lock
-  shas = {
-    x86_64-linux = "sha256-chV1PAx40UH3Ute5k3lLrgfhih39Rm3KqE+mTna6ysE=";
-    aarch64-linux = "sha256-4IivYskhUSsMLZY97+g23UtUYh4p5jk7CzhMbMyqXyY=";
-    x86_64-darwin = "sha256-1jUuC+z7saQfPYILNyRJanD4+zOOhXU2ac/LFoytwho=";
-    aarch64-darwin = "sha256-yHa1eydVCrfYGgrZANbzgmmf25p7ui1VMas2A7BhG6k=";
-  };
-}
diff --git a/pkgs/by-name/go/goose-cli/package.nix b/pkgs/by-name/go/goose-cli/package.nix
index d0ca81708564..50c925a367ff 100644
--- a/pkgs/by-name/go/goose-cli/package.nix
+++ b/pkgs/by-name/go/goose-cli/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  callPackage,
   fetchFromGitHub,
   fetchurl,
   rustPlatform,
@@ -14,12 +13,9 @@
   cacert,
   writableTmpDirAsHomeHook,
   versionCheckHook,
-  nix-update-script,
   llvmPackages,
   makeWrapper,
-  librusty_v8 ? callPackage ./librusty_v8.nix {
-    inherit (callPackage ./fetchers.nix { }) fetchLibrustyV8;
-  },
+  buildRustyV8,
 
   # Extension(s) Dependencies
   python3,
@@ -35,6 +31,17 @@
 }:
 
 let
+  librusty_v8 = buildRustyV8 rec {
+    version = "145.0.0";
+    src = fetchFromGitHub {
+      owner = "denoland";
+      repo = "rusty_v8";
+      tag = "v${version}";
+      fetchSubmodules = true;
+      hash = "sha256-uFB5Ao92c4tTTpEli5se8I9fvBrNHrDV3sbxJDokp/M=";
+    };
+    cargoHash = "sha256-YlEn1fUmIELz+80EMM4fc2BWG0y/700SIiNs8GIOtoY=";
+  };
   gpt-4o-tokenizer = fetchurl {
     url = "https://huggingface.co/Xenova/gpt-4o/resolve/31376962e96831b948abe05d420160d0793a65a4/tokenizer.json";
     hash = "sha256-Q6OtRhimqTj4wmFBVOoQwxrVOmLVaDrgsOYTNXXO8H4=";
@@ -177,7 +184,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   versionCheckProgramArg = "--version";
   doInstallCheck = true;
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = ./update.sh;
+    inherit librusty_v8;
+  };
 
   meta = {
     description = "Open-source, extensible AI agent that goes beyond code suggestions - install, execute, edit, and test with any LLM";
diff --git a/pkgs/by-name/go/goose-cli/update.sh b/pkgs/by-name/go/goose-cli/update.sh
new file mode 100755
index 000000000000..58e27f4550e5
--- /dev/null
+++ b/pkgs/by-name/go/goose-cli/update.sh
@@ -0,0 +1,25 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nix-update curl yq
+
+set -euo pipefail
+
+# Update goose-cli
+old_version="$(nix-instantiate --raw --eval -A goose-cli.version)"
+nix-update goose-cli
+new_version="$(nix-instantiate --raw --eval -A goose-cli.version)"
+
+if [ "$old_version" = "$new_version" ]; then
+  echo "No goose-cli update, nothing to do"
+  exit 0
+fi
+
+# Extract v8 version from goose's Cargo.lock
+new_v8_version="$(curl -sL "https://raw.githubusercontent.com/block/goose/refs/tags/v$new_version/Cargo.lock" | \
+  tomlq -r '.package[] | select(.name == "v8") | .version')"
+
+echo "Updating librusty_v8 to $new_v8_version"
+
+# Update librusty_v8 via nix-update on the passthru
+nix-update goose-cli.librusty_v8 "--version=$new_v8_version" --override-filename pkgs/by-name/go/goose-cli/package.nix
+
+echo "Updated goose-cli to $new_version with rusty-v8 $new_v8_version"
diff --git a/pkgs/by-name/sp/spacetimedb/fetchers.nix b/pkgs/by-name/sp/spacetimedb/fetchers.nix
deleted file mode 100644
index b98b4aa6fa12..000000000000
--- a/pkgs/by-name/sp/spacetimedb/fetchers.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-# not a stable interface, do not reference outside the deno package but make a
-# copy if you need
-{
-  lib,
-  stdenv,
-  fetchurl,
-}:
-
-{
-  fetchLibrustyV8 =
-    args:
-    fetchurl {
-      name = "librusty_v8-${args.version}";
-      url = "https://github.com/denoland/rusty_v8/releases/download/v${args.version}/librusty_v8_release_${stdenv.hostPlatform.rust.rustcTarget}.a.gz";
-      sha256 = args.shas.${stdenv.hostPlatform.system};
-      meta = {
-        inherit (args) version;
-        sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-      };
-    };
-}
diff --git a/pkgs/by-name/sp/spacetimedb/librusty_v8.nix b/pkgs/by-name/sp/spacetimedb/librusty_v8.nix
deleted file mode 100644
index c990394b5441..000000000000
--- a/pkgs/by-name/sp/spacetimedb/librusty_v8.nix
+++ /dev/null
@@ -1,12 +0,0 @@
-# auto-generated file -- DO NOT EDIT!
-{ fetchLibrustyV8 }:
-
-fetchLibrustyV8 {
-  version = "145.0.0";
-  shas = {
-    x86_64-linux = "sha256-chV1PAx40UH3Ute5k3lLrgfhih39Rm3KqE+mTna6ysE=";
-    aarch64-linux = "sha256-4IivYskhUSsMLZY97+g23UtUYh4p5jk7CzhMbMyqXyY=";
-    x86_64-darwin = "sha256-1jUuC+z7saQfPYILNyRJanD4+zOOhXU2ac/LFoytwho=";
-    aarch64-darwin = "sha256-yHa1eydVCrfYGgrZANbzgmmf25p7ui1VMas2A7BhG6k=";
-  };
-}
diff --git a/pkgs/by-name/sp/spacetimedb/package.nix b/pkgs/by-name/sp/spacetimedb/package.nix
index 5657989c8681..3596ac600be4 100644
--- a/pkgs/by-name/sp/spacetimedb/package.nix
+++ b/pkgs/by-name/sp/spacetimedb/package.nix
@@ -1,18 +1,27 @@
 {
   lib,
   stdenv,
-  callPackage,
   fetchFromGitHub,
   rustPlatform,
   pkg-config,
   perl,
   openssl,
   versionCheckHook,
-  librusty_v8 ? callPackage ./librusty_v8.nix {
-    inherit (callPackage ./fetchers.nix { }) fetchLibrustyV8;
-  },
-  nix-update-script,
+  buildRustyV8,
 }:
+let
+  librusty_v8 = buildRustyV8 rec {
+    version = "145.0.0";
+    src = fetchFromGitHub {
+      owner = "denoland";
+      repo = "rusty_v8";
+      tag = "v${version}";
+      fetchSubmodules = true;
+      hash = "sha256-uFB5Ao92c4tTTpEli5se8I9fvBrNHrDV3sbxJDokp/M=";
+    };
+    cargoHash = "sha256-YlEn1fUmIELz+80EMM4fc2BWG0y/700SIiNs8GIOtoY=";
+  };
+in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "spacetimedb";
   version = "2.5.0-hotfix1";
@@ -83,7 +92,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mv $out/bin/spacetimedb-cli $out/bin/spacetime
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = ./update.sh;
+    inherit librusty_v8;
+  };
 
   meta = {
     description = "Full-featured relational database system that lets you run your application logic inside the database";
diff --git a/pkgs/by-name/sp/spacetimedb/update.sh b/pkgs/by-name/sp/spacetimedb/update.sh
new file mode 100755
index 000000000000..62247efd654c
--- /dev/null
+++ b/pkgs/by-name/sp/spacetimedb/update.sh
@@ -0,0 +1,25 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nix-update curl yq
+
+set -euo pipefail
+
+# Update spacetimedb
+old_version="$(nix-instantiate --raw --eval -A spacetimedb.version)"
+nix-update spacetimedb
+new_version="$(nix-instantiate --raw --eval -A spacetimedb.version)"
+
+if [ "$old_version" = "$new_version" ]; then
+  echo "No spacetimedb update, nothing to do"
+  exit 0
+fi
+
+# Extract v8 version from spacetimedb's Cargo.lock
+new_v8_version="$(curl -sL "https://raw.githubusercontent.com/clockworklabs/SpacetimeDB/refs/tags/v$new_version/Cargo.lock" | \
+  tomlq -r '.package[] | select(.name == "v8") | .version')"
+
+echo "Updating librusty_v8 to $new_v8_version"
+
+# Update librusty_v8 via nix-update on the passthru
+nix-update spacetimedb.librusty_v8 "--version=$new_v8_version" --override-filename pkgs/by-name/sp/spacetimedb/package.nix
+
+echo "Updated spacetimedb to $new_version with rusty-v8 $new_v8_version"
