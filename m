From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nexusmods-app.updateScript: validate games.json
Date: Mon, 22 Dec 2025 18:35:58 +0000
Message-ID: <473384.patch.70be31d72cce@nixpkgs.nixlore.dev>
In-Reply-To: <473384@nixpkgs.nixlore.dev>
References: <473384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473384/commits/70be31d72cce51bd5f65badfc6cdee2d316ea207
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ensure the fetched file is valid JSON; it is possible for the Internet
Archive to return HTML during an outage.
---
 .../ne/nexusmods-app/update-games-json.sh      | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ne/nexusmods-app/update-games-json.sh b/pkgs/by-name/ne/nexusmods-app/update-games-json.sh
index 63a385b130ca..564cc980953d 100755
--- a/pkgs/by-name/ne/nexusmods-app/update-games-json.sh
+++ b/pkgs/by-name/ne/nexusmods-app/update-games-json.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#! nix-shell -i bash -p bash curl common-updater-scripts
+#! nix-shell -i bash -p bash curl common-updater-scripts jq
 
 set -eu -o pipefail
 
@@ -61,11 +61,21 @@ if [ "$current_url" = "$url" ]; then
 fi
 
 echo "Downloading and hashing games.json" >&2
-hash=$(
+prefetch_json=$(
   nix --extra-experimental-features nix-command \
-    hash convert --hash-algo sha256 --to sri \
-    "$(nix-prefetch-url "$url" --type sha256)"
+    store prefetch-file --json "$url"
 )
+file=$(jq -r .storePath <<<"$prefetch_json")
+hash=$(jq -r .hash <<<"$prefetch_json")
+
+# Extra sanity check, validate the JSON:
+if ! jq -e . "$file" >/dev/null; then
+  {
+    echo "Fetched file is not valid JSON (likely Internet Archive replay error):"
+    echo "$file"
+  } >&2
+  exit 1
+fi
 
 # `update-source-version` needs the package version,
 # even though we're updating the games.json source
