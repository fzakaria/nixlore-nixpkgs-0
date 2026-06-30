From: "Taeer Bar-Yam" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] nixos/nominatim: long-form options
Date: Tue, 30 Jun 2026 07:52:36 +0000
Message-ID: <536923.patch.811ab91b75fc@nixpkgs.nixlore.dev>
In-Reply-To: <536923@nixpkgs.nixlore.dev>
References: <536923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536923/commits/811ab91b75fcdbcf89f94336f45020dc81af9c87
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ivan Mincik <ivan.mincik@gmail.com>
---
 nixos/modules/services/search/nominatim.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/search/nominatim.nix b/nixos/modules/services/search/nominatim.nix
index bff021ff025f..95a5df9ce10f 100644
--- a/nixos/modules/services/search/nominatim.nix
+++ b/nixos/modules/services/search/nominatim.nix
@@ -392,7 +392,7 @@ in
                   echo ">>> ${mapName}: No existing data found. Importing fresh map."
 
                   echo ">>> ${mapName}: Downloading the initial map (this can take some time)"
-                  curl --silent --show-error -L -o map.osm.pbf "${mapUrl}"
+                  curl --silent --show-error --location --output map.osm.pbf "${mapUrl}"
                   trap 'rm -rf map.osm.pbf' EXIT
 
                   echo ">>> ${mapName}: Importing the initial map (this can take a lot of time!)"
