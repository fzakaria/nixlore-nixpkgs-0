From: "Alexis Williams" <alexis@typedr.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xmage: fetch from GitHub releases, add updateScript
Date: Thu, 29 Oct 2026 00:58:08 +0000
Message-ID: <580326.patch.afd563605ce3@nixpkgs.nixlore.dev>
In-Reply-To: <580326@nixpkgs.nixlore.dev>
References: <580326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580326/commits/afd563605ce3bd96224d67b1620d97b9e740dc8c
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/xm/xmage/package.nix | 12 +++++++++---
 pkgs/by-name/xm/xmage/update.sh   | 24 ++++++++++++++++++++++++
 2 files changed, 33 insertions(+), 3 deletions(-)
 create mode 100755 pkgs/by-name/xm/xmage/update.sh

diff --git a/pkgs/by-name/xm/xmage/package.nix b/pkgs/by-name/xm/xmage/package.nix
index f92078189cad..2777eb52211c 100644
--- a/pkgs/by-name/xm/xmage/package.nix
+++ b/pkgs/by-name/xm/xmage/package.nix
@@ -10,8 +10,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.4.62-dev_2026-10-03_20-47";
 
   src = fetchurl {
-    url = "https://xmage.today/files/mage-full_${finalAttrs.version}.zip";
-    sha256 = "sha256-0lYlGuQRVWOCM8LLIKf+yC8/Lep6Rol2aRZkxV41exY=";
+    url = "https://github.com/magefree/mage/releases/download/${finalAttrs.passthru.tag}/mage-full_${finalAttrs.version}.zip";
+    hash = "sha256-0lYlGuQRVWOCM8LLIKf+yC8/Lep6Rol2aRZkxV41exY=";
   };
 
   preferLocalBuild = true;
@@ -41,6 +41,11 @@ stdenv.mkDerivation (finalAttrs: {
       chmod +x $out/bin/xmage
     '';
 
+  passthru = {
+    tag = "xmage_1.4.62V1";
+    updateScript = ./update.sh;
+  };
+
   meta = {
     description = "Magic Another Game Engine";
     mainProgram = "xmage";
@@ -50,6 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
       matthiasbeyer
       abueide
     ];
-    homepage = "http://xmage.de/";
+    homepage = "https://xmage.today/";
+    changelog = "https://github.com/magefree/mage/releases/tag/${finalAttrs.passthru.tag}";
   };
 })
diff --git a/pkgs/by-name/xm/xmage/update.sh b/pkgs/by-name/xm/xmage/update.sh
new file mode 100755
index 000000000000..23d8e00d90fe
--- /dev/null
+++ b/pkgs/by-name/xm/xmage/update.sh
@@ -0,0 +1,24 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq gnused common-updater-scripts
+
+set -euo pipefail
+
+# The release asset is named after the build timestamp, which can't be derived
+# from the tag, so both the tag and the asset's version are tracked.
+nixFile="$(dirname "${BASH_SOURCE[0]}")/package.nix"
+
+release=$(curl --silent --fail ${GITHUB_TOKEN:+-H "Authorization: Bearer $GITHUB_TOKEN"} \
+  https://api.github.com/repos/magefree/mage/releases/latest)
+tag=$(jq -r '.tag_name' <<<"$release")
+asset=$(jq -r '[.assets[].name | select(test("^mage-full_.*\\.zip$"))] | first' <<<"$release")
+version=${asset#mage-full_}
+version=${version%.zip}
+
+oldVersion=$(nix-instantiate --eval --raw -A xmage.version)
+if [[ "$version" == "$oldVersion" ]]; then
+  echo "xmage is already up to date at $version"
+  exit 0
+fi
+
+sed -i "s|tag = \".*\";|tag = \"$tag\";|" "$nixFile"
+update-source-version xmage "$version" --file="$nixFile"
