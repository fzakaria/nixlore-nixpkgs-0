From: "Thorsten Weber" <cpt.chaos83@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cypress: make updateScript update all sources
Date: Mon, 23 Feb 2026 15:49:22 +0000
Message-ID: <493374.patch.39d9140c0f3a@nixpkgs.nixlore.dev>
In-Reply-To: <493374@nixpkgs.nixlore.dev>
References: <493374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493374/commits/39d9140c0f3a48ef9217edc192d85d52a3967588
X-GitHub-Login: thorstenweber83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not just x86_64-linux
---
 pkgs/by-name/cy/cypress/update.sh | 41 ++++++++++++++++++++++++++++---
 1 file changed, 38 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cy/cypress/update.sh b/pkgs/by-name/cy/cypress/update.sh
index f8389b517c32..27a708e85078 100755
--- a/pkgs/by-name/cy/cypress/update.sh
+++ b/pkgs/by-name/cy/cypress/update.sh
@@ -1,10 +1,45 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p common-updater-scripts curl jq
+#!nix-shell -i bash -p curl jq
 
 set -euo pipefail
 
 basedir="$(git rev-parse --show-toplevel)"
+package_nix="$basedir/pkgs/by-name/cy/cypress/package.nix"
+
 version="$(curl -sL https://cdn.cypress.io/desktop/ | jq '.version' --raw-output)"
+old_version=$(sed -nE 's/^  version = "(.*)";$/\1/p' "$package_nix")
+
+if [[ "$version" == "$old_version" ]]; then
+  echo "cypress is already up to date at version $version"
+  exit 0
+fi
+
+echo "Updating cypress from $old_version to $version"
+sed -i "s/version = \"$old_version\"/version = \"$version\"/" "$package_nix"
+
+update_hash() {
+  local nix_system="$1"
+  local platform="$2"
+  local url="https://cdn.cypress.io/desktop/${version}/${platform}/cypress.zip"
+
+  echo "Fetching hash for $nix_system ($platform)..."
+  local hash sri_hash old_hash
+  hash=$(nix-prefetch-url --unpack --type sha256 "$url" 2>/dev/null)
+  sri_hash=$(nix hash convert --hash-algo sha256 --to sri "$hash")
+
+  old_hash=$(sed -n "/${nix_system}/,/hash/s/.*hash = \"\(.*\)\";/\1/p" "$package_nix")
+
+  if [[ -n "$old_hash" ]]; then
+    sed -i "s|${old_hash}|${sri_hash}|" "$package_nix"
+    echo "  $nix_system: $sri_hash"
+  else
+    echo "  ERROR: Could not find hash for $nix_system" >&2
+    exit 1
+  fi
+}
+
+update_hash "x86_64-linux" "linux-x64"
+update_hash "aarch64-linux" "linux-arm64"
+update_hash "aarch64-darwin" "darwin-arm64"
 
-cd "$basedir"
-update-source-version cypress "$version"
+echo "Done updating cypress to $version"
