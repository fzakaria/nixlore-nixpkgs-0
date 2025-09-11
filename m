From: "Bert Proesmans" <bert.proesmans@e-powerinternational.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Update update-librusty script to fetch Cargo.lock from repository
Date: Thu, 11 Sep 2025 16:34:54 +0000
Message-ID: <442084.patch.e1e6def4f95c@nixpkgs.nixlore.dev>
In-Reply-To: <442084@nixpkgs.nixlore.dev>
References: <442084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442084/commits/e1e6def4f95cc93c3c5cb04638e427d8877a2a29
X-GitHub-Login: Bert-Proesmans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/windmill/update-librusty.sh | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wi/windmill/update-librusty.sh b/pkgs/by-name/wi/windmill/update-librusty.sh
index 7ee601b4c573..0470804bccbf 100755
--- a/pkgs/by-name/wi/windmill/update-librusty.sh
+++ b/pkgs/by-name/wi/windmill/update-librusty.sh
@@ -1,14 +1,19 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p gnugrep gnused nix
+#!nix-shell -i bash -p gnugrep gnused nix jq
 # shellcheck shell=bash
 
 set -eu -o pipefail
 
-# ASSUMES; The Cargo.lock file inside this directory holds the correct librusty version
+echo "librusty_v8: UPDATING"
+
+# ASSUMES; The Cargo.lock file is located at <REPO>/backend/Cargo.toml
+
+WINDMILL_LATEST_VERSION=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} --silent --fail --location "https://api.github.com/repos/windmill-labs/windmill/releases/latest" | jq --raw-output .tag_name)
+CARGO_LOCK=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} --silent --fail --location "https://github.com/windmill-labs/windmill/raw/$WINDMILL_LATEST_VERSION/backend/Cargo.lock")
 
 PACKAGE_DIR=$(dirname "$(readlink --canonicalize-existing "${BASH_SOURCE[0]}")")
 OUTPUT_FILE="$PACKAGE_DIR/librusty_v8.nix"
-NEW_VERSION="$(grep --after-context 5 'name = "v8"' "$PACKAGE_DIR/Cargo.lock" | grep 'version =' | sed -E 's/version = "//;s/"//')"
+NEW_VERSION=$(echo "$CARGO_LOCK" | grep --after-context 5 'name = "v8"' | grep 'version =' | sed -E 's/version = "//;s/"//')
 
 CURRENT_VERSION=""
 if [ -f "$OUTPUT_FILE" ]; then
@@ -36,3 +41,5 @@ fetchLibrustyV8 {
 EOF
 
 mv "$TEMP_FILE" "$OUTPUT_FILE"
+
+echo "librusty_v8: UPDATE DONE"
