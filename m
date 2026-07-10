From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] helix: accomodate update script for Steelix
Date: Fri, 10 Jul 2026 08:49:31 +0000
Message-ID: <540253.patch.c2828c66d3d1@nixpkgs.nixlore.dev>
In-Reply-To: <540253@nixpkgs.nixlore.dev>
References: <540253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540253/commits/c2828c66d3d19cc4ab996e36e3393c7a11ce2965
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/helix/package.nix |  6 +++++-
 pkgs/by-name/he/helix/update.sh   | 26 ++++++++++++++++++++------
 2 files changed, 25 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/he/helix/package.nix b/pkgs/by-name/he/helix/package.nix
index e301693489f6..3dee4ad41745 100644
--- a/pkgs/by-name/he/helix/package.nix
+++ b/pkgs/by-name/he/helix/package.nix
@@ -107,7 +107,11 @@ symlinkJoin {
   '';
 
   passthru = {
-    updateScript = ./update.sh;
+    updateSh = ./update.sh;
+    updateScript = [
+      ./update.sh
+      "helix"
+    ];
     runtime = runtimeDir;
     tree-sitter-grammars = helixTreeSitterGrammars;
   };
diff --git a/pkgs/by-name/he/helix/update.sh b/pkgs/by-name/he/helix/update.sh
index c143f5d1fde5..e1b67381d08f 100755
--- a/pkgs/by-name/he/helix/update.sh
+++ b/pkgs/by-name/he/helix/update.sh
@@ -4,21 +4,35 @@
 set -euo pipefail
 
 SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
+PACKAGE="${1:-helix}"
 
-echo "Updating helix source to the latest stable..."
-nix-update helix-unwrapped
+case "$PACKAGE" in
+  helix)
+    nix-update helix-unwrapped
+    SOURCE_ATTR="helix-unwrapped.src.outPath"
+    GRAMMARS_JSON="pkgs/by-name/he/helix/grammars.json"
+    ;;
+  steelix)
+    nix-update steelix.unwrapped --version=branch=steel-event-system
+    SOURCE_ATTR="steelix.unwrapped.src.outPath"
+    GRAMMARS_JSON="pkgs/by-name/st/steelix/grammars.json"
+    ;;
+  *)
+    exit 1
+    ;;
+esac
 
-echo "Fetching updated helixSource..."
-HELIX_SRC=$(nix-instantiate --eval -A "helix-unwrapped.src.outPath" --raw)
+echo "Fetching updated $PACKAGE source..."
+HELIX_SRC=$(nix-instantiate --eval -A "$SOURCE_ATTR" --raw)
 
 echo "Generating grammars.json..."
 "$SCRIPT_DIR/generate_grammars.py" \
   "$HELIX_SRC/languages.toml" \
-  -o "$SCRIPT_DIR/grammars.json"
+  -o "$GRAMMARS_JSON"
 
 if [ $? -ne 0 ]; then
   echo "Error: Failed to generate grammars.json" >&2
   exit 1
 fi
 
-echo "Done! Updated grammars.json"
+echo "Done! Updated $GRAMMARS_JSON"
