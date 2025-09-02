From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tradingview: fix updateScript
Date: Tue, 02 Sep 2025 01:40:37 +0000
Message-ID: <439393.patch.a4a6fdd9b4a5@nixpkgs.nixlore.dev>
In-Reply-To: <439393@nixpkgs.nixlore.dev>
References: <439393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439393/commits/a4a6fdd9b4a5e297e5be2f904523930ed36bed5d
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tradingview/update.sh | 33 +++++----------------------
 1 file changed, 6 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/tr/tradingview/update.sh b/pkgs/by-name/tr/tradingview/update.sh
index 9fdbd4f7ffe1..f309caa372ba 100755
--- a/pkgs/by-name/tr/tradingview/update.sh
+++ b/pkgs/by-name/tr/tradingview/update.sh
@@ -1,15 +1,15 @@
 #!/usr/bin/env nix-shell
-#! nix-shell -i bash -p curl jq git gnused gnugrep
+#! nix-shell -i bash -p curl jq gitMinimal gnused gnugrep
 
 #
 # Get latest version of TradingView from Snapcraft.
 #
 
 snap_info=($(
-  curl -s -H 'X-Ubuntu-Series: 16' \
-    'https://api.snapcraft.io/api/v1/snaps/details/tradingview' \
-  | jq --raw-output \
-    '.revision,.download_sha512,.version,.last_updated'
+  curl --silent --header 'X-Ubuntu-Series: 16' \
+    'https://api.snapcraft.io/api/v1/snaps/details/tradingview' |
+    jq --raw-output \
+      '.revision,.download_sha512,.version,.last_updated'
 ))
 
 # "revision" is the actual version identifier; "version" is for human consumption.
@@ -27,10 +27,7 @@ echo "Latest release is $upstream_version from $last_updated."
 
 nixpkgs="$(git rev-parse --show-toplevel)"
 tradingview_nix="$nixpkgs/pkgs/by-name/tr/tradingview/package.nix"
-current_nix_version=$(
-  grep 'version\s*=' "$tradingview_nix" \
-  | sed -Ene 's/.*"(.*)".*/\1/p'
-)
+current_nix_version=$(nix eval --raw --file . tradingview.version)
 
 echo "Current nix version: $current_nix_version"
 
@@ -50,21 +47,3 @@ sed --regexp-extended \
   -e 's#hash\s*=\s*"[^"]*"\s*;#hash = "'"${sri}"'";#' \
   -e 's/version\s*=\s*".*"\s*;/version = "'"${upstream_version}"'";/' \
   -i "$tradingview_nix"
-
-#
-# Attempt a build.
-#
-
-export NIXPKGS_ALLOW_UNFREE=1
-
-if ! nix-build -A tradingview "$nixpkgs"; then
-  echo "The updated TradingView failed to build."
-  exit 1
-fi
-
-#
-# Commit changes.
-#
-git add "$tradingview_nix"
-git commit -m "tradingview: ${current_nix_version} -> ${upstream_version}"
-
