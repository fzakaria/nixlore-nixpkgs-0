From: "ljxfstorm" <ljxf.storm@live.cn>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gemini-cli-bin: ignore preview and nightly releases in update script
Date: Thu, 18 Sep 2025 00:36:43 +0000
Message-ID: <443914.patch.890e7392b017@nixpkgs.nixlore.dev>
In-Reply-To: <443914@nixpkgs.nixlore.dev>
References: <443914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443914/commits/890e7392b0172d9814a4bade4513d46b78f9e81f
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gemini-cli-bin/update-asset.sh | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gemini-cli-bin/update-asset.sh b/pkgs/by-name/ge/gemini-cli-bin/update-asset.sh
index 5ab5814ba951..1fce69948530 100755
--- a/pkgs/by-name/ge/gemini-cli-bin/update-asset.sh
+++ b/pkgs/by-name/ge/gemini-cli-bin/update-asset.sh
@@ -6,7 +6,6 @@ set -euo pipefail
 cd "$(dirname "${BASH_SOURCE[0]}")"
 
 NIX_FILE="package.nix"
-RELEASE_ID="latest"
 
 GITHUB_REPO="$1"
 ASSET_NAME="$2"
@@ -14,10 +13,18 @@ REV_PREFIX="${3:-v}"
 
 CURRENT_VER="$(grep -oP 'version = "\K[^"]+' "${NIX_FILE}")"
 CURRENT_HASH="$(grep -oP 'hash = "\K[^"]+' "${NIX_FILE}")"
+
+JQ_FILTER='[.[] | select((.tag_name | test("preview|nightly")) | not)] |
+    first | .tag_name, (.assets[] | select(.name == $asset_name) | .digest)'
+
 {
     read -r LATEST_VER
     read -r ASSET_DIGEST
-} < <(curl --fail -s ${GITHUB_TOKEN:+-u ":${GITHUB_TOKEN}"} "https://api.github.com/repos/${GITHUB_REPO}/releases/${RELEASE_ID}" | jq -r ".tag_name, (.assets[] | select(.name == \"${ASSET_NAME}\") | .digest)")
+} < <(
+    curl --fail -s ${GITHUB_TOKEN:+-u ":${GITHUB_TOKEN}"} \
+        "https://api.github.com/repos/${GITHUB_REPO}/releases" |
+        jq -r --arg asset_name "${ASSET_NAME}" "${JQ_FILTER}"
+)
 
 LATEST_VER="${LATEST_VER#"${REV_PREFIX}"}"
 
