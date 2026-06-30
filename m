From: "Taeer Bar-Yam" <taeer@bar-yam.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] nixos/nominatim: use /var/lib/nominatim subdirectories
Date: Tue, 30 Jun 2026 07:52:32 +0000
Message-ID: <536923.patch.6c499ec9d335@nixpkgs.nixlore.dev>
In-Reply-To: <536923@nixpkgs.nixlore.dev>
References: <536923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536923/commits/6c499ec9d335dc888f4b2b0dd20aa80cab6878cd
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ivan Mincik <ivan.mincik@gmail.com>

this is to keep the top level /var/lib/nominatim less cluttered and make
it more clear what the files are for
---
 nixos/modules/services/search/nominatim.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/search/nominatim.nix b/nixos/modules/services/search/nominatim.nix
index 1691b4c6dec3..e6f9d46e0877 100644
--- a/nixos/modules/services/search/nominatim.nix
+++ b/nixos/modules/services/search/nominatim.nix
@@ -380,8 +380,8 @@ in
               }:
               lib.optionalString enable ''
                 cd "$STATE_DIRECTORY"
-                mkdir -p "${mapName}"
-                cd "${mapName}"
+                mkdir -p "import-map-data/${mapName}"
+                cd "import-map-data/${mapName}"
                 export NOMINATIM_REPLICATION_URL="${replicationUrl}"
 
                 if [[ ! -f ./initial-setup-done ]]; then
@@ -459,9 +459,12 @@ in
 
           (flock -n 9 || ( echo "failed to acquire lock" && exit 1 ) # Don't try to update map data and importance files at the same time
 
+            mkdir -p "$STATE_DIRECTORY/import-importance-data"
+            cd "$STATE_DIRECTORY/import-importance-data"
+
             echo ">>> downloading wikimedia importance files"
-            curl --silent -L -A "Wget/1.21.2" ${cfg.importanceData.url} -o "$STATE_DIRECTORY/wikimedia-importance.sql.gz"
-            curl --silent -L -A "Wget/1.21.2" ${cfg.importanceData.secondaryUrl} -o "$STATE_DIRECTORY/secondary_importance.sql.gz"
+            curl --silent -L -A "Wget/1.21.2" ${cfg.importanceData.url} -o "wikimedia-importance.sql.gz"
+            curl --silent -L -A "Wget/1.21.2" ${cfg.importanceData.secondaryUrl} -o "secondary_importance.sql.gz"
 
             echo ">>> Refresh data"
             nominatim refresh --wiki-data --secondary-importance --importance --project-dir "$STATE_DIRECTORY"
