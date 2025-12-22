From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dbeaver-bin: make update script safer, apply shellcheck
Date: Mon, 22 Dec 2025 09:43:57 +0000
Message-ID: <473225.patch.e0a50d7cb550@nixpkgs.nixlore.dev>
In-Reply-To: <473225@nixpkgs.nixlore.dev>
References: <473225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473225/commits/e0a50d7cb550adebb6b073d0eeab2ebb7d19e046
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When downloading one of the artifacts fail, the hash doesn't get updated
and the previous artifact's hash was written.
In this case the script should fail.
---
 pkgs/by-name/db/dbeaver-bin/update.sh | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/db/dbeaver-bin/update.sh b/pkgs/by-name/db/dbeaver-bin/update.sh
index cda09005e38e..5f34be06e7d5 100755
--- a/pkgs/by-name/db/dbeaver-bin/update.sh
+++ b/pkgs/by-name/db/dbeaver-bin/update.sh
@@ -2,6 +2,8 @@
 #!nix-shell -I nixpkgs=./. -i bash -p curl jq common-updater-scripts
 BASEDIR="$(dirname "$0")/../../../.."
 
+set -euo pipefail
+
 latestVersion=$(curl "https://api.github.com/repos/dbeaver/dbeaver/tags" | jq -r '.[0].name')
 currentVersion=$(nix-instantiate --eval -E "with import ${BASEDIR} {}; lib.getVersion dbeaver-bin" | tr -d '"')
 
@@ -19,9 +21,10 @@ for i in \
     "x86_64-darwin macos-x86_64.dmg" \
     "aarch64-darwin macos-aarch64.dmg"
 do
+    # shellcheck disable=SC2086 # $i is intentionally splitted to $1 and $2
     set -- $i
     prefetch=$(nix-prefetch-url "https://github.com/dbeaver/dbeaver/releases/download/$latestVersion/dbeaver-ce-$latestVersion-$2")
-    hash=$(nix-hash --type sha256 --to-sri $prefetch)
+    hash=$(nix-hash --type sha256 --to-sri "$prefetch")
 
-    (cd "$BASEDIR" && update-source-version dbeaver-bin $latestVersion $hash --system=$1 --ignore-same-version)
+    (cd "$BASEDIR" && update-source-version dbeaver-bin "$latestVersion" "$hash" --system="$1" --ignore-same-version)
 done
