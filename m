From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/16] apache-airflow: improve update scripts
Date: Sun, 17 Aug 2025 11:42:18 +0000
Message-ID: <434461.patch.988222f90720@nixpkgs.nixlore.dev>
In-Reply-To: <434461@nixpkgs.nixlore.dev>
References: <434461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434461/commits/988222f90720565a534f9a708947f28d63e075e3
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add nixfmt-tree call to format generated providers.nix
- fix update-providers script to include correct imports
---
 pkgs/by-name/ap/apache-airflow/update-providers.py | 1 +
 pkgs/by-name/ap/apache-airflow/update.sh           | 4 +++-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ap/apache-airflow/update-providers.py b/pkgs/by-name/ap/apache-airflow/update-providers.py
index 74fc728f1a60..01ee2bd49fe0 100755
--- a/pkgs/by-name/ap/apache-airflow/update-providers.py
+++ b/pkgs/by-name/ap/apache-airflow/update-providers.py
@@ -170,6 +170,7 @@ def parse_pyproject_toml(version: str, provider_name: str) -> Dict:
         # Heuristic to generate imports based on provider name
         # This might not be exhaustive but covers common cases
         base_import_path = f"airflow.providers.{provider_name.replace('-', '.')}"
+        imports.append(base_import_path)
 
         # Try to get more specific imports from provider_info entry point if available
         provider_info_entry_point = (
diff --git a/pkgs/by-name/ap/apache-airflow/update.sh b/pkgs/by-name/ap/apache-airflow/update.sh
index cf957d3ba778..943f73dcc6bf 100755
--- a/pkgs/by-name/ap/apache-airflow/update.sh
+++ b/pkgs/by-name/ap/apache-airflow/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p common-updater-scripts curl jq
+#!nix-shell -i bash -p common-updater-scripts curl jq nixfmt-tree
 
 set -euo pipefail
 
@@ -46,6 +46,8 @@ update-source-version "$PACKAGE_NAME" "$LATEST_TAG"
 # It will automatically pick up the new version from the nix file.
 echo "Updating provider dependencies..."
 "$PACKAGE_DIR/update-providers.py"
+echo "Formatting generated providers.nix"
+treefmt "$PACKAGE_DIR"
 
 echo "Update complete. Please check the git diff for changes."
 
