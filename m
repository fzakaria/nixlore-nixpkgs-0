From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus: use nix-update-script
Date: Fri, 04 Sep 2026 21:14:17 +0000
Message-ID: <560012.patch.bff137ddc7b8@nixpkgs.nixlore.dev>
In-Reply-To: <560012@nixpkgs.nixlore.dev>
References: <560012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560012/commits/bff137ddc7b813c57d1d4cb764aab92aae9d5c00
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus/package.nix | 19 ++++--
 pkgs/by-name/pr/prometheus/source.nix  |  6 --
 pkgs/by-name/pr/prometheus/update.sh   | 88 --------------------------
 3 files changed, 12 insertions(+), 101 deletions(-)
 delete mode 100644 pkgs/by-name/pr/prometheus/source.nix
 delete mode 100755 pkgs/by-name/pr/prometheus/update.sh

diff --git a/pkgs/by-name/pr/prometheus/package.nix b/pkgs/by-name/pr/prometheus/package.nix
index e015a7ba9c2a..0bbebfb81ba6 100644
--- a/pkgs/by-name/pr/prometheus/package.nix
+++ b/pkgs/by-name/pr/prometheus/package.nix
@@ -1,6 +1,7 @@
 {
   stdenv,
   lib,
+  nix-update-script,
   go,
   buildGoModule,
   nodejs,
@@ -37,9 +38,7 @@
 }:
 
 let
-  source = import ./source.nix;
-
-  inherit (source) version vendorHash;
+  version = "3.14.0";
 
   pname = "prometheus";
 
@@ -47,7 +46,7 @@ let
     owner = "prometheus";
     repo = "prometheus";
     tag = "v${version}";
