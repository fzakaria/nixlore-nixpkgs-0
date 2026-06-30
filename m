From: "Taeer Bar-Yam" <taeer@bar-yam.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] nixos/tests/nominatim: test importing / updating maps
Date: Tue, 30 Jun 2026 07:52:30 +0000
Message-ID: <536923.patch.f2d481349bce@nixpkgs.nixlore.dev>
In-Reply-To: <536923@nixpkgs.nixlore.dev>
References: <536923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536923/commits/f2d481349bce4d99a7a7864135c03ef1f71e192d
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nominatim.nix | 156 +++++++++++++++++++++++++++++++++++++-
 1 file changed, 152 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/nominatim.nix b/nixos/tests/nominatim.nix
index 4294d04fe880..318270639c16 100644
--- a/nixos/tests/nominatim.nix
+++ b/nixos/tests/nominatim.nix
@@ -3,14 +3,53 @@
 let
   # Andorra - the smallest dataset in Europe (3.1 MB)
   osmData = pkgs.fetchurl {
-    url = "https://web.archive.org/web/20250430211212/https://download.geofabrik.de/europe/andorra-latest.osm.pbf";
-    hash = "sha256-Ey+ipTOFUm80rxBteirPW5N4KxmUsg/pCE58E/2rcyE=";
+    url = "https://web.archive.org/web/20260512192410/https://download.geofabrik.de/europe/andorra-latest.osm.pbf";
+    hash = "sha256-WaHtCa0rM0Bt+Z5LgziK3+e2LoN4LNIHD/dM/ugrUZo=";
+  };
+
+  # I do not understand why 817 and 818 are necessary to create a new way id in
+  # the database. I would have expected 783 to do it, since it the osc file
+  # contains a <create> <way> entry, or 818 on its own. But neither work.  I
+  # don't know enough about nominatim to interrogate it further.
+  #
+  # I also don't understand how nominatim is able to update without entries
+  # 783-817 which should come after the "latest" snapshot we have.
+  osmReplicationOsc817 = pkgs.fetchurl {
+    url = "https://web.archive.org/web/20260630022039/http://download.geofabrik.de/europe/andorra-updates/000/004/817.osc.gz";
+    hash = "sha256-pJx4FUiLGAhG0au3odDyB4OKOcCLO99j935P49IYvhA=";
+  };
+  osmReplicationState817 = pkgs.fetchurl {
+    url = "https://web.archive.org/web/20260630021033/http://download.geofabrik.de/europe/andorra-updates/000/004/817.state.txt";
+    hash = "sha256-Nip2VmMLj3eXccFH7t8O1CvcJ1MGaVqwNo9AieDH830=";
+  };
+
+  osmReplicationOsc818 = pkgs.fetchurl {
+    url = "https://web.archive.org/web/20260630021137/http://download.geofabrik.de/europe/andorra-updates/000/004/818.osc.gz";
+    hash = "sha256-FVqIb2cjWt+SzTZD5uFJhDB4nBr19vXR0tvDVsmEPx8=";
+  };
+  osmReplicationState818 = pkgs.fetchurl {
+    url = "https://web.archive.org/web/20260630021306/http://download.geofabrik.de/europe/andorra-updates/000/004/818.state.txt";
+    hash = "sha256-jUWee+5iGVTuqwXMs7lVd4Sp0+4aGGHRFKa+GysYd1g=";
+  };
+
+  importanceData = pkgs.fetchurl {
+    url = "https://web.archive.org/web/20260630052740/https://nominatim.org/data/wikimedia-importance.sql.gz";
+    hash = "sha256-iVxdEnMKHVqA7aiifBLnwAqy8rUtLEwnXYtpX0rWR9M=";
+  };
+  secondaryImportanceData = pkgs.fetchurl {
+    url = "https://web.archive.org/web/20260630052803/https://nominatim.org/data/wikimedia-secondary-importance.sql.gz";
+    hash = "sha256-T4wCwGPWaO5ZGWQho787M9STDaJ0Bb/yg5+9QB2oNVk=";
+  };
+
+  lastWay = {
+    initial = "1510680045";
+    updated = "1529990579";
   };
 in
 {
   name = "nominatim";
   meta = {
-    maintainers = with lib.teams; geospatial.members ++ ngi.members;
+    maintainers = with lib.teams; geospatial.members ++ ngi.members ++ [ lib.maintainers.taeer ];
   };
 
   nodes = {
@@ -103,6 +142,68 @@ in
           };
         };
 
