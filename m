From: "offset---cyan" <offsetcyan@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] erlang-language-platform: fix update script
Date: Wed, 30 Sep 2026 20:56:11 +0000
Message-ID: <568779.patch.07a13ab78ec1@nixpkgs.nixlore.dev>
In-Reply-To: <568779@nixpkgs.nixlore.dev>
References: <568779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568779/commits/07a13ab78ec19629407330657b4bf14e28161472
X-GitHub-Login: offsetcyan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/er/erlang-language-platform/update.sh | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/er/erlang-language-platform/update.sh b/pkgs/by-name/er/erlang-language-platform/update.sh
index a7fbc9cb7a1d..15176933476e 100755
--- a/pkgs/by-name/er/erlang-language-platform/update.sh
+++ b/pkgs/by-name/er/erlang-language-platform/update.sh
@@ -4,6 +4,10 @@
 
 set -euo pipefail
 
+SCRIPT_DIR="$(readlink -f "$(dirname "$0")")"
+PACKAGE_FILE="$SCRIPT_DIR/package.nix"
+HASHES_FILE="$SCRIPT_DIR/hashes.json"
+
 curl_github() {
     curl -L ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} "$@"
 }
@@ -12,7 +16,8 @@ release_json=$(curl_github https://api.github.com/repos/WhatsApp/erlang-language
 version=$(echo "$release_json" | jq -r '.tag_name')
 releases=$(echo "$release_json" | jq -r '.assets[] | select(.browser_download_url | test(".tar.gz$")) | .name + ":" + .browser_download_url')
 
-update-source-version erlang-language-platform "$version" --file=./pkgs/by-name/er/erlang-language-platform/package.nix
+# update version to latest
+sed -i -E "s/^(.*)\bversion = \".*\"/\1version = \"$version\"/" "$PACKAGE_FILE"
 
 for release in $releases; do
   IFS=: read -r name url <<< "$release"
@@ -21,4 +26,4 @@ for release in $releases; do
   hash_sri=$(nix hash to-sri --type sha256 "$hash_prefetched")
   echo "$hash_name" "$hash_sri"
 done |
-  jq -sR 'rtrimstr("\n") | split("\n") | map(split(" ") | {(.[0]): .[1]}) | add' > hashes.json
+  jq -sR 'rtrimstr("\n") | split("\n") | map(split(" ") | {(.[0]): .[1]}) | add' > "$HASHES_FILE"
