From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] scala-cli: use SRI hashes in sources.json
Date: Fri, 14 Aug 2026 21:12:46 +0000
Message-ID: <552789.patch.3d0af17bec4a@nixpkgs.nixlore.dev>
In-Reply-To: <552789@nixpkgs.nixlore.dev>
References: <552789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552789/commits/3d0af17bec4aa6594e445e462b335b0c60e93c00
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Renames the sha256 key to hash and converts the values, matching current
nixpkgs style.

The fetched artifacts are unchanged, so the store path stays the same.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/sc/scala-cli/package.nix  | 2 +-
 pkgs/by-name/sc/scala-cli/sources.json | 6 +++---
 pkgs/by-name/sc/scala-cli/update.nix   | 6 +++---
 3 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/sc/scala-cli/package.nix b/pkgs/by-name/sc/scala-cli/package.nix
index 328185e77d2b..894d42f38580 100644
--- a/pkgs/by-name/sc/scala-cli/package.nix
+++ b/pkgs/by-name/sc/scala-cli/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation {
     in
     fetchurl {
       url = "https://github.com/Virtuslab/scala-cli/releases/download/v${version}/${asset.asset}";
-      sha256 = asset.sha256;
+      inherit (asset) hash;
     };
   unpackPhase = ''
     runHook preUnpack
diff --git a/pkgs/by-name/sc/scala-cli/sources.json b/pkgs/by-name/sc/scala-cli/sources.json
index 30008296d9fa..9ebfcfc5ef63 100644
--- a/pkgs/by-name/sc/scala-cli/sources.json
+++ b/pkgs/by-name/sc/scala-cli/sources.json
@@ -3,15 +3,15 @@
   "assets": {
     "aarch64-darwin": {
       "asset": "scala-cli-aarch64-apple-darwin.gz",
-      "sha256": "1n04im0mzzfik8dkjmg9gad6lnkch97ni7h4ana5fk3g41l2xhkz"
+      "hash": "sha256-f8IuaCBvTFeUVQSeaE+CbFpqmnrpVTkbmtH9X0GNBNg="
     },
     "aarch64-linux": {
       "asset": "scala-cli-aarch64-pc-linux.gz",
-      "sha256": "0q9r3024847cgy9y6gskjb4k24rran6zbvz327mcfwcx8dbp459d"
+      "hash": "sha256-LRVyV0OdccfqEePv9Y1VORMxyZJTP+OTf+wQRAQYOWE="
     },
     "x86_64-linux": {
       "asset": "scala-cli-x86_64-pc-linux.gz",
-      "sha256": "093rag4iwfdlhsgdl6dxc85y1lygvyrpdi353zl9qjjx62vlqdin"
+      "hash": "sha256-NjZMtzBdSpzoH2XEdrPfz9PgC2K9GdqehrQ5HslTeSQ="
     }
   }
 }
diff --git a/pkgs/by-name/sc/scala-cli/update.nix b/pkgs/by-name/sc/scala-cli/update.nix
index 6fad7c96e307..d7dfcfc69649 100644
--- a/pkgs/by-name/sc/scala-cli/update.nix
+++ b/pkgs/by-name/sc/scala-cli/update.nix
@@ -43,13 +43,13 @@ writeShellScript "${pname}-update-script" ''
     asset=$(jq ".assets.\"$platform\".asset" --raw-output < $sources_json)
     release_asset_url="https://github.com/Virtuslab/scala-cli/releases/download/v$latest_version/$asset"
 
-    asset_hash=$(nix-prefetch-url "$release_asset_url")
+    asset_hash=$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url "$release_asset_url")")
 
     asset_object=$(jq --compact-output --null-input \
       --arg asset "$asset" \
-      --arg sha256 "$asset_hash" \
+      --arg hash "$asset_hash" \
       --arg platform "$platform" \
-      '{asset: $asset, sha256: $sha256, platform: $platform}')
+      '{asset: $asset, hash: $hash, platform: $platform}')
     platform_assets+=($asset_object)
   done
 
