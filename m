From: =?utf-8?q?Dyego_Aur=C3=A9lio?= <dyegoaurelio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] forge-mtg: improve update script and patch handling
Date: Thu, 28 Aug 2025 15:00:29 +0000
Message-ID: <437938.patch.4de06f704941@nixpkgs.nixlore.dev>
In-Reply-To: <437938@nixpkgs.nixlore.dev>
References: <437938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437938/commits/4de06f704941bfc937154e32e1da2407b13a4f57
X-GitHub-Login: dyegoaurelio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Add update.sh script

* ensuring "no-launch4j.patch" is regenerated when update.sh is triggered

* using the auto generated "no-launch4j.path" file
---
 pkgs/by-name/fo/forge-mtg/no-launch4j.patch |  19 ++-
 pkgs/by-name/fo/forge-mtg/package.nix       |   4 +-
 pkgs/by-name/fo/forge-mtg/update.sh         | 136 ++++++++++++++++++++
 3 files changed, 146 insertions(+), 13 deletions(-)
 create mode 100755 pkgs/by-name/fo/forge-mtg/update.sh

diff --git a/pkgs/by-name/fo/forge-mtg/no-launch4j.patch b/pkgs/by-name/fo/forge-mtg/no-launch4j.patch
index 02731aa16fdb..a1bec7e67c7c 100644
--- a/pkgs/by-name/fo/forge-mtg/no-launch4j.patch
+++ b/pkgs/by-name/fo/forge-mtg/no-launch4j.patch
@@ -1,12 +1,10 @@
 diff --git a/forge-gui-desktop/pom.xml b/forge-gui-desktop/pom.xml
-index dfe902e6b9..6fe3382f27 100644
 --- a/forge-gui-desktop/pom.xml
 +++ b/forge-gui-desktop/pom.xml
-@@ -70,62 +70,6 @@
-                     </execution>
+@@ -71,62 +71,6 @@
                  </executions>
              </plugin>
--            <plugin>
+             <plugin>
 -                <groupId>com.akathist.maven.plugins.launch4j</groupId>
 -                <artifactId>launch4j-maven-plugin</artifactId>
 -                <version>2.5.1</version>
@@ -62,18 +60,17 @@ index dfe902e6b9..6fe3382f27 100644
 -                    </execution>
 -                </executions>
 -            </plugin>
-             <plugin>
+-            <plugin>
                  <groupId>com.google.code.maven-replacer-plugin</groupId>
                  <artifactId>replacer</artifactId>
+                 <version>1.5.3</version>
 diff --git a/forge-gui-mobile-dev/pom.xml b/forge-gui-mobile-dev/pom.xml
-index 168ecba1dc..748dbf47b7 100644
 --- a/forge-gui-mobile-dev/pom.xml
 +++ b/forge-gui-mobile-dev/pom.xml
-@@ -60,57 +60,6 @@
-                     <target>17</target>
+@@ -61,57 +61,6 @@
                  </configuration>
              </plugin>
--            <plugin>
+             <plugin>
 -                <groupId>com.akathist.maven.plugins.launch4j</groupId>
 -                <artifactId>launch4j-maven-plugin</artifactId>
 -                <version>2.5.1</version>
@@ -124,6 +121,8 @@ index 168ecba1dc..748dbf47b7 100644
 -                    <!--extra-->
 -                </executions>
 -            </plugin>
-             <plugin>
+-            <plugin>
                  <groupId>com.google.code.maven-replacer-plugin</groupId>
                  <artifactId>replacer</artifactId>
