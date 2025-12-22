From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nexusmods-app.gamesJson: add brotli decompression
Date: Mon, 22 Dec 2025 18:35:59 +0000
Message-ID: <473384.patch.58ad051c34df@nixpkgs.nixlore.dev>
In-Reply-To: <473384@nixpkgs.nixlore.dev>
References: <473384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473384/commits/58ad051c34df34775a6bab5cacc3a54f04a5523b
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sometimes the Internet Archive forces Brotli compression (inconsistently).

Handle this in `postFetch`. Consider adding a `decompressBrotliHook` for
reuse in other fetchers.

Handle this in the update script by manually decompressing and rehashing.
---
 pkgs/by-name/ne/nexusmods-app/package.nix      | 11 +++++++++++
 .../ne/nexusmods-app/update-games-json.sh      | 18 +++++++++++++++++-
 2 files changed, 28 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
index 15f282dc61e9..921bcd3c8fcd 100644
--- a/pkgs/by-name/ne/nexusmods-app/package.nix
+++ b/pkgs/by-name/ne/nexusmods-app/package.nix
@@ -1,5 +1,6 @@
 {
   _7zz,
+  brotli,
   buildDotnetModule,
   callPackage,
   desktop-file-utils,
@@ -39,6 +40,16 @@ buildDotnetModule (finalAttrs: {
     name = "games.json";
     url = "https://web.archive.org/web/20251221212501id_/https://data.nexusmods.com/file/nexus-data/games.json";
     hash = "sha256-OVy6b/n6n2/TdzfHCWDOTw2yai87ieki21fEp1IGamY=";
+    # The Internet Archive sometimes forces brotli compression, handle this manually for hash consistency
+    nativeBuildInputs = [ brotli ];
+    downloadToTemp = true;
+    postFetch = ''
+      if brotli --test "$downloadedFile"; then
+        brotli --decompress "$downloadedFile" --output="$out"
+      else
+        mv "$downloadedFile" "$out"
+      fi
+    '';
   };
 
   enableParallelBuilding = false;
diff --git a/pkgs/by-name/ne/nexusmods-app/update-games-json.sh b/pkgs/by-name/ne/nexusmods-app/update-games-json.sh
index 564cc980953d..ad59e7379004 100755
--- a/pkgs/by-name/ne/nexusmods-app/update-games-json.sh
+++ b/pkgs/by-name/ne/nexusmods-app/update-games-json.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#! nix-shell -i bash -p bash curl common-updater-scripts jq
+#! nix-shell -i bash -p bash brotli curl common-updater-scripts jq
 
 set -eu -o pipefail
 
@@ -68,6 +68,22 @@ prefetch_json=$(
 file=$(jq -r .storePath <<<"$prefetch_json")
 hash=$(jq -r .hash <<<"$prefetch_json")
 
+# Handle possible Brotli compression
+if brotli --test "$file"; then
+  tmp=$(mktemp -t "games-json-xxxxxx")
+  trap 'rm -f "$tmp"' EXIT
+
+  echo "Decompressing games.json" >&2
+  brotli --decompress "$file" --output="$tmp"
+  file="$tmp"
+
+  echo "Rehashing decompressed file" >&2
+  hash=$(
+    nix --extra-experimental-features nix-command \
+      hash path --type sha256 --sri "$file"
+  )
+fi
+
 # Extra sanity check, validate the JSON:
 if ! jq -e . "$file" >/dev/null; then
   {
