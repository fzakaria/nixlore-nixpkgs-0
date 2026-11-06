From: "Adam Thompson-Sharpe" <hi@adamts.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.anki-mac-helper: add update script
Date: Fri, 06 Nov 2026 14:26:58 +0000
Message-ID: <584031.patch.3bbe1462e753@nixpkgs.nixlore.dev>
In-Reply-To: <584031@nixpkgs.nixlore.dev>
References: <584031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584031/commits/3bbe1462e753af181dbee12b44eb1c40bdb44f78
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/anki-mac-helper/default.nix |  2 ++
 .../python-modules/anki-mac-helper/update.sh   | 18 ++++++++++++++++++
 2 files changed, 20 insertions(+)
 create mode 100755 pkgs/development/python-modules/anki-mac-helper/update.sh

diff --git a/pkgs/development/python-modules/anki-mac-helper/default.nix b/pkgs/development/python-modules/anki-mac-helper/default.nix
index 75a7008bb8b4..acdd1943b54a 100644
--- a/pkgs/development/python-modules/anki-mac-helper/default.nix
+++ b/pkgs/development/python-modules/anki-mac-helper/default.nix
@@ -32,6 +32,8 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "anki_mac_helper" ];
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     description = "Small support library for Anki on Macs";
     homepage = "https://github.com/ankitects/anki";
diff --git a/pkgs/development/python-modules/anki-mac-helper/update.sh b/pkgs/development/python-modules/anki-mac-helper/update.sh
new file mode 100755
index 000000000000..34ddb9cd3a77
--- /dev/null
+++ b/pkgs/development/python-modules/anki-mac-helper/update.sh
@@ -0,0 +1,18 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -I nixpkgs=./. -i bash -p nix nix-update yq-go
+set -euo pipefail
+
+nix() { command nix --extra-experimental-features nix-command "$@"; }
+
+# The helper is built from Anki's source, but is versioned separately
+src="$(nix-build --no-out-link -A anki.src)"
+new_version="$(yq -p toml -o yaml '.project.version' "$src/qt/mac/pyproject.toml")"
+old_version="$(nix eval --raw -f . python3Packages.anki-mac-helper.version)"
+
+if [[ "$new_version" == "$old_version" ]]; then
+    echo "Already up to date."
+    exit 0
+fi
+
+echo "Updating anki-mac-helper from $old_version to $new_version..."
+nix-update python3Packages.anki-mac-helper --version "$new_version"
