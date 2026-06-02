From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] antigravity-cli: clean up updateScript
Date: Tue, 02 Jun 2026 08:46:42 +0000
Message-ID: <527053.patch.c8f28011f474@nixpkgs.nixlore.dev>
In-Reply-To: <527053@nixpkgs.nixlore.dev>
References: <527053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527053/commits/c8f28011f474bcbe88c5a292c73d1734fff406e4
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Original looks like AI slop.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/an/antigravity-cli/update.sh | 69 +++++++----------------
 1 file changed, 19 insertions(+), 50 deletions(-)

diff --git a/pkgs/by-name/an/antigravity-cli/update.sh b/pkgs/by-name/an/antigravity-cli/update.sh
index 3b1801dfd22f..746a57dd87e7 100755
--- a/pkgs/by-name/an/antigravity-cli/update.sh
+++ b/pkgs/by-name/an/antigravity-cli/update.sh
@@ -1,60 +1,29 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p bash common-updater-scripts coreutils curl gnutar nix
-# shellcheck shell=bash
+#!nix-shell -i bash -p bash nix-update common-updater-scripts nix jq
+
 set -euo pipefail
 
-script_dir="$(cd -- "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
-nixpkgs_root="$(realpath "$script_dir/../../../..")"
-package_file="$script_dir/package.nix"
-tmpdir="$(mktemp -d)"
-trap 'rm -rf "$tmpdir"' EXIT
+baseUrl=https://storage.googleapis.com/antigravity-public/antigravity-cli
 
-cd -- "$nixpkgs_root"
+currentVersion=$(nix-instantiate --eval --raw -E "with import ./. {}; antigravity-cli.version or (lib.getVersion antigravity-cli)")
+latestVersion=$(curl $baseUrl/latest)
 
-if (( $# < 3 || ($# - 1) % 2 != 0 )); then
-  echo "Usage: $0 <version> [<system> <url>]..." >&2
-  exit 1
+if [[ "$currentVersion" == "$latestVersion" ]]; then
+    echo "package is up-to-date: $currentVersion"
+    exit 0
 fi
 
-version="$1"
-shift
-
-export NIXPKGS_ALLOW_UNFREE=1
-
-hash_url() {
-  local system="$1"
-  local url="$2"
-  local archive="$tmpdir/$system.tar.gz"
-  local unpack_dir="$tmpdir/$system-unpack"
-
-  mkdir -p "$unpack_dir"
-  curl -fsSL "$url" -o "$archive" || return
-  tar -xzf "$archive" -C "$unpack_dir" || return
-
-  if [[ ! -x "$unpack_dir/antigravity" ]]; then
-    echo "Expected executable 'antigravity' in $url" >&2
-    exit 1
-  fi
-
-  nix hash path --type sha256 "$unpack_dir"
-}
-
-while (( $# > 0 )); do
-  system="$1"
-  url="$2"
-  shift 2
+# urls unfortunately include a weird buildid that make it hard to get
+latestWholeVersion=$(curl $baseUrl/$latestVersion/manifest.json | jq -r '.platforms."linux-x64".url' | cut -d/ -f6)
 
-  if [[ "$url" != *"/antigravity-cli/$version-"* ]]; then
-    echo "URL for $system does not match package version $version: $url" >&2
-    exit 1
-  fi
+update-source-version --version-key=wholeVersion antigravity-cli $latestWholeVersion || true
 
-  echo "Hashing $system from $url"
-  hash="$(hash_url "$system" "$url")"
-  update-source-version antigravity-cli "$version" "$hash" \
-    --file="$package_file" \
-    --ignore-same-hash \
-    --ignore-same-version \
-    --source-key="sources.$system" \
-    --system="$system"
+for system in \
+    x86_64-linux \
+    aarch64-linux \
+    x86_64-darwin \
+    aarch64-darwin; do
+    hash=$(nix store prefetch-file --json --hash-type sha256 \
+      $(nix-instantiate --eval --raw -E "with import ./. {}; antigravity-cli.src.url" --system "$system") | jq -r '.hash')
+    update-source-version --version-key=wholeVersion antigravity-cli $latestWholeVersion $hash --system=$system --ignore-same-version
 done
