From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] microsoft-identity-broker: 3.0.2 -> 3.0.4-resolute
Date: Thu, 23 Jul 2026 04:38:02 +0000
Message-ID: <544767.patch.909de536bcb7@nixpkgs.nixlore.dev>
In-Reply-To: <544767@nixpkgs.nixlore.dev>
References: <544767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544767/commits/909de536bcb706e2f3ee1d20c937d4de0c1acffa
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mi/microsoft-identity-broker/package.nix  |  9 ++-
 .../mi/microsoft-identity-broker/update.sh    | 71 +++++++++++++++----
 2 files changed, 64 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/mi/microsoft-identity-broker/package.nix b/pkgs/by-name/mi/microsoft-identity-broker/package.nix
index 34b9e6a8e76a..791fe1a854b4 100644
--- a/pkgs/by-name/mi/microsoft-identity-broker/package.nix
+++ b/pkgs/by-name/mi/microsoft-identity-broker/package.nix
@@ -21,15 +21,17 @@
   libsoup_3,
   glib,
   libsecret,
+  libfido2,
   p11-kit,
 }:
 stdenv.mkDerivation rec {
   pname = "microsoft-identity-broker";
-  version = "3.0.2";
+  version = "3.0.4-resolute";
+  ubuntuVersion = "26.04";
 
   src = fetchurl {
-    url = "https://packages.microsoft.com/ubuntu/24.04/prod/pool/main/m/microsoft-identity-broker/microsoft-identity-broker_${version}-noble_amd64.deb";
-    hash = "sha256-A+YNfbcZflkDllxd97YBrhvbcvzphsz7zb7y/abyx/k=";
+    url = "https://packages.microsoft.com/ubuntu/${ubuntuVersion}/prod/pool/main/m/microsoft-identity-broker/microsoft-identity-broker_${version}_amd64.deb";
+    hash = "sha256-NPcqEClAuWkkqP+iVWeBuT03UMVV1sN3WwWJrexk6pc=";
   };
 
   nativeBuildInputs = [
@@ -54,6 +56,7 @@ stdenv.mkDerivation rec {
     libsoup_3
     glib
     libsecret
+    libfido2
     p11-kit
     stdenv.cc.cc.lib
   ];
diff --git a/pkgs/by-name/mi/microsoft-identity-broker/update.sh b/pkgs/by-name/mi/microsoft-identity-broker/update.sh
index 56685910aa71..226102320e01 100755
--- a/pkgs/by-name/mi/microsoft-identity-broker/update.sh
+++ b/pkgs/by-name/mi/microsoft-identity-broker/update.sh
@@ -1,21 +1,66 @@
-#! /usr/bin/env nix-shell
-#! nix-shell -i bash -p curl common-updater-scripts
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl dpkg gnugrep gnused coreutils jq nix
+# shellcheck shell=bash
 
 set -euo pipefail
 
-# Scrape the pool directory since Microsoft doesn't keep Packages.gz up to date
-pool_url="https://packages.microsoft.com/ubuntu/24.04/prod/pool/main/m/microsoft-identity-broker/"
-pool_listing=$(curl -sL "$pool_url")
+nixpkgs="$(git rev-parse --show-toplevel)"
+path="$nixpkgs/pkgs/by-name/mi/microsoft-identity-broker/package.nix"
+repository_root="https://packages.microsoft.com/ubuntu"
+package_path="prod/pool/main/m/microsoft-identity-broker"
 
-# Extract version from filenames like: microsoft-identity-broker_2.5.0-noble_amd64.deb
-latest_version=$(echo "$pool_listing" \
-    | grep -oP 'microsoft-identity-broker_\K[0-9]+\.[0-9]+\.[0-9]+' \
-    | sort -V \
-    | tail -n1)
+old_ubuntu_version=$(sed -nE 's/^[[:space:]]*ubuntuVersion = "([^"]+)";.*/\1/p' "$path")
+old_version=$(sed -nE 's/^[[:space:]]*version = "([^"]+)";.*/\1/p' "$path")
 
-if [[ -z "$latest_version" ]]; then
-    echo "Failed to find any versions" >&2
+# update-source-version cannot discover or update the Ubuntu repository version,
+# so inspect every published Ubuntu repository and update both fields together.
+mapfile -t ubuntu_versions < <(
+    curl -fsSL "$repository_root/" \
+        | sed -nE 's@.*href="\./?([0-9]+\.[0-9]+)/".*@\1@p' \
+        | sort -Vr
+)
+
+new_ubuntu_version=""
+new_version=""
+new_upstream_version=""
+
+for ubuntu_version in "${ubuntu_versions[@]}"; do
+    if ! package_index=$(curl -fsSL "$repository_root/$ubuntu_version/$package_path/" 2>/dev/null); then
+        continue
+    fi
+
+    while IFS= read -r candidate; do
+        candidate_upstream_version="${candidate%%-*}"
+        if [[ -z "$new_version" ]] || dpkg --compare-versions "$candidate_upstream_version" gt "$new_upstream_version"; then
+            new_ubuntu_version="$ubuntu_version"
+            new_version="$candidate"
+            new_upstream_version="$candidate_upstream_version"
+        fi
+    done < <(
+        printf '%s\n' "$package_index" \
+            | sed -nE 's@.*href="\./?microsoft-identity-broker_([^"]+)_amd64\.deb".*@\1@p'
+    )
+done
+
+if [[ -z "$new_ubuntu_version" || -z "$new_version" ]]; then
+    echo "Error: Could not resolve a Microsoft Identity Broker release" >&2
     exit 1
 fi
 
-update-source-version microsoft-identity-broker "$latest_version" --file="$(dirname "$0")/package.nix"
+if [[ "$old_ubuntu_version" == "$new_ubuntu_version" && "$old_version" == "$new_version" ]]; then
+    echo "Current Ubuntu $old_ubuntu_version package $old_version is up-to-date"
+    exit 0
+fi
+
+url="$repository_root/$new_ubuntu_version/$package_path/microsoft-identity-broker_${new_version}_amd64.deb"
+new_hash=$(nix store prefetch-file --json "$url" | jq -er .hash)
+
+echo "Updating microsoft-identity-broker: Ubuntu $old_ubuntu_version/$old_version -> Ubuntu $new_ubuntu_version/$new_version"
+
+sed -i \
+    -e "s|ubuntuVersion = \"$old_ubuntu_version\";|ubuntuVersion = \"$new_ubuntu_version\";|" \
+    -e "s|version = \"$old_version\";|version = \"$new_version\";|" \
+    -e "s|hash = \"sha256-[^\"]*\";|hash = \"$new_hash\";|" \
+    "$path"
+
+echo "Updated microsoft-identity-broker to Ubuntu $new_ubuntu_version package $new_version"
