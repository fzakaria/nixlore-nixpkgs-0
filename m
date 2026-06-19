From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] v2ray-rules-dat: add updateScript
Date: Fri, 19 Jun 2026 01:23:18 +0000
Message-ID: <533159.patch.4088776d40f7@nixpkgs.nixlore.dev>
In-Reply-To: <533159@nixpkgs.nixlore.dev>
References: <533159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533159/commits/4088776d40f75c57e8e4f70111dffd87c2cebb44
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c2d350a01f68a4909bddadfed931620d1c1905a7)
---
 pkgs/by-name/v2/v2ray-rules-dat/package.nix |  1 +
 pkgs/by-name/v2/v2ray-rules-dat/update.sh   | 35 +++++++++++++++++++++
 2 files changed, 36 insertions(+)
 create mode 100755 pkgs/by-name/v2/v2ray-rules-dat/update.sh

diff --git a/pkgs/by-name/v2/v2ray-rules-dat/package.nix b/pkgs/by-name/v2/v2ray-rules-dat/package.nix
index 75d217b13a24..9472f0479ba4 100644
--- a/pkgs/by-name/v2/v2ray-rules-dat/package.nix
+++ b/pkgs/by-name/v2/v2ray-rules-dat/package.nix
@@ -31,6 +31,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       url = "https://github.com/Loyalsoldier/v2ray-rules-dat/releases/download/${finalAttrs.version}/geosite.dat";
       hash = "sha256-/c/3OjfALveNnHS9NxonTeOiZyud6U/X4WHrGZSOs7Q=";
     };
+    updateScript = ./update.sh;
   };
 
   meta = {
diff --git a/pkgs/by-name/v2/v2ray-rules-dat/update.sh b/pkgs/by-name/v2/v2ray-rules-dat/update.sh
new file mode 100755
index 000000000000..4f1cae24c167
--- /dev/null
+++ b/pkgs/by-name/v2/v2ray-rules-dat/update.sh
@@ -0,0 +1,35 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq nix common-updater-scripts
+
+set -euo pipefail
+
+version="$(
+  curl -fsSL ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "https://api.github.com/repos/Loyalsoldier/v2ray-rules-dat/releases/latest" \
+    | jq -r .tag_name
+)"
+
+if [[ "$UPDATE_NIX_OLD_VERSION" == "$version" ]]; then
+  echo "Already up to date!"
+  exit 0
+fi
+
+prefetch_hash() {
+  local name="$1"
+  nix --extra-experimental-features nix-command \
+    store prefetch-file \
+    --json \
+    --hash-type sha256 \
+    "https://github.com/Loyalsoldier/v2ray-rules-dat/releases/download/$version/$name" \
+    | jq -r .hash
+}
+
+geoip_hash="$(prefetch_hash geoip.dat)"
+geosite_hash="$(prefetch_hash geosite.dat)"
+
+update-source-version "v2ray-rules-dat" "$version" "$geoip_hash" \
+  --source-key=passthru.geoipDat \
+  --ignore-same-version --ignore-same-hash
+
+update-source-version "v2ray-rules-dat" "$version" "$geosite_hash" \
+  --source-key=passthru.geositeDat \
+  --ignore-same-version --ignore-same-hash
