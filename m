From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ironcalc: add updateScript
Date: Mon, 16 Mar 2026 09:57:23 +0000
Message-ID: <500348.patch.66764d57c09a@nixpkgs.nixlore.dev>
In-Reply-To: <500348@nixpkgs.nixlore.dev>
References: <500348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500348/commits/66764d57c09a524117d7cbd2be50942799dbfa8f
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/ir/ironcalc/package.nix |  2 +-
 pkgs/by-name/ir/ironcalc/update.sh   | 32 ++++++++++++++++++++++++++++
 2 files changed, 33 insertions(+), 1 deletion(-)
 create mode 100755 pkgs/by-name/ir/ironcalc/update.sh

diff --git a/pkgs/by-name/ir/ironcalc/package.nix b/pkgs/by-name/ir/ironcalc/package.nix
index b042ffa4a5f7..c1f998745787 100644
--- a/pkgs/by-name/ir/ironcalc/package.nix
+++ b/pkgs/by-name/ir/ironcalc/package.nix
@@ -188,7 +188,7 @@ symlinkJoin {
         src
         cargoHash
         ;
-      updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+      updateScript = [ ./update.sh ];
       tests = exports;
     }
     // exports;
diff --git a/pkgs/by-name/ir/ironcalc/update.sh b/pkgs/by-name/ir/ironcalc/update.sh
new file mode 100755
index 000000000000..f8dfab297e48
--- /dev/null
+++ b/pkgs/by-name/ir/ironcalc/update.sh
@@ -0,0 +1,32 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq common-updater-scripts nix-update
+
+set -euo pipefail
+
+owner="ironcalc"
+repo="ironcalc"
+branch="main"
+
+commit=$(curl -s "https://api.github.com/repos/$owner/$repo/branches/$branch" | jq -r .commit.sha)
+date=$(curl -s "https://api.github.com/repos/$owner/$repo/commits/$commit" | jq -r .commit.committer.date | cut -d'T' -f1)
+
+current_version=$(nix-instantiate --eval -A ironcalc.version 2>/dev/null | tr -d '"' || echo "0.0.0")
+base_version=$(echo "$current_version" | sed -E 's/-unstable-.*//')
+new_version="$base_version-unstable-$date"
+
+echo "Updating ironcalc to $new_version ($commit)"
+
+if [ "$current_version" = "$new_version" ]; then
+    echo "Already up to date: $current_version"
+    exit 0
+fi
+
+update-source-version ironcalc "$new_version" --rev="$commit"
+
+echo "Updating hashes..."
+
+nix-update ironcalc.tools --version=skip
+nix-update ironcalc.server --version=skip
+nix-update ironcalc.widget --version=skip
+nix-update ironcalc.frontend --version=skip
+nix-update ironcalc.nodejs --version=skip
