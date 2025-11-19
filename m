From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] duckstation: fix update script for patched source
Date: Wed, 19 Nov 2025 02:47:38 +0000
Message-ID: <463068.patch.7913450449ca@nixpkgs.nixlore.dev>
In-Reply-To: <463068@nixpkgs.nixlore.dev>
References: <463068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463068/commits/7913450449cad091e630183f0355ce89822651d1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duckstation/package.nix  | 2 +-
 pkgs/by-name/du/duckstation/sources.json | 1 -
 pkgs/by-name/du/duckstation/update.sh    | 6 ++----
 3 files changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/du/duckstation/package.nix b/pkgs/by-name/du/duckstation/package.nix
index 447463c415e2..128f17b536b9 100644
--- a/pkgs/by-name/du/duckstation/package.nix
+++ b/pkgs/by-name/du/duckstation/package.nix
@@ -61,7 +61,7 @@ let
 
   linuxDrv = llvmPackages.stdenv.mkDerivation (finalAttrs: {
     pname = "duckstation";
-    version = pkgSources.duckstation.version;
+    version = "0.1-10091";
 
     src = fetchFromGitHub {
       owner = "stenzek";
diff --git a/pkgs/by-name/du/duckstation/sources.json b/pkgs/by-name/du/duckstation/sources.json
index efa22b6f81bf..dd0519677005 100644
--- a/pkgs/by-name/du/duckstation/sources.json
+++ b/pkgs/by-name/du/duckstation/sources.json
@@ -1,7 +1,6 @@
 {
   "duckstation": {
     "version": "0.1-10091",
-    "hash_linux": "sha256-mgrln6Z0kshFy/8QberfeXHWoSxxojvn53B/WYkobpQ=",
     "hash_darwin": "sha256-6bp3ksI3a3FYuGhP6y77AxTR1XOXyjmBuQNnWwU9Zoo="
   },
   "discord_rpc": {
diff --git a/pkgs/by-name/du/duckstation/update.sh b/pkgs/by-name/du/duckstation/update.sh
index 0e02fba855bb..770a3d7f697d 100755
--- a/pkgs/by-name/du/duckstation/update.sh
+++ b/pkgs/by-name/du/duckstation/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p coreutils nix curl jq
+#!nix-shell -i bash -p coreutils nix nix-update curl jq
 # shellcheck shell=bash
 
 set -euo pipefail
@@ -15,7 +15,7 @@ if [[ $old_version == "$new_version" ]]; then
 fi
 
 echo "Updating duckstation from $old_version -> $new_version"
-duckstation_linux_hash=$(nix --extra-experimental-features "nix-command flakes" flake prefetch github:stenzek/duckstation/"$new_version" --json | jq -r '.hash')
+nix-update --src-only --version "$new_version" duckstation
 duckstation_darwin_hash=$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url --type sha256 "https://github.com/stenzek/duckstation/releases/download/${new_version}/duckstation-mac-release.zip")")
 
 echo "Vendor library update..."
@@ -44,7 +44,6 @@ echo "Regenerating '""$location""/sources.json'"
 JSON=$(
   jq --null-input \
     --arg new_version "${new_version:1}" \
-    --arg duckstation_linux_hash "$duckstation_linux_hash" \
     --arg duckstation_darwin_hash "$duckstation_darwin_hash" \
     --arg discord_rpc_rev "$discord_rpc_rev" \
     --arg discord_rpc_hash "$discord_rpc_hash" \
@@ -55,7 +54,6 @@ JSON=$(
     --arg chtdb_hash "$chtdb_hash" \
     '{ "duckstation": {
              "version": $new_version,
-             "hash_linux": $duckstation_linux_hash,
              "hash_darwin": $duckstation_darwin_hash
            },
            "discord_rpc": {