+                 <version>1.5.3</version>
+
diff --git a/pkgs/by-name/fo/forge-mtg/package.nix b/pkgs/by-name/fo/forge-mtg/package.nix
index ef078bbe0298..30d32b82b259 100644
--- a/pkgs/by-name/fo/forge-mtg/package.nix
+++ b/pkgs/by-name/fo/forge-mtg/package.nix
@@ -123,9 +123,7 @@ maven.buildMavenPackage {
     done
   '';
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [ "--version-regex=forge-(.*)" ];
-  };
+  passthru.updateScript = ./update.sh;
 
   meta = with lib; {
     description = "Magic: the Gathering card game with rules enforcement";
diff --git a/pkgs/by-name/fo/forge-mtg/update.sh b/pkgs/by-name/fo/forge-mtg/update.sh
new file mode 100755
index 000000000000..f46eb254df24
--- /dev/null
+++ b/pkgs/by-name/fo/forge-mtg/update.sh
@@ -0,0 +1,136 @@
+#!/usr/bin/env nix-shell
+#!nix-shell --pure -i bash -p curl cacert nix-update jq gnused git
+
+set -euo pipefail
+
+SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
+
+get_latest_version() {
+    local repo="$1"
+    curl -sfS ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} https://api.github.com/repos/$repo/releases/latest | jq -r .tag_name
+}
+
+download_and_extract_source() {
+    local repo="$1"
+    local version="$2"
+    local temp_dir=$(mktemp -d)
+
+    curl -sfSL "https://github.com/$repo/archive/$version.tar.gz" | tar -xz -C "$temp_dir"
+
+    echo $temp_dir
+}
+
+check_plugin_in_pom() {
+    local pom_file="$1"
+    local plugin_name="$2"
+    if [[ -f "$pom_file" ]]; then
+        grep -q "<artifactId>$plugin_name</artifactId>" "$pom_file" 2>/dev/null
+    else
+        return 1
+    fi
+}
+
+remove_plugin_from_pom() {
+    local pom_file="$1"
+    local plugin_name="$2"
+
+    if [[ ! -f "$pom_file" ]]; then
+        echo "Error: $pom_file does not exist" >&2
+        return 1
+    fi
+
+    awk -v plugin="$plugin_name" '
+    /<plugin>/ {
+        plugin_block = $0 "\n"
+        in_plugin = 1
+        skip = 0
+        next
+    }
+    in_plugin && /<\/plugin>/ {
+        plugin_block = plugin_block $0 "\n"
+        if (!skip) {
+            printf "%s", plugin_block
+        }
+        in_plugin = 0
+        plugin_block = ""
+        next
+    }
+    in_plugin {
+        plugin_block = plugin_block $0 "\n"
+        if (/<artifactId>/ && index($0, plugin) > 0) {
+            skip = 1
+        }
+        next
+    }
+    !in_plugin { print }
+    ' "$pom_file" > "$pom_file.tmp" && mv "$pom_file.tmp" "$pom_file"
+
+    echo "Removed plugin blocks with artifactId '$plugin_name' from $pom_file"
+}
+
+update_patch() {
+    local source_dir="$1"
+    local plugin_name="$2"
+    local patch_file="$3"
+
+    if [[ ! -d "$source_dir" ]]; then
+        echo "Source directory $source_dir does not exist!"
+        exit 1
+    fi
+
+    local temp_dir=$(mktemp -d)
+    local plugin_found=false
+    local patch_content=""
+
+    echo "Checking for $plugin_name in pom.xml files..."
+
+    # Find all pom.xml files that contain the specified plugin
+    while IFS= read -r -d '' pom_file; do
+        if check_plugin_in_pom "$pom_file" "$plugin_name"; then
+            plugin_found=true
+            echo "Found $plugin_name in: $pom_file"
+
+            # Generate patch content for this file
+            local relative_path=$(echo "$pom_file" | sed "s|^$source_dir/||")
+            local temp_original="$temp_dir/original_$(basename "$pom_file")"
+            local temp_patched="$temp_dir/patched_$(basename "$pom_file")"
+
+            cp "$pom_file" "$temp_original"
+            cp "$pom_file" "$temp_patched"
+
+            remove_plugin_from_pom "$temp_patched" "$plugin_name"
+
+            # Generate diff for this file
+            if ! cmp -s "$temp_original" "$temp_patched"; then
+                local file_diff=$(diff -u "$temp_original" "$temp_patched" | sed "s|$temp_original|a/$relative_path|g; s|$temp_patched|b/$relative_path|g" | sed '1,2s/\t.*$//')
+                if [[ -n "$file_diff" ]]; then
+                    patch_content+='diff --git a/'"$relative_path"' b/'"$relative_path"''$'\n'
+                    patch_content+="$file_diff"$'\n'
+                fi
+            fi
+        fi
+    done < <(find "$source_dir" -name "pom.xml" -print0)
+
+    if [[ "$plugin_found" == "true" && -n "$patch_content" ]]; then
+        echo "Updating $patch_file..."
+        echo "$patch_content" > "$SCRIPT_DIR/$patch_file"
+        echo "Patch updated successfully!"
+        rm -rf "$temp_dir"
+    else
+        echo "No $plugin_name found on any pom.xml file. Patch not updated."
+        rm -rf "$temp_dir"
+        exit 1
+    fi
+}
+
+echo "Updating forge-mtg package..."
+
+version=$(get_latest_version "Card-Forge/forge")
+
+source_dir=$(download_and_extract_source "Card-Forge/forge" $version)/forge-$version
+
+update_patch "$source_dir" "launch4j-maven-plugin" "no-launch4j.patch"
+
+rm -rf "$(dirname "$source_dir")"
+
+nix-update --version-regex=forge-'(.*)' forge-mtg
