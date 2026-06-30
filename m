From: "Taeer Bar-Yam" <taeer@bar-yam.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] nixos/nominatim: clean up on crash
Date: Tue, 30 Jun 2026 07:52:33 +0000
Message-ID: <536923.patch.99fd5e5d3f17@nixpkgs.nixlore.dev>
In-Reply-To: <536923@nixpkgs.nixlore.dev>
References: <536923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536923/commits/99fd5e5d3f17894d5ed532016661477d08b28f3b
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ivan Mincik <ivan.mincik@gmail.com>
---
 nixos/modules/services/search/nominatim.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/search/nominatim.nix b/nixos/modules/services/search/nominatim.nix
index e6f9d46e0877..085c18d291f7 100644
--- a/nixos/modules/services/search/nominatim.nix
+++ b/nixos/modules/services/search/nominatim.nix
@@ -389,10 +389,14 @@ in
 
                   echo ">>> ${mapName}: Downloading the initial map (this can take some time)"
                   curl --silent --show-error -L -o map.osm.pbf "${mapUrl}"
+                  trap 'rm -rf map.osm.pbf' EXIT
 
                   echo ">>> ${mapName}: Importing the initial map (this can take a lot of time!)"
                   nominatim import --continue import-from-file --project-dir "$STATE_DIRECTORY" --osm-file map.osm.pbf
+
                   rm map.osm.pbf
+                  trap - EXIT
+
                   nominatim replication --verbose --project-dir "$STATE_DIRECTORY" --init
 
                   touch ./initial-setup-done
@@ -460,6 +464,9 @@ in
           (flock -n 9 || ( echo "failed to acquire lock" && exit 1 ) # Don't try to update map data and importance files at the same time
 
             mkdir -p "$STATE_DIRECTORY/import-importance-data"
+
+            trap 'rm -rf $STATE_DIRECTORY/import-importance-data/*' EXIT
+
             cd "$STATE_DIRECTORY/import-importance-data"
 
             echo ">>> downloading wikimedia importance files"
@@ -469,9 +476,6 @@ in
             echo ">>> Refresh data"
             nominatim refresh --wiki-data --secondary-importance --importance --project-dir "$STATE_DIRECTORY"
 
-            rm "$STATE_DIRECTORY/wikimedia-importance.sql.gz"
-            rm "$STATE_DIRECTORY/secondary_importance.sql.gz"
-
           ) 9>"$STATE_DIRECTORY/update-lock"
         '';
         path = [
