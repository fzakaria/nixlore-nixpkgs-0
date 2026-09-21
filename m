From: "kira" <67888720+koffydrop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] steelix: fix update script, use own lockedGrammars
Date: Mon, 21 Sep 2026 20:51:36 +0000
Message-ID: <565648.patch.90c055002957@nixpkgs.nixlore.dev>
In-Reply-To: <565648@nixpkgs.nixlore.dev>
References: <565648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565648/commits/90c055002957e3cae8793e83b3b24002f9991ab3
X-GitHub-Login: koffydrop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After https://github.com/NixOS/nixpkgs/pull/529840 the update script broke.
Some grammars from the stable version of helix also don't work.

first failing log: https://nixpkgs-update-logs.nix-community.org/steelix/2026-06-17.log
---
 pkgs/by-name/he/helix/package.nix   |  3 +++
 pkgs/by-name/st/steelix/package.nix |  9 +++++++++
 pkgs/by-name/st/steelix/update.sh   | 18 +++++++++++++++++-
 3 files changed, 29 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/helix/package.nix b/pkgs/by-name/he/helix/package.nix
index e301693489f6..446b20bd9fc1 100644
--- a/pkgs/by-name/he/helix/package.nix
+++ b/pkgs/by-name/he/helix/package.nix
@@ -107,7 +107,10 @@ symlinkJoin {
   '';
 
   passthru = {
+    inherit grammarsOverlay;
+    unwrapped = helix-unwrapped;
     updateScript = ./update.sh;
+    generateGrammars = ./generate_grammars.py;
     runtime = runtimeDir;
     tree-sitter-grammars = helixTreeSitterGrammars;
   };
diff --git a/pkgs/by-name/st/steelix/package.nix b/pkgs/by-name/st/steelix/package.nix
index 25dbb27ffcca..f881de812b2b 100644
--- a/pkgs/by-name/st/steelix/package.nix
+++ b/pkgs/by-name/st/steelix/package.nix
@@ -52,6 +52,15 @@ let
 in
 (helix.override {
   helix-unwrapped = steelix-unwrapped;
+  lockedGrammars = lib.importJSON ./grammars.json;
+  grammarsOverlay =
+    final: prev:
+    (helix.passthru.grammarsOverlay final prev)
+    // {
+      tree-sitter-tlaplus = prev.tree-sitter-tlaplus.override {
+        patches = [ ];
+      };
+    };
 }).overrideAttrs
   (
     _: previousAttrs: {
diff --git a/pkgs/by-name/st/steelix/update.sh b/pkgs/by-name/st/steelix/update.sh
index fe5bbef15cd9..ba4dc8a786ab 100755
--- a/pkgs/by-name/st/steelix/update.sh
+++ b/pkgs/by-name/st/steelix/update.sh
@@ -3,7 +3,23 @@
 
 set -euo pipefail
 
+SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
+
 echo "Updating steelix source to the latest commit from steel-event-system branch..."
-nix-update steelix --version=branch=steel-event-system
+nix-update steelix.passthru.unwrapped --version=branch=steel-event-system
+
+echo "Fetching updated steelixSource..."
+STEELIX_SRC="$(nix-instantiate --eval -A "steelix.passthru.unwrapped.src.outPath" --raw)"
+GENERATE_GRAMMARS="$(nix-instantiate --eval -A "steelix.passthru.generateGrammars")"
+
+echo "Generating grammars.json..."
+"$GENERATE_GRAMMARS" \
+  "$STEELIX_SRC/languages.toml" \
+    -o "$SCRIPT_DIR/grammars.json"
+
+if [ $? -ne 0 ]; then
+  echo "Error: Failed to generate grammars.json" >&2
+  exit 1
+fi
 
 echo "Done!"
