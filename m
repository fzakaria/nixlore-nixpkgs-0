From: "Samuel Silva" <samuel@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] renode-unstable: fix update script
Date: Tue, 31 Mar 2026 18:46:31 +0000
Message-ID: <505421.patch.73aaaddf0fad@nixpkgs.nixlore.dev>
In-Reply-To: <505421@nixpkgs.nixlore.dev>
References: <505421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505421/commits/73aaaddf0fad7f4a0a5f3005e95dbdf0129f2a45
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Samuel Silva <samuel@ossystems.com.br>
---
 pkgs/by-name/re/renode-unstable/package.nix |  7 +------
 pkgs/by-name/re/renode-unstable/update.sh   | 23 +++++++++++++++++++++
 2 files changed, 24 insertions(+), 6 deletions(-)
 create mode 100755 pkgs/by-name/re/renode-unstable/update.sh

diff --git a/pkgs/by-name/re/renode-unstable/package.nix b/pkgs/by-name/re/renode-unstable/package.nix
index a773f819cdb1..2a63f659bf63 100644
--- a/pkgs/by-name/re/renode-unstable/package.nix
+++ b/pkgs/by-name/re/renode-unstable/package.nix
@@ -1,6 +1,5 @@
 {
   fetchFromGitHub,
-  nix-update-script,
   renode,
   lib,
 }:
@@ -32,10 +31,6 @@ renode.overrideAttrs (old: rec {
   '';
 
   passthru = old.passthru // {
-    updateScript = nix-update-script {
-      extraArgs = [
-        "--version=branch"
-      ];
-    };
+    updateScript = ./update.sh;
   };
 })
diff --git a/pkgs/by-name/re/renode-unstable/update.sh b/pkgs/by-name/re/renode-unstable/update.sh
new file mode 100755
index 000000000000..60b7782618e4
--- /dev/null
+++ b/pkgs/by-name/re/renode-unstable/update.sh
@@ -0,0 +1,23 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq git nix nix-prefetch-github
+
+set -euo pipefail
+
+SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
+PKG_FILE="$SCRIPT_DIR/package.nix"
+
+latest_rev=$(git ls-remote https://github.com/renode/renode refs/heads/master | awk '{print $1}')
+commit_date=$(curl -s "https://api.github.com/repos/renode/renode/commits/${latest_rev}" | jq -r '.commit.committer.date' | cut -dT -f1)
+
+latest_tag=$(curl -s https://api.github.com/repos/renode/renode/releases/latest | jq -r '.tag_name | ltrimstr("v")')
+
+new_version="${latest_tag}-unstable-${commit_date}"
+
+new_hash=$(nix-prefetch-github renode renode --rev "$latest_rev" --fetch-submodules | jq -r '.hash')
+
+sed -i "s|version = \".*\"|version = \"${new_version}\"|" "$PKG_FILE"
+sed -i "s|rev = \".*\"|rev = \"${latest_rev}\"|" "$PKG_FILE"
+sed -i "s|hash = \".*\"|hash = \"${new_hash}\"|" "$PKG_FILE"
+
+# Regenerate nuget deps in the correct location
+$(nix-build -A renode-unstable.passthru.fetch-deps --no-out-link) "$SCRIPT_DIR/deps.json"
