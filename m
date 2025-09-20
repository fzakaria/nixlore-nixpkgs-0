From: "Vuks69" <51289041+Vuks69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kiro: add handling of vscode version to update script
Date: Sat, 20 Sep 2025 21:42:23 +0000
Message-ID: <444781.patch.ba01f2ab0447@nixpkgs.nixlore.dev>
In-Reply-To: <444781@nixpkgs.nixlore.dev>
References: <444781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444781/commits/ba01f2ab0447c8ebbe8fa79adf18c09a5bede355
X-GitHub-Login: Vuks69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kiro/update.sh | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ki/kiro/update.sh b/pkgs/by-name/ki/kiro/update.sh
index 4da06c84be34..1f74336dd597 100755
--- a/pkgs/by-name/ki/kiro/update.sh
+++ b/pkgs/by-name/ki/kiro/update.sh
@@ -89,9 +89,17 @@ for platform in "${!platform_urls[@]}"; do
     platform_hashes["$platform"]=$(nix hash convert --hash-algo sha256 "$(nix-prefetch-url "${platform_urls[$platform]}")")
 done
 
+# Extract vscode version from the Linux tar.gz archive using nix-prefetch-url
+archive_path=$(nix-prefetch-url --print-path "${platform_urls["x86_64-linux"]}" | tail -1)
+vscodeVersion=$(tar -Oxzf "$archive_path" "Kiro/resources/app/product.json" | jq -r '.vsCodeVersion')
+if [[ -z "$vscodeVersion" || "$vscodeVersion" == "null" ]]; then
+    error_exit "Could not extract vsCodeVersion from product.json"
+fi
+
 # Update package.nix and generate sources.json
 echo "Updating package.nix..."
 sed -i "s/version = \".*\"/version = \"$max_version\"/" "$PACKAGE_NIX"
+sed -i "s/vscodeVersion = \".*\"/vscodeVersion = \"$vscodeVersion\"/" "$PACKAGE_NIX"
 
 echo "Generating sources.json..."
 json_content="{}"
