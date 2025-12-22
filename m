From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nexusmods-app: handle Internet Archive outages and Brotli for `games.json`
Date: Mon, 22 Dec 2025 22:31:05 +0000
Message-ID: <473384.c3684416707@nixpkgs.nixlore.dev>
In-Reply-To: <473384@nixpkgs.nixlore.dev>
References: <473384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473384#issuecomment-3684416707
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After experimenting, it’s clear that using Internet Archive as a source for `games.json` is not reliable: the same timestamped URL can return different content, breaking fixed-output derivations. I'm closing this PR and will revert #473097.

For posterity, I re-implemented this PR locally using `im_` instead of `id_`, and still ended up running into issues:

Details
```patch
From 60bdd63fca2227eeec4850724a7c4f97429165f4 Mon Sep 17 00:00:00 2001
From: Matt Sturgeon <matt@sturgeon.me.uk>
Date: Mon, 22 Dec 2025 19:13:41 +0000
Subject: [PATCH 1/3] nexusmods-app: switch `games.json` to `im_`; manually
 normalise

`id_` (identity) requests the "raw" archived content with minimal
rewriting. This means we also get the original snapshot's encoding.

In theory, that's fine. But in practice, the Internet Archive often
redirects us to "equivalent" snapshots. While equivalent, they may have
different encoding.

Using `im_` does mean we get URL rewrites, which we need to manually
undo. Introduce a `gamesJson.normalise` script to do this. Ensure the
normalise script is also run in the update script.
---
 .../ne/nexusmods-app/normalise-games-json.nix | 28 +++++++++++++++++++
 pkgs/by-name/ne/nexusmods-app/package.nix     | 11 ++++++--
 .../ne/nexusmods-app/update-games-json.sh     | 28 +++++++++++++++----
 3 files changed, 59 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/by-name/ne/nexusmods-app/normalise-games-json.nix

diff --git a/pkgs/by-name/ne/nexusmods-app/normalise-games-json.nix b/pkgs/by-name/ne/nexusmods-app/normalise-games-json.nix
new file mode 100644
index 000000000000..81212aa8da47
--- /dev/null
+++ b/pkgs/by-name/ne/nexusmods-app/normalise-games-json.nix
@@ -0,0 +1,28 @@
+{
+  jq,
+  writeShellApplication,
+}:
+/**
+  This script is run as part of the games.json FOD to normalise the JSON format,
+  stabilise property order, and remove Internet Archive URL rewrites.
+*/
+writeShellApplication {
+  name = "normalise-games-json";
+  runtimeInputs = [ jq ];
+  text = ''
+    input="$1"
+    output="$2"
+
+    jq --compact-output '
+      walk(
+        if type == "object" then
+          with_entries(.)
+        elif type == "string" then
+          gsub("https://web.archive.org/web/[0-9]+/"; "")
+        else
+          .
+        end
+      )
+    ' "$input" > "$output"
+  '';
+}
diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
index 15f282dc61e9..ca5bd05396c0 100644
--- a/pkgs/by-name/ne/nexusmods-app/package.nix
+++ b/pkgs/by-name/ne/nexusmods-app/package.nix
@@ -35,10 +35,17 @@ buildDotnetModule (finalAttrs: {
 
   gameHashes = callPackage ./game-hashes { };
 
+  # NOTE: We intentionally use `im_` replay and `postFetch` normalization.
+  # See update-games-json.sh and normalise-games-json.nix for rationale.
   gamesJson = fetchurl {
     name = "games.json";
-    url = "https://web.archive.org/web/20251221212501id_/https://data.nexusmods.com/file/nexus-data/games.json";
-    hash = "sha256-OVy6b/n6n2/TdzfHCWDOTw2yai87ieki21fEp1IGamY=";
+    url = "https://web.archive.org/web/20251221212501im_/https://data.nexusmods.com/file/nexus-data/games.json";
+    hash = "sha256-BYrZDVg0hcry1mQRmor+zH8FDsa0EESeLmLBbevgDrg=";
+    downloadToTemp = true;
+    postFetch = ''
+      "$normalise"/bin/normalise-games-json "$downloadedFile" "$out"
+    '';
+    derivationArgs.normalise = callPackage ./normalise-games-json.nix { };
   };
 
   enableParallelBuilding = false;
diff --git a/pkgs/by-name/ne/nexusmods-app/update-games-json.sh b/pkgs/by-name/ne/nexusmods-app/update-games-json.sh
index 17e15cc452f8..07252db36b10 100755
--- a/pkgs/by-name/ne/nexusmods-app/update-games-json.sh
+++ b/pkgs/by-name/ne/nexusmods-app/update-games-json.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#! nix-shell -i bash -p bash curl common-updater-scripts
+#! nix-shell -i bash -p bash curl common-updater-scripts jq
 
 set -eu -o pipefail
 
@@ -34,9 +34,9 @@ cd "$dir"/../../../../
 echo "Fetching games.json Internet Archive URL" >&2
 url=$(curl "${curl_args[@]}")
 
-# Use raw replay mode to avoid rewritten links in the JSON content
+# Use "inline minimal" replay mode to avoid rewritten links in the JSON content
 url=$(
-  sed -E 's|^https://web\.archive\.org/web/([0-9]+)/|https://web.archive.org/web/\1id_/|' \
+  sed -E 's|^https://web\.archive\.org/web/([0-9]+)/|https://web.archive.org/web/\1im_/|' \
     <<<"$url"
 )
 
@@ -53,11 +53,27 @@ if [ "$current_url" = "$url" ]; then
   exit
 fi
 
-echo "Downloading and hashing games.json" >&2
+echo "Downloading games.json" >&2
+prefetch_json=$(
+  nix --extra-experimental-features nix-command \
+    store prefetch-file --json "$url"
+)
+
+file=$(jq -r .storePath <<<"$prefetch_json")
+
+echo "Building normalisation script" >&2
+normalise=$(nix-build --no-out-link --attr "$UPDATE_NIX_ATTR_PATH.gamesJson.normalise")
+export PATH="$normalise/bin:$PATH"
+
+echo "Normalising games.json" >&2
+normalised=$(mktemp -t games-XXXXXXXXXX.json)
+trap 'rm -rf "$normalised"' EXIT
+normalise-games-json "$file" "$normalised"
+
+echo "Hashing games.json" >&2
 hash=$(
   nix --extra-experimental-features nix-command \
-    hash convert --hash-algo sha256 --to sri \
-    "$(nix-prefetch-url "$url" --type sha256)"
+    hash path --type sha256 --sri "$normalised"
 )
 
 # `update-source-version` needs the package version,
-- 
2.51.2


From 49cbb4b90f3ac76f8216a979bb9d3ff7510e6153 Mon Sep 17 00:00:00 2001
From: Matt Sturgeon <matt@sturgeon.me.uk>
Date: Mon, 22 Dec 2025 16:14:25 +0000
Subject: [PATCH 2/3] nexusmods-app.updateScript: handle Internet Archive
 outage for games.json

The Internet Archive's replay endpoints occasionally return temporary
error pages (redirects to /sry). Detect this in the update script, to
avoid pinning an invalid url & hash.
---
 pkgs/by-name/ne/nexusmods-app/update-games-json.sh | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ne/nexusmods-app/update-games-json.sh b/pkgs/by-name/ne/nexusmods-app/update-games-json.sh
index 07252db36b10..e571d3a254eb 100755
--- a/pkgs/by-name/ne/nexusmods-app/update-games-json.sh
+++ b/pkgs/by-name/ne/nexusmods-app/update-games-json.sh
@@ -34,6 +34,13 @@ cd "$dir"/../../../../
 echo "Fetching games.json Internet Archive URL" >&2
 url=$(curl "${curl_args[@]}")
 
+# If the Internet Archive is having issues, they usually redirect to /sry
+# but return status '200 OK'. Check this to avoid a bad url+hash:
+if [[ "$url" = https://web.archive.org/sry* ]]; then
+    echo "Internet Archive temporarily unavailable (redirected to /sry)" >&2
+    exit 1
+fi
+
 # Use "inline minimal" replay mode to avoid rewritten links in the JSON content
 url=$(
   sed -E 's|^https://web\.archive\.org/web/([0-9]+)/|https://web.archive.org/web/\1im_/|' \
-- 
2.51.2


From b09a741b55ad13af4aeea65dc2622c98dc841c0a Mon Sep 17 00:00:00 2001
From: Matt Sturgeon <matt@sturgeon.me.uk>
Date: Mon, 22 Dec 2025 16:27:58 +0000
Subject: [PATCH 3/3] nexusmods-app.updateScript: validate games.json

Ensure the fetched file is valid JSON; it is possible for the Internet
Archive to return HTML during an outage.
---
 pkgs/by-name/ne/nexusmods-app/normalise-games-json.nix | 2 +-
 pkgs/by-name/ne/nexusmods-app/update-games-json.sh     | 9 ++++++++-
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nexusmods-app/normalise-games-json.nix b/pkgs/by-name/ne/nexusmods-app/normalise-games-json.nix
index 81212aa8da47..a246246d6128 100644
--- a/pkgs/by-name/ne/nexusmods-app/normalise-games-json.nix
+++ b/pkgs/by-name/ne/nexusmods-app/normalise-games-json.nix
@@ -13,7 +13,7 @@ writeShellApplication {
     input="$1"
     output="$2"
 
-    jq --compact-output '
+    jq --compact-output --exit-status '
       walk(
         if type == "object" then
           with_entries(.)
diff --git a/pkgs/by-name/ne/nexusmods-app/update-games-json.sh b/pkgs/by-name/ne/nexusmods-app/update-games-json.sh
index e571d3a254eb..efd58d74ce72 100755
--- a/pkgs/by-name/ne/nexusmods-app/update-games-json.sh
+++ b/pkgs/by-name/ne/nexusmods-app/update-games-json.sh
@@ -75,7 +75,14 @@ export PATH="$normalise/bin:$PATH"
 echo "Normalising games.json" >&2
 normalised=$(mktemp -t games-XXXXXXXXXX.json)
 trap 'rm -rf "$normalised"' EXIT
-normalise-games-json "$file" "$normalised"
+if ! normalise-games-json "$file" "$normalised"; then
+  {
+    echo "Fetched file is not valid JSON (likely Internet Archive replay error):"
+    echo "$file"
+  } >&2
+  exit 1
+fi
+
 
 echo "Hashing games.json" >&2
 hash=$(
-- 
2.51.2

```
Vendoring `games.json` is not the end of the world, so long as the subset of games we must vendor is reasonably small. If needed, we can look into patching the build to not use it, or asking upstream for a "--no-games-json" build flag.

### Possible solutions:

### 1. Find an Internet Archive alternative
* This would be ideal. A stable, timestamped, binary-identical host for the snapshot solves the reproducibility problem without vendoring.
* Any ideas?

### 2. Vendor a subset of `games.json`
* The previous stable and reproducible approach. The revert restores this.
* Downside: stale data
* Downside: may affect initial run if a game is missing.
* Upside: minimal infrastructure maintenance.

### 3. Use a fake/mock/stub for build & tests
* Upside: small file, reproducible.
* Downside: still needs updating if it uses real-world data
* Downside: may affect initial app startup.

### 4. Patch the build to not use `games.json`
* We briefly did this before vendoring `games.json`
* Makes builds reproducible and reduces Nix dependency size.
* Downside: many tests will fail, initial app startup may be slower.

I'd be great to get upstream feedback on 3 & 4.
