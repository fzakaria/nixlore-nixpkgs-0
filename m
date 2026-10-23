From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lunar-client: fix update script
Date: Fri, 23 Oct 2026 10:50:02 +0000
Message-ID: <577755.patch.5d0d78521e64@nixpkgs.nixlore.dev>
In-Reply-To: <577755@nixpkgs.nixlore.dev>
References: <577755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577755/commits/5d0d78521e644251c0656efadce73486db94c174
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode:muse-spark-1.3-contributor
---
 pkgs/by-name/lu/lunar-client/update.sh | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/lu/lunar-client/update.sh b/pkgs/by-name/lu/lunar-client/update.sh
index a7ed0f9b76bb..c80431f1c6c3 100755
--- a/pkgs/by-name/lu/lunar-client/update.sh
+++ b/pkgs/by-name/lu/lunar-client/update.sh
@@ -1,12 +1,10 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl yq
+#!nix-shell -i bash -p curl common-updater-scripts
 set -eu -o pipefail
 
-target="$(dirname "$(readlink -f "$0")")/package.nix"
-host="https://launcherupdates.lunarclientcdn.com"
-metadata=$(curl "$host/latest-ow-linux.yml")
-version=$(echo "$metadata" | yq .version -r | cut -d- -f1)
-hash=$(echo "$metadata" | yq .sha512 -r)
-
-sed -i "s@version = .*;@version = \"$version\";@g" "$target"
-sed -i "s@hash.* = .*;@hash = \"sha512-$hash\";@g" "$target"
+redirect=$(curl -fsS --head -o /dev/null -w '%{redirect_url}' 'https://api.lunarclientprod.com/site/download?os=linux')
+[[ "$redirect" =~ Lunar([ ]|%20)Client-([0-9]+\.[0-9]+\.[0-9]+)-ow\.AppImage ]] || {
+  echo "update.sh: could not parse version from $redirect" >&2
+  exit 1
+}
+update-source-version lunar-client "${BASH_REMATCH[2]}" "" "${redirect// /%20}"
