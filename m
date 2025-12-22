From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nexusmods-app.updateScript: check if package was updated
Date: Mon, 22 Dec 2025 14:38:32 +0000
Message-ID: <473302.patch.2ffe44cf72a1@nixpkgs.nixlore.dev>
In-Reply-To: <473302@nixpkgs.nixlore.dev>
References: <473302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473302/commits/2ffe44cf72a12d72778bb5e1c03ca443587550b4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before updating `games.json` and the game hashes DB, check if the main
package version was actually changed.

(cherry picked from commit 6feb386f201bf5a093c24a2d1bc8ac8cefbee8cc)
---
 pkgs/by-name/ne/nexusmods-app/update.sh | 25 +++++++++++++++++++------
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ne/nexusmods-app/update.sh b/pkgs/by-name/ne/nexusmods-app/update.sh
index 8f9e74304345..6606411cf739 100755
--- a/pkgs/by-name/ne/nexusmods-app/update.sh
+++ b/pkgs/by-name/ne/nexusmods-app/update.sh
@@ -10,15 +10,28 @@ self=$(realpath "$0")
 dir=$(dirname "$self")
 cd "$dir"/../../../../
 
-# Update vendored files
-"$dir"/vendored/update.sh
-
-# Update game_hashes_db
-UPDATE_NIX_ATTR_PATH="$UPDATE_NIX_ATTR_PATH.gameHashes" \
-  "$dir"/game-hashes/update.sh
+current_version=$(
+  nix-instantiate --eval --raw \
+    --attr "$UPDATE_NIX_ATTR_PATH.version"
+)
 
 url=$(
   nix-instantiate --eval --raw \
     --attr "$UPDATE_NIX_ATTR_PATH.meta.homepage"
 )
+
 nix-update --url "$url"
+
+new_version=$(
+  nix-instantiate --eval --raw \
+    --attr "$UPDATE_NIX_ATTR_PATH.version"
+)
+
+if [ "$current_version" != "$new_version" ]; then
+  # Update vendored files
+  "$dir"/vendored/update.sh
+
+  # Update game_hashes_db
+  UPDATE_NIX_ATTR_PATH="$UPDATE_NIX_ATTR_PATH.gameHashes" \
+    "$dir"/game-hashes/update.sh
+fi
