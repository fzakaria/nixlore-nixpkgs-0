From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] nexusmods-app: init update script for vendored files
Date: Tue, 30 Sep 2025 15:20:07 +0000
Message-ID: <447498.patch.52c081e67747@nixpkgs.nixlore.dev>
In-Reply-To: <447498@nixpkgs.nixlore.dev>
References: <447498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447498/commits/52c081e67747e3263af498395462f69b754567e7
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, the only vendored file is games.json

(cherry picked from commit f4ae5d49c7e259e3e75501455884c0d580a567a1)
---
 .../ne/nexusmods-app/vendored/README.md       | 16 ++++++
 .../ne/nexusmods-app/vendored/game-ids.nix    | 11 ++++
 .../ne/nexusmods-app/vendored/update.sh       | 53 +++++++++++++++++++
 3 files changed, 80 insertions(+)
 create mode 100644 pkgs/by-name/ne/nexusmods-app/vendored/game-ids.nix
 create mode 100755 pkgs/by-name/ne/nexusmods-app/vendored/update.sh

diff --git a/pkgs/by-name/ne/nexusmods-app/vendored/README.md b/pkgs/by-name/ne/nexusmods-app/vendored/README.md
index edebba8a0bc0..f92cbf87e634 100644
--- a/pkgs/by-name/ne/nexusmods-app/vendored/README.md
+++ b/pkgs/by-name/ne/nexusmods-app/vendored/README.md
@@ -13,3 +13,19 @@ That way the initial run's cached data is more useful.
 If this file grows too large, because we are including too many games, we can patch the `csproj` build spec so that `games.json` is not used at build time.
 We would also need to patch or disable any tests that rely on it.
 
+## Generating
+
+`games.json` is generated automatically by `update.sh`, using data from [nexusmods' API][url] and the games listed in `game-ids.nix`.
+
+To add a new game to `games.json`:
+- Inspect the [nexusmods endpoint][url] to find the game's name and ID
+- Add the name and ID to `game-ids.nix`
+- Run `update.sh`
+- Commit the result
+
+> [!Note]
+> Running `update.sh` may also update the existing games, so you may wish to create two separate commits using `git add --patch`.
+> One for updating the existing data and another for adding the new game.
+
+[url]: https://data.nexusmods.com/file/nexus-data/games.json
+
diff --git a/pkgs/by-name/ne/nexusmods-app/vendored/game-ids.nix b/pkgs/by-name/ne/nexusmods-app/vendored/game-ids.nix
new file mode 100644
index 000000000000..5a1488b96047
--- /dev/null
+++ b/pkgs/by-name/ne/nexusmods-app/vendored/game-ids.nix
@@ -0,0 +1,11 @@
+# This file lists games to be included in the vendored games.json file.
+# It is not critical to include all games, other than those referenced by the test suite.
+# Ideally, all games supported by the app will be included, as this can improve first-run performance.
+{
+  # keep-sorted start case=no numeric=yes
+  "Baldur's Gate 3" = 3474;
+  "Cyberpunk 2077" = 3333;
+  "Mount & Blade II: Bannerlord" = 3174;
+  "Stardew Valley" = 1303;
+  # keep-sorted end
+}
diff --git a/pkgs/by-name/ne/nexusmods-app/vendored/update.sh b/pkgs/by-name/ne/nexusmods-app/vendored/update.sh
new file mode 100755
index 000000000000..ac44e25fae48
--- /dev/null
+++ b/pkgs/by-name/ne/nexusmods-app/vendored/update.sh
@@ -0,0 +1,53 @@
+#!/usr/bin/env nix-shell
+#! nix-shell -i bash -p bash curl jq
+
+set -eu -o pipefail
+
+url='https://data.nexusmods.com/file/nexus-data/games.json'
+self=$(realpath "$0")
+dir=$(dirname "$self")
+tmp=$(mktemp)
+
+cd "$dir"/../../../../../
+
+ids=$(
+  nix-instantiate --eval --json \
+    --argstr file "$dir"/game-ids.nix \
+    --expr '{file}: builtins.attrValues (import file)'
+)
+
+echo "Fetching games data" >&2
+curl "$url" \
+  --silent \
+  --show-error \
+  --location |
+  jq --argjson ids "$ids" \
+    'map(select( .id | IN($ids[]) )) | sort_by(.id)' \
+    >"$tmp"
+
+echo "Validating result" >&2
+nix-instantiate --eval --strict \
+  --argstr idsNix "$dir"/game-ids.nix \
+  --argstr gamesJson "$tmp" \
+  --expr '
+    {
+      idsNix,
+      gamesJson,
+      lib ? import <nixpkgs/lib>,
+    }:
+    let
+      ids = import idsNix;
+      games = lib.importJSON gamesJson;
+    in
+    lib.forEach games (
+      { id, name, ... }:
+      lib.throwIfNot
+        (id == ids.${name})
+        "${name}: id ${toString id} does not match ${toString ids.${name}}"
+        null
+    )
+  ' \
+  >/dev/null
+
+echo "Installing games.json to $dir" >&2
+mv --force "$tmp" "$dir"/games.json