+        # Disable SSL
+        services.nginx.virtualHosts.nominatim = {
+          forceSSL = false;
+          enableACME = false;
+        };
+      };
+
+    nominatimUpdate =
+      { config, pkgs, ... }:
+      {
+        # needed for large importance data
+        # TODO: we could shrink this if we stub out a dummy importance file
+        virtualisation.diskSize = 15 * 1024;
+        environment.etc = {
+          "osm/importance-data/wikimedia-importance.sql.gz".source = importanceData;
+          "osm/importance-data/wikimedia-secondary-importance.sql.gz".source = secondaryImportanceData;
+
+          "osm/map/andorra-latest.osm.pbf".source = osmData;
+
+          "osm/replication/000/004/817.state.txt".source = osmReplicationState817;
+          "osm/replication/000/004/817.osc.gz".source = osmReplicationOsc817;
+
+          "osm/replication/000/004/818.state.txt".source = osmReplicationState818;
+          "osm/replication/000/004/818.osc.gz".source = osmReplicationOsc818;
+
+          "osm/replication/state.txt".source = osmReplicationState818;
+        };
+        services.nginx = {
+          enable = true;
+          virtualHosts.localhost = {
+            locations."/" = {
+              root = "/etc/osm/";
+              extraConfig = ''
+                autoindex on;
+              '';
+            };
+          };
+        };
+        # Nominatim
+        services.nominatim = {
+          enable = true;
+          hostName = "nominatim";
+          settings = {
+            NOMINATIM_IMPORT_STYLE = "admin";
+          };
+          ui.enable = false;
+          maps.andorra = {
+            mapUrl = "http://localhost/map/andorra-latest.osm.pbf";
+            replicationUrl = "http://localhost/replication";
+          };
+          updates = {
+            enable = true;
+            startAt = [ ];
+          };
+          importanceData = {
+            enable = true;
+            startAt = [ ];
+            url = "http://localhost/importance-data/wikimedia-importance.sql.gz";
+            secondaryUrl = "http://localhost/importance-data/wikimedia-secondary-importance.sql.gz";
+          };
+        };
+
         # Disable SSL
         services.nginx.virtualHosts.nominatim = {
           forceSSL = false;
@@ -116,7 +217,7 @@ in
     nominatim.start()
     nominatim.wait_for_unit("nominatim.service")
 
-    # Import OSM data
+    # Import OSM data directly
     nominatim.succeed("""
       cd /tmp
       sudo -u nominatim \
@@ -200,5 +301,52 @@ in
       curl --verbose "http://localhost/reverse?format=json" 2>&1 \
       | grep "Content-Type: application/json"
     """)
+    nominatim.shutdown()
+    api.shutdown()
+
+    nominatimUpdate.start()
+
+    # The service is Type=oneshot without RemainAfterExit=yes. Once it
+    # is finished it is no longer active and wait_for_unit will fail.
+    # When that happens we check if it actually failed.
+    try:
+        nominatimUpdate.wait_for_unit("nominatim-import-map-data.service")
+    except:
+        nominatimUpdate.fail("systemctl is-failed nominatim-import-map-data.service")
+    try:
+        nominatimUpdate.wait_for_unit("nominatim-import-importance-data.service")
+    except:
+        nominatimUpdate.fail("systemctl is-failed nominatim-import-importance-data.service")
+
+    # basic functionality
+    nominatimUpdate.succeed("sudo -u nominatim-api nominatim search --query Andorra")
+
+    # check importance data was installed and database tables created
+    nominatimUpdate.succeed("sudo -u nominatim psql -At -d nominatim -c '\\d' > tables")
+    nominatimUpdate.succeed("grep 'wikimedia_importance' tables")
+    nominatimUpdate.succeed("grep 'wikipedia_article' tables")
+    nominatimUpdate.succeed("grep 'wikipedia_redirect' tables")
+    nominatimUpdate.succeed("grep 'secondary_importance' tables")
+    nominatimUpdate.succeed("grep 'secondary_importance_rid_seq' tables")
+
+    # baseline last way check
+    nominatimUpdate.succeed("sudo -u nominatim psql -At -d nominatim -c 'select max(id) from planet_osm_ways;' > last_way")
+    nominatimUpdate.succeed("[ $(cat last_way) -eq ${lastWay.initial} ]")
+
+    # replicate / update
+    nominatimUpdate.start_job("nominatim-import-map-data.service")
+    try:
+        nominatimUpdate.wait_for_unit("nominatim-import-map-data.service")
+    except:
+        nominatimUpdate.fail("systemctl is-failed nominatim-import-map-data.service")
+
+    # check that we have in fact updated (last way changes frequently)
+    nominatimUpdate.succeed("sudo -u nominatim psql -At -d nominatim -c 'select max(id) from planet_osm_ways;' > last_way")
+    nominatimUpdate.succeed("[ $(cat last_way) -eq ${lastWay.updated} ]")
+
+    # test there are no warnings, i.e. missing importance data
+    # FIXME: this warns, even though importance data is properly installed
+    # nominatimUpdate.succeed("sudo -u nominatim nominatim admin --project-dir /var/lib/nominatim --check-database | tee db_check")
+    # nominatimUpdate.succeed("! cat db_check | grep -q WARNING")
   '';
 }
