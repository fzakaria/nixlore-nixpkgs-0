From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] yazi-unwrapped: fix update script
Date: Wed, 06 May 2026 12:41:39 +0000
Message-ID: <517299.patch.58fd181f7d6e@nixpkgs.nixlore.dev>
In-Reply-To: <517299@nixpkgs.nixlore.dev>
References: <517299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517299/commits/58fd181f7d6e2d5fe5d23539485212c31db60c40
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yazi-unwrapped/update.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ya/yazi-unwrapped/update.sh b/pkgs/by-name/ya/yazi-unwrapped/update.sh
index 6b32e2d8c347..3aaf5dd3a182 100755
--- a/pkgs/by-name/ya/yazi-unwrapped/update.sh
+++ b/pkgs/by-name/ya/yazi-unwrapped/update.sh
@@ -41,12 +41,12 @@ echo "Updating cargoHash"
 sed -i -E 's/cargoHash = ".*?"/cargoHash = ""/' package.nix
 
 # Build and get new hash
-cargoHash=$( (nix-build "$NIXPKGS_DIR" -A yazi-unwrapped 2>&1 || true) | awk '/got/{print $2}')
+cargoHash=$( (nix-build "$NIXPKGS_DIR" -A yazi-unwrapped 2>&1 || true) | awk '/got:/{print $2}')
 
 if [ "$cargoHash" == "" ]; then
     echo "Failed to get cargoHash, please update it manually"
     exit 0
 fi
 
-sed -i -E 's/cargoHash = ".*?"/cargoHash = "'"$cargoHash"'"/' package.nix
+sed -i -E 's#cargoHash = ".*?"#cargoHash = "'"$cargoHash"'"#' package.nix
 popd
