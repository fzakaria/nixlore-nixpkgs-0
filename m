From: "Taeer Bar-Yam" <taeer@bar-yam.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] nixos/nominatim: partially revert use /var/lib/nominatim subdirectories
Date: Tue, 30 Jun 2026 07:52:35 +0000
Message-ID: <536923.patch.d433f415b6ee@nixpkgs.nixlore.dev>
In-Reply-To: <536923@nixpkgs.nixlore.dev>
References: <536923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536923/commits/d433f415b6ee8753af782fa047f01a99e80d94e8
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as it turns out, nominatim requires those files to be in the project
directory, not the current directory. as far as I know, there is no
other way to specify them
---
 nixos/modules/services/search/nominatim.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/search/nominatim.nix b/nixos/modules/services/search/nominatim.nix
index 468f8e82f052..bff021ff025f 100644
--- a/nixos/modules/services/search/nominatim.nix
+++ b/nixos/modules/services/search/nominatim.nix
@@ -473,16 +473,11 @@ in
           ''}
 
           (flock -n 9 || ( echo "failed to acquire lock" && exit 1 ) # Don't try to update map data and importance files at the same time
-
-            mkdir -p "$STATE_DIRECTORY/import-importance-data"
-
-            trap 'rm -rf $STATE_DIRECTORY/import-importance-data/*' EXIT
-
-            cd "$STATE_DIRECTORY/import-importance-data"
+            trap 'rm -rf "$STATE_DIRECTORY/wikimedia-importance.sql.gz" "$STATE_DIRECTORY/secondary_importance.sql.gz"' EXIT
 
             echo ">>> downloading wikimedia importance files"
-            curl --silent -L -A "Wget/1.21.2" ${cfg.importanceData.url} -o "wikimedia-importance.sql.gz"
-            curl --silent -L -A "Wget/1.21.2" ${cfg.importanceData.secondaryUrl} -o "secondary_importance.sql.gz"
+            curl --silent -L -A "Wget/1.21.2" ${cfg.importanceData.url} -o "$STATE_DIRECTORY/wikimedia-importance.sql.gz"
+            curl --silent -L -A "Wget/1.21.2" ${cfg.importanceData.secondaryUrl} -o "$STATE_DIRECTORY/secondary_importance.sql.gz"
 
             echo ">>> Refresh data"
             nominatim refresh --wiki-data --secondary-importance --importance --project-dir "$STATE_DIRECTORY"
