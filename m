From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] nexusmods-app: init update script for game_hashes_db
Date: Tue, 30 Sep 2025 15:20:08 +0000
Message-ID: <447498.patch.edc145b0d9c0@nixpkgs.nixlore.dev>
In-Reply-To: <447498@nixpkgs.nixlore.dev>
References: <447498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447498/commits/edc145b0d9c020547425fcbeb1da3fbe08ea6db0
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ee180d457a969287dcc55729833a344b7d014383)
---
 .../ne/nexusmods-app/game-hashes/default.nix  |  2 +
 .../ne/nexusmods-app/game-hashes/update.sh    | 56 +++++++++++++++++++
 2 files changed, 58 insertions(+)
 create mode 100755 pkgs/by-name/ne/nexusmods-app/game-hashes/update.sh

diff --git a/pkgs/by-name/ne/nexusmods-app/game-hashes/default.nix b/pkgs/by-name/ne/nexusmods-app/game-hashes/default.nix
index 66de2411f459..6d1cf342d0c1 100644
--- a/pkgs/by-name/ne/nexusmods-app/game-hashes/default.nix
+++ b/pkgs/by-name/ne/nexusmods-app/game-hashes/default.nix
@@ -5,11 +5,13 @@ let
   repo = "game-hashes";
   repoURL = "https://github.com/${owner}/${repo}";
 
+  # Define a binding so that `update-source-version` can find it
   src = fetchurl {
     url = "${repoURL}/releases/download/${release}/game_hashes_db.zip";
     hash = "sha256-9xJ8yfLRkIV0o++NHK2igd2l83/tsgWc5cuwZO2zseY=";
     passthru = {
       inherit
+        src # Also for `update-source-version` support
         release
         owner
         repo
diff --git a/pkgs/by-name/ne/nexusmods-app/game-hashes/update.sh b/pkgs/by-name/ne/nexusmods-app/game-hashes/update.sh
new file mode 100755
index 000000000000..70b3a8456b35
--- /dev/null
+++ b/pkgs/by-name/ne/nexusmods-app/game-hashes/update.sh
@@ -0,0 +1,56 @@
+#!/usr/bin/env nix-shell
+#! nix-shell -i bash -p bash common-updater-scripts gh
+
+set -eu -o pipefail
+
+# Set a default attrpath to allow running this update script directly
+export UPDATE_NIX_ATTR_PATH="${UPDATE_NIX_ATTR_PATH:-"nexusmods-app.gameHashes"}"
+
+self=$(realpath "$0")
+dir=$(dirname "$self")
+cd "$dir"/../../../../../
+
+old_release=$(
+  nix-instantiate --eval --raw \
+    --attr "$UPDATE_NIX_ATTR_PATH.release"
+)
+
+echo "Looking up latest game_hashes_db" >&2
+new_release=$(
+  gh --repo Nexus-Mods/game-hashes \
+    release list \
+    --limit 1 \
+    --exclude-drafts \
+    --exclude-pre-releases \
+    --json tagName \
+    --jq .[].tagName
+)
+
+echo "Latest release is $new_release" >&2
+
+if [ "$old_release" = "$new_release" ]; then
+  echo "Already up to date"
+  exit
+fi
+
+old_release_escaped=$(echo "$old_release" | sed 's#[$^*\\.[|]#\\&#g')
+new_release_escaped=$(echo "$new_release" | sed 's#[$^*\\.[|]#\\&#g')
+url=$(
+  nix-instantiate --eval --raw --attr "$UPDATE_NIX_ATTR_PATH.url" |
+    sed "s|$old_release_escaped|$new_release_escaped|"
+)
+
+echo "Downloading and hashing game_hashes_db" >&2
+hash=$(
+  nix --extra-experimental-features nix-command \
+    hash convert --hash-algo sha256 --to sri \
+    "$(nix-prefetch-url "$url" --type sha256)"
+)
+
+echo "Updating source" >&2
+update-source-version \
+  "$UPDATE_NIX_ATTR_PATH" \
+  "$new_release" \
+  "$hash" \
+  --version-key=release \
+  --file="$dir"/default.nix
