From: "dfjay" <mail@dfjay.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] eclipse-mat: add update script
Date: Sun, 02 Aug 2026 09:22:55 +0000
Message-ID: <548368.patch.0d252b11b372@nixpkgs.nixlore.dev>
In-Reply-To: <548368@nixpkgs.nixlore.dev>
References: <548368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548368/commits/0d252b11b3726d5274e70d8d511bb2bca732f303
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is one hash per platform, so nix-update-script would only refresh
the one for the system the update bot runs on.

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/ec/eclipse-mat/package.nix |  2 ++
 pkgs/by-name/ec/eclipse-mat/update.sh   | 43 +++++++++++++++++++++++++
 2 files changed, 45 insertions(+)
 create mode 100755 pkgs/by-name/ec/eclipse-mat/update.sh

diff --git a/pkgs/by-name/ec/eclipse-mat/package.nix b/pkgs/by-name/ec/eclipse-mat/package.nix
index 4f65bb8dc115..0358119b0c2a 100644
--- a/pkgs/by-name/ec/eclipse-mat/package.nix
+++ b/pkgs/by-name/ec/eclipse-mat/package.nix
@@ -140,6 +140,8 @@ stdenvNoCC.mkDerivation (
           runHook postInstall
         '';
 
+    passthru.updateScript = ./update.sh;
+
     meta = {
       description = "Fast and feature-rich Java heap analyzer";
       longDescription = ''
diff --git a/pkgs/by-name/ec/eclipse-mat/update.sh b/pkgs/by-name/ec/eclipse-mat/update.sh
new file mode 100755
index 000000000000..274c14b78791
--- /dev/null
+++ b/pkgs/by-name/ec/eclipse-mat/update.sh
@@ -0,0 +1,43 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -I nixpkgs=./. -i bash -p bash curl gnused coreutils common-updater-scripts
+
+set -euo pipefail
+
+BASEDIR="$(dirname "$(readlink -f "$0")")/../../../.."
+MIRROR="https://ftp.halifax.rwth-aachen.de/eclipse/mat"
+
+baseVersion=$(curl -sL "$MIRROR/" |
+    sed -n 's/.*href="\([0-9]\+\.[0-9]\+\.[0-9]\+\)\/".*/\1/p' |
+    sort -V | tail -1)
+
+latestVersion=$(curl -sL "$MIRROR/$baseVersion/rcp/" |
+    sed -n 's/.*href="MemoryAnalyzer-\([0-9.]\+\)-linux\.gtk\.x86_64\.zip".*/\1/p' |
+    sort -V | tail -1)
+
+currentVersion=$(nix-instantiate --eval -E "with import $BASEDIR {}; lib.getVersion eclipse-mat" | tr -d '"')
+
+echo "latest  version: $latestVersion"
+echo "current version: $currentVersion"
+
+if [[ -z "$latestVersion" ]]; then
+    echo "could not determine the latest version" >&2
+    exit 1
+fi
+
+if [[ "$latestVersion" == "$currentVersion" ]]; then
+    echo "package is up-to-date"
+    exit 0
+fi
+
+for target in \
+    "x86_64-linux:linux.gtk.x86_64" \
+    "aarch64-linux:linux.gtk.aarch64" \
+    "aarch64-darwin:macosx.cocoa.aarch64"; do
+    nixSystem="${target%%:*}"
+    suffix="${target#*:}"
+
+    prefetch=$(nix-prefetch-url "$MIRROR/$baseVersion/rcp/MemoryAnalyzer-$latestVersion-$suffix.zip")
+    hash=$(nix-hash --type sha256 --to-sri "$prefetch")
+
+    (cd "$BASEDIR" && update-source-version eclipse-mat "$latestVersion" "$hash" --system="$nixSystem" --ignore-same-version)
+done
