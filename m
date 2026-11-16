From: "Manuel Hutter" <manuel@hutter.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omnissa-horizon-client: Use correct hash format in update script
Date: Mon, 16 Nov 2026 07:58:01 +0000
Message-ID: <588922.patch.f7432a141ef3@nixpkgs.nixlore.dev>
In-Reply-To: <588922@nixpkgs.nixlore.dev>
References: <588922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588922/commits/f7432a141ef358f3480cc2a6fbdf5227768c5697
X-GitHub-Login: mhutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"hash" expects an SRI hash, but the metadata payload contains a plain
hex-encoded sha256 hash.

Signed-off-by: Manuel Hutter <manuel@hutter.io>
---
 pkgs/by-name/om/omnissa-horizon-client/update.sh | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/om/omnissa-horizon-client/update.sh b/pkgs/by-name/om/omnissa-horizon-client/update.sh
index a253923fd7ff..b47d9a558bb6 100755
--- a/pkgs/by-name/om/omnissa-horizon-client/update.sh
+++ b/pkgs/by-name/om/omnissa-horizon-client/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -p curl -p jq -p common-updater-scripts -i bash
+#!nix-shell -i bash -p curl jq common-updater-scripts 
 set -e
 
 entryPointURL='https://customerconnect.omnissa.com/channel/public/api/v1.0/products/getRelatedDLGList?locale=en_US&category=virtual_desktop_and_apps&product=omnissa_horizon_clients&version=8&dlgType=PRODUCT_BINARY'
@@ -17,11 +17,12 @@ meta="$( curl "$(getTarballMetaUrl)" | jq ".downloadFiles | .[]" )"
 ver="$( echo "$meta" | jq -r .version )"
 url="$( echo "$meta" | jq -r .thirdPartyDownloadUrl )"
 sum="$( echo "$meta" | jq -r .sha256checksum )"
+sri="$( nix hash convert --hash-algo sha256 --to sri "$sum")"
 
 echo
 echo "version: $ver"
 echo "tar url: $url"
-echo " sha256: $sum"
+echo " sha256: $sum ($sri)"
 
 cd "$(dirname "$0")/../../../.."
-update-source-version omnissa-horizon-client.unwrapped "$ver" "$sum" "$url"
+update-source-version omnissa-horizon-client.unwrapped "$ver" "$sri" "$url"
