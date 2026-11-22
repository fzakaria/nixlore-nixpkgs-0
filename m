From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] dep-scan: add update script
Date: Sun, 22 Nov 2026 09:45:30 +0000
Message-ID: <591673.patch.e29c9803a9e2@nixpkgs.nixlore.dev>
In-Reply-To: <591673@nixpkgs.nixlore.dev>
References: <591673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591673/commits/e29c9803a9e21f05d4b6a049086d8d1629813467
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/de/dep-scan/package.nix |  3 +++
 pkgs/by-name/de/dep-scan/update.sh   | 30 ++++++++++++++++++++++++++++
 2 files changed, 33 insertions(+)
 create mode 100755 pkgs/by-name/de/dep-scan/update.sh

diff --git a/pkgs/by-name/de/dep-scan/package.nix b/pkgs/by-name/de/dep-scan/package.nix
index 17be5521b61f..88f21b76ea6b 100644
--- a/pkgs/by-name/de/dep-scan/package.nix
+++ b/pkgs/by-name/de/dep-scan/package.nix
@@ -90,6 +90,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   passthru = {
+    # Huggingface has a habit of removing their pinned commit dataset urls
+    # so an update script exists to keep these models up to date
+    updateScript = ./update.sh;
     vdb = {
       index = fetchurl {
         url = "https://huggingface.co/datasets/AppThreat/vdb/resolve/40609f230dd7c83178e054e0219c367b49a2c920/app-2y/data.index.vdb6";
diff --git a/pkgs/by-name/de/dep-scan/update.sh b/pkgs/by-name/de/dep-scan/update.sh
new file mode 100755
index 000000000000..3b159ad2b90f
--- /dev/null
+++ b/pkgs/by-name/de/dep-scan/update.sh
@@ -0,0 +1,30 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p common-updater-scripts curl jq nix nix-update
+
+set -euo pipefail
+
+nix-update --use-github-releases dep-scan "$@"
+
+new_rev="$(curl -sSf "https://huggingface.co/api/datasets/AppThreat/vdb" | jq -r .sha)"
+old_url="$(nix eval --raw -f . "dep-scan.passthru.vdb.meta.url")"
+new_url="https://huggingface.co/datasets/AppThreat/vdb/resolve/$new_rev/app-2y/vdb.meta"
+
+if [[ "$old_url" == "$new_url" ]]; then
+    echo "dep-scan: VDB dataset models are already up to date ($new_rev)."
+    exit 0
+fi
+
+echo "dep-scan: updating VDB dataset models to $new_rev..."
+version="$(nix eval --raw -f . "dep-scan.version")"
+base_url="https://huggingface.co/datasets/AppThreat/vdb/resolve/$new_rev/app-2y"
+
+for entry in "index:data.index.vdb6" "data:data.vdb6" "meta:vdb.meta"; do
+    key="${entry%%:*}"
+    file="${entry##*:}"
+    url="$base_url/$file"
+    hash="$(nix store prefetch-file --json "$url" | jq -r .hash)"
+
+    update-source-version dep-scan "$version" "$hash" "$url" \
+        --source-key="passthru.vdb.$key" \
+        --ignore-same-version
+done
