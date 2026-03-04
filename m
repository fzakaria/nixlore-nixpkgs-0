From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] archisteamfarm: fix update scripts, make easier to re-run ui update script
Date: Wed, 04 Mar 2026 20:49:10 +0000
Message-ID: <496692.patch.d7304c941ae6@nixpkgs.nixlore.dev>
In-Reply-To: <496692@nixpkgs.nixlore.dev>
References: <496692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496692/commits/d7304c941ae66682ce6bd68ae685d07ed9effc59
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/archisteamfarm/update.sh        | 3 +--
 pkgs/by-name/ar/archisteamfarm/web-ui/update.sh | 7 ++++---
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ar/archisteamfarm/update.sh b/pkgs/by-name/ar/archisteamfarm/update.sh
index f8df57756a6f..38de7b3a8f34 100755
--- a/pkgs/by-name/ar/archisteamfarm/update.sh
+++ b/pkgs/by-name/ar/archisteamfarm/update.sh
@@ -22,5 +22,4 @@ fi
 
 $(nix-build -A archisteamfarm.fetch-deps --no-out-link)
 
-cd "$asf_path/web-ui"
-./update.sh
+"$asf_path/web-ui/update.sh"
diff --git a/pkgs/by-name/ar/archisteamfarm/web-ui/update.sh b/pkgs/by-name/ar/archisteamfarm/web-ui/update.sh
index eb7e67f5346d..cce34ecd434d 100755
--- a/pkgs/by-name/ar/archisteamfarm/web-ui/update.sh
+++ b/pkgs/by-name/ar/archisteamfarm/web-ui/update.sh
@@ -1,15 +1,16 @@
 #!/usr/bin/env nix-shell
-#! nix-shell -I nixpkgs=../../../../.. -i bash -p curl gnused jq common-updater-scripts prefetch-npm-deps
+#! nix-shell -I nixpkgs=./. -i bash -p curl gnused jq common-updater-scripts prefetch-npm-deps
 set -eou pipefail
+cd "$(dirname "${BASH_SOURCE[0]}")"
 
-cd "$(dirname "$0")"/../../../../..
+cd ../../../../..
 version=$(nix-instantiate --strict --eval -A archisteamfarm.version | jq -r)
 cd -
 ui=$(curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} "https://api.github.com/repos/JustArchiNET/ArchiSteamFarm/contents/ASF-ui?ref=$version" | jq -r .sha)
 
 curl "https://raw.githubusercontent.com/JustArchiNET/ASF-ui/$ui/package-lock.json" -o package-lock.json
 
-cd -
+cd ../../../../..
 update-source-version archisteamfarm.ui "$ui"
 cd -
 