-    hash = source.hash;
+    hash = "sha256-7PSfh+KWUpmL3BZ7INa1DOZ/ysaXXdWG9n/F+H0cGYo=";
   };
 
   assets = stdenv.mkDerivation (finalAssetsAttrs: {
@@ -66,7 +65,7 @@ let
       inherit (finalAssetsAttrs) pname version src;
       pnpm = pnpm_11;
       fetcherVersion = 4;
-      hash = source.pnpmDepsHash;
+      hash = "sha256-lmKUkeDdinb6WlnZSx3FnBlF/ACgUmvSMpYo84tRdCw=";
     };
 
     nativeBuildInputs = [
@@ -111,10 +110,11 @@ buildGoModule (finalAttrs: {
   inherit
     pname
     version
-    vendorHash
     src
     ;
 
+  vendorHash = "sha256-sCgxO2/w3Bi6Ncs/Q+JVZVtQC448FEx3llYxe/UxWEE=";
+
   proxyVendor = true;
 
   outputs = [
@@ -234,7 +234,12 @@ buildGoModule (finalAttrs: {
   passthru = {
     inherit assets;
     tests = { inherit (nixosTests) prometheus; };
-    updateScript = ./update.sh;
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--subpackage"
+        "assets"
+      ];
+    };
   };
 
   meta = {
diff --git a/pkgs/by-name/pr/prometheus/source.nix b/pkgs/by-name/pr/prometheus/source.nix
deleted file mode 100644
index 32703128ddba..000000000000
--- a/pkgs/by-name/pr/prometheus/source.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{
-  version = "3.14.0";
-  hash = "sha256-7PSfh+KWUpmL3BZ7INa1DOZ/ysaXXdWG9n/F+H0cGYo=";
-  pnpmDepsHash = "sha256-lmKUkeDdinb6WlnZSx3FnBlF/ACgUmvSMpYo84tRdCw=";
-  vendorHash = "sha256-sCgxO2/w3Bi6Ncs/Q+JVZVtQC448FEx3llYxe/UxWEE=";
-}
diff --git a/pkgs/by-name/pr/prometheus/update.sh b/pkgs/by-name/pr/prometheus/update.sh
deleted file mode 100755
index 489a092aac61..000000000000
--- a/pkgs/by-name/pr/prometheus/update.sh
+++ /dev/null
@@ -1,88 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p nix coreutils curl jq nix-prefetch-git
-
-set -euo pipefail
-
-OWNER=prometheus
-REPO=prometheus
-
-# Current version.
-LATEST_NIXPKGS_VERSION=$(nix eval --raw .#prometheus.version 2>/dev/null)
-UPDATE_NIX_OLD_VERSION=${UPDATE_NIX_OLD_VERSION:-$LATEST_NIXPKGS_VERSION}
-
-TARGET_TAG="$(curl -L -s ${GITHUB_TOKEN:+-u ":${GITHUB_TOKEN}"} "https://api.github.com/repos/$OWNER/$REPO/releases/latest" | jq -r '.tag_name')"
-TARGET_VERSION="$(echo "$TARGET_TAG" | sed -e 's/^v//')"
-
-if [[ "$UPDATE_NIX_OLD_VERSION" == "$TARGET_VERSION" ]]; then
-    # prometheus is up-to-date
-    if [[ -n "$UPDATE_NIX_ATTR_PATH" ]]; then
-        echo "[{}]";
-    fi
-
-    exit 0
-fi
-
-FAKE_HASH="sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
-
-extractHash() {
-    attr="${1?attr missing}"
-    result="$(nix-build -A "$attr" 2>&1 | tail -n3 | grep 'got:' | cut -d: -f2- | xargs echo || true)"
-    [ -z "$result" ] && { echo "$FAKE_HASH"; } || { echo "$result"; }
-}
-
-TMP=$(mktemp -d)
-trap 'rm -rf "$TMP"' EXIT
-
-NIXPKGS_PROMETHEUS_PATH=$(cd $(dirname ${BASH_SOURCE[0]}); pwd -P)/
-SOURCE_NIX="$NIXPKGS_PROMETHEUS_PATH/source.nix"
-
-PREFETCH_JSON=$TMP/prefetch.json
-nix-prefetch-git --rev "$TARGET_TAG" --url "https://github.com/$OWNER/$REPO" > "$PREFETCH_JSON"
-PREFETCH_HASH="$(jq '.hash' -r < "$PREFETCH_JSON")"
-
-cat > "$SOURCE_NIX" <<-EOF
-{
-  version = "$TARGET_VERSION";
-  hash = "$PREFETCH_HASH";
-  pnpmDepsHash = "$FAKE_HASH";
-  vendorHash = "$FAKE_HASH";
-}
-EOF
-
-# Resolve pnpm hash first: the Go integration pulls in the assets, so a fake
-# pnpmDepsHash makes that stage fail.
-PNPM_DEPS_HASH=$(extractHash prometheus.assets.pnpmDeps)
-
-cat > "$SOURCE_NIX" <<-EOF
-{
-  version = "$TARGET_VERSION";
-  hash = "$PREFETCH_HASH";
-  pnpmDepsHash = "$PNPM_DEPS_HASH";
-  vendorHash = "$FAKE_HASH";
-}
-EOF
-
-# Now do the Go module fetch.
-VENDOR_HASH=$(extractHash prometheus.goModules)
-
-cat > "$SOURCE_NIX" <<-EOF
-{
-  version = "$TARGET_VERSION";
-  hash = "$PREFETCH_HASH";
-  pnpmDepsHash = "$PNPM_DEPS_HASH";
-  vendorHash = "$VENDOR_HASH";
-}
-EOF
-
-if [[ -z "$UPDATE_NIX_ATTR_PATH" ]]; then
-    exit 0
-fi
-
-cat <<-EOF
-[{
-  "attrPath": "$UPDATE_NIX_ATTR_PATH",
-  "oldVersion": "$UPDATE_NIX_OLD_VERSION",
-  "newVersion": "$TARGET_VERSION",
-  "files": ["$SOURCE_NIX"]
-}]
-EOF
