From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] geoserver: 2.28.4 -> 3.0.0
Date: Tue, 21 Jul 2026 09:27:58 +0000
Message-ID: <544111.patch.3156aa7bd579@nixpkgs.nixlore.dev>
In-Reply-To: <544111@nixpkgs.nixlore.dev>
References: <544111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544111/commits/3156aa7bd5794205c93ca22b98696d54d1663955
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md     |   2 +
 pkgs/by-name/ge/geoserver/extensions.nix | 219 ++++++++++-------------
 pkgs/by-name/ge/geoserver/package.nix    |   4 +-
 3 files changed, 98 insertions(+), 127 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 9c361ab716fa..ad11ae7c4a3b 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -324,6 +324,8 @@
 
 - `electrs` has been updated to 0.12.0 introducing new index format which requires reindexing! It also uses new bitcoind REST API endpoints (bitcoind>=31). See upstream changelog for details: [0.12.0](https://github.com/romanz/electrs/releases/tag/v0.12.0).
 
+- `geoserver` has been updated to 3.0. The `h2` plugin is not compatible with this version and has been removed.
+
 - `qlcplus` has been updated to 5.2.2 and now uses its new Qt 6 based interface.
 
 ## Other Notable Changes {#sec-nixpkgs-release-26.11-notable-changes}
diff --git a/pkgs/by-name/ge/geoserver/extensions.nix b/pkgs/by-name/ge/geoserver/extensions.nix
index af55aa9b5123..152ef64b3e1d 100644
--- a/pkgs/by-name/ge/geoserver/extensions.nix
+++ b/pkgs/by-name/ge/geoserver/extensions.nix
@@ -42,159 +42,128 @@ in
 {
   app-schema = mkGeoserverExtension {
     name = "app-schema";
-    version = "2.28.4"; # app-schema
-    hash = "sha256-qgzJP8m3CnkZHlM3Wmix9wl8M0G9m8DTJZ8HcBJx/aw="; # app-schema
+    version = "3.0.0"; # app-schema
+    hash = "sha256-dnby18mrcbgP8pglFiW+bAhuBMMCl8ERZUejHgxAb9c="; # app-schema
   };
 
   authkey = mkGeoserverExtension {
     name = "authkey";
-    version = "2.28.4"; # authkey
-    hash = "sha256-UDRVVPGqhCwen/irMz8YUbv01PQ4oRFJgELtzvJ6WGk="; # authkey
+    version = "3.0.0"; # authkey
+    hash = "sha256-Sc2gctLyc+6vJyRzzp/f7h2ELdITnzlOicZHkwFPQ74="; # authkey
   };
 
   cas = mkGeoserverExtension {
     name = "cas";
-    version = "2.28.4"; # cas
-    hash = "sha256-g0BqPXtRoIYfLps6cFCg/+DBYOZpQX/bolJcwGuCTaI="; # cas
+    version = "3.0.0"; # cas
+    hash = "sha256-U+bz8lIpj7cJKcnolUvA4leWtxU3MTSu/QRvSTVANZY="; # cas
   };
 
   charts = mkGeoserverExtension {
     name = "charts";
-    version = "2.28.4"; # charts
-    hash = "sha256-vhFVGX64M+5NfHYBNj1yMadZ2bKLwemURjwd6jp2HPM="; # charts
+    version = "3.0.0"; # charts
+    hash = "sha256-LA/3uWAYOwFXTrjvflOlkGkYn1lObuY15ngjLVXwFlk="; # charts
   };
 
   control-flow = mkGeoserverExtension {
     name = "control-flow";
-    version = "2.28.4"; # control-flow
-    hash = "sha256-FJj8g145s1qOoym+5SQymcSzH8bTzthUg5dWIR7ZGPU="; # control-flow
+    version = "3.0.0"; # control-flow
+    hash = "sha256-S6EV4HbCxWruNCQSoCFqNT1LlueMeh1/YmlbfHLRKxU="; # control-flow
   };
 
   css = mkGeoserverExtension {
     name = "css";
-    version = "2.28.4"; # css
-    hash = "sha256-9BYc4j1fk5hTT4jKdHReaoSg7bWjxmyUrOdwMospiiM="; # css
+    version = "3.0.0"; # css
+    hash = "sha256-bISJcDQMd9a15uST+IdrpTiJD+5uG+rCWAnyVGA996c="; # css
   };
 
   csw = mkGeoserverExtension {
     name = "csw";
-    version = "2.28.4"; # csw
-    hash = "sha256-/+IQO/X26cMz5+aOtMDJ23ovjnmOOATSgRNs40bzM0I="; # csw
+    version = "3.0.0"; # csw
+    hash = "sha256-gLc64xbYzeF6A2Tmce2SvMMMBzyjE7cnjS3Kx5A96hs="; # csw
   };
 
   csw-iso = mkGeoserverExtension {
     name = "csw-iso";
-    version = "2.28.4"; # csw-iso
-    hash = "sha256-kmUH2g18/PXBTl2cUzs2q1fzSn6BllikvatRgNlxRtc="; # csw-iso
+    version = "3.0.0"; # csw-iso
+    hash = "sha256-mtkQUpzvNFX3sdiz3JX3qnwzKA7WdoR+y3Ukzd0LkuE="; # csw-iso
   };
 
   db2 = mkGeoserverExtension {
     name = "db2";
-    version = "2.28.4"; # db2
-    hash = "sha256-4xeE1Y6PXqlt7LCz5s86+Uj6JMV2HqrmJpIAR6pnQhk="; # db2
+    version = "3.0.0"; # db2
+    hash = "sha256-zAXNvn5wXbY7LbPPV43BSWG5oPgyYtjRwgJB90brkaw="; # db2
   };
 
   # Needs wps extension.
   dxf = mkGeoserverExtension {
     name = "dxf";
-    version = "2.28.4"; # dxf
-    hash = "sha256-lfvvlennN7Ig0sV2ujAi3KpLmgqFSf1Y5m6pcpSc2wY="; # dxf
+    version = "3.0.0"; # dxf
+    hash = "sha256-YzZihHDKDyFIbzcLHlxmRNJIgdsbuVLcedN3lfWH1dc="; # dxf
   };
 
   excel = mkGeoserverExtension {
     name = "excel";
-    version = "2.28.4"; # excel
-    hash = "sha256-VSh9rNAnJzbfEYKELY1BRcoHRtifk3J0D08ZnF5+kTc="; # excel
+    version = "3.0.0"; # excel
+    hash = "sha256-NCU8j7muqU48Q1a4GmUYuspvTJWaPc0y8Q6grFeJ0aQ="; # excel
   };
 
   feature-pregeneralized = mkGeoserverExtension {
     name = "feature-pregeneralized";
-    version = "2.28.4"; # feature-pregeneralized
-    hash = "sha256-ZY7Qr3faGZOFg7zX4JFJ+FdSIhXQ1ROulcPRmGRGyAI="; # feature-pregeneralized
+    version = "3.0.0"; # feature-pregeneralized
+    hash = "sha256-95dspATAdwTdAn2wYL7jGH6fPxOKiFK/HR+ikRDg5/w="; # feature-pregeneralized
   };
 
   # Note: The extension name ("gdal") clashes with pkgs.gdal.
   gdal = mkGeoserverExtension {
     name = "gdal";
-    version = "2.28.4"; # gdal
+    version = "3.0.0"; # gdal
     buildInputs = [ pkgs.gdal ];
-    hash = "sha256-7GT6XfpDjCX+TYprg4Y59UshSYa0tACIFQrtPW8vrFM="; # gdal
+    hash = "sha256-D4tpyiXtH9f/ZteRxaUUMPCsHycmf/pjKThfgQIwiSs="; # gdal
   };
 
-  # Throws "java.io.FileNotFoundException: URL [jar:file:/nix/store/.../WEB-INF/lib/gs-geofence-server-2.24.1.jar!/geofence-default-override.properties] cannot be resolved to absolute file path because it does not reside in the file system: jar:file:/nix/store/.../WEB-INF/lib/gs-geofence-server-2.24.1.jar!/geofence-default-override.properties" but seems to work out of the box.
-  #geofence = mkGeoserverExtension {
-  #  name = "geofence";
-  #  version = "2.28.4"; # geofence
-  #  hash = "sha256-620nYoPkM1GitY221F/uN9Ts8D9h7DBvXf9DAxoUGBY="; # geofence
-  #};
-
-  #geofence-server-h2 = mkGeoserverExtension {
-  #  name = "geofence-server-h2";
-  #  version = "2.28.4"; # geofence-server
-  #  hash = "sha256-KL4VTHZ3/kfCBkvAKgCmXs+TVa2Z4Zb+UphRyVnZI2I="; # geofence-server-h2
-  #};
-
-  #geofence-server-postgres = mkGeoserverExtension {
-  #  name = "geofence-server-postgres";
-  #  version = "2.28.4"; # geofence-server
-  #  hash = "sha256-7EVrhV6vbglGd15K81Ypygu+1tEYtZOy9wsERBu4sNM="; # geofence-server-postgres
-  #};
-
-  #geofence-wps = mkGeoserverExtension {
-  #  name = "geofence-wps";
-  #  version = "2.28.4"; # geofence-wps
-  #  hash = "sha256-7yVXODL1Fx0KM4BSeHCa4Fw/+xE7j9LJtdpVLeWPOI8="; # geofence-wps
-  #};
-
   geopkg-output = mkGeoserverExtension {
     name = "geopkg-output";
-    version = "2.28.4"; # geopkg-output
-    hash = "sha256-2CbA5opqZwwKBcM87nbY9e/i67vs70SShW08Fpryy8o="; # geopkg-output
+    version = "3.0.0"; # geopkg-output
+    hash = "sha256-EQKVfu6/6vNmseLiUAIhtNW6FA/0Pi9nSRlaa7aNHig="; # geopkg-output
   };
 
   grib = mkGeoserverExtension {
     name = "grib";
-    version = "2.28.4"; # grib
-    hash = "sha256-apCBtt1SOB8rimpUDny6KOjxzwMjCk+E3vdpv336iJE="; # grib
+    version = "3.0.0"; # grib
+    hash = "sha256-6SMO5fyNQvOwukqqw0TqW1utSuCcj/Vq1jX9GkVAxl4="; # grib
     buildInputs = [ netcdf ];
   };
 
   gwc-s3 = mkGeoserverExtension {
     name = "gwc-s3";
-    version = "2.28.4"; # gwc-s3
-    hash = "sha256-Jy3/EFNJym61st2LAysgRKsS2KBTFhkFSZc6WouO3LA="; # gwc-s3
-  };
-
-  h2 = mkGeoserverExtension {
-    name = "h2";
-    version = "2.28.4"; # h2
-    hash = "sha256-tqchE8kkyo35rL9ESs/TD8n9CWAaWiWqe3wxKXt3Ut4="; # h2
+    version = "3.0.0"; # gwc-s3
+    hash = "sha256-YATqbj8cfafLXe8EdBti4qQP1ZLgL+VbeloUGjGwR7c="; # gwc-s3
   };
 
   iau = mkGeoserverExtension {
     name = "iau";
-    version = "2.28.4"; # iau
-    hash = "sha256-yorqFxLh9PWoC0j4WXwXs5uK1sy2gV9S1vS36ebKBIc="; # iau
+    version = "3.0.0"; # iau
+    hash = "sha256-pkzbQJTrcjKUKDQz0Jp0RWXg0ousqsPPbJYeoFKOups="; # iau
   };
 
   importer = mkGeoserverExtension {
     name = "importer";
-    version = "2.28.4"; # importer
-    hash = "sha256-XGCVD/CUZjiPCzLyHec7na+fNARkBvnfR1+GbCdogXQ="; # importer
+    version = "3.0.0"; # importer
+    hash = "sha256-BYYrGCFwxuss4fsRBDTaTCimmykIq3lCfr0RiiBAw2A="; # importer
   };
 
   inspire = mkGeoserverExtension {
     name = "inspire";
-    version = "2.28.4"; # inspire
-    hash = "sha256-/9juMAOOCycPeJcuB9a3DMIC8xzN1WjrzEi951utodg="; # inspire
+    version = "3.0.0"; # inspire
+    hash = "sha256-3U0DHrk0YAUluohQAUKPPUaz9oYiKQQGh0gZs4Xnh8A="; # inspire
   };
 
   # Needs Kakadu plugin from
   # https://github.com/geosolutions-it/imageio-ext
   #jp2k = mkGeoserverExtension {
   #  name = "jp2k";
-  #  version = "2.28.4"; # jp2k
-  #  hash = "sha256-IfGThXCIEkmoTlA3EdIWekFDGBw3K+yqO49RZFDfAeQ="; # jp2k
+  #  version = "3.0.0"; # jp2k
+  #  hash = "sha256-tQesDwFgdPF8bVFOXkMqxURIwtak+vyNCQcKgfD0F3s="; # jp2k
   #};
 
   # Throws "java.lang.UnsatisfiedLinkError: 'void org.libjpegturbo.turbojpeg.TJDecompressor.init()'"
@@ -202,174 +171,174 @@ in
   # NOTE: When re-enabling this, RE-ENABLE THE CORRESPONDING TEST, TOO! (See tests/geoserver.nix)
   #libjpeg-turbo = mkGeoserverExtension {
   #  name = "libjpeg-turbo";
-  #  version = "2.28.4"; # libjpeg-turbo
-  #  hash = "sha256-05aP0WypGM0dz/OXM/1paYgmmwGGcU7j34kYdJIlL0U="; # libjpeg-turbo
+  #  version = "3.0.0"; # libjpeg-turbo
+  #  hash = "sha256-ckcyiZG2aoqwXGuNMF6pmi2ZjGjY8r851OOB4nQtvIo="; # libjpeg-turbo
   #  buildInputs = [ libjpeg.out ];
   #};
 
   mapml = mkGeoserverExtension {
     name = "mapml";
-    version = "2.28.4"; # mapml
-    hash = "sha256-fZVPUqUlNx2xvh9qEJgIX+rfvT2ZeLjb8SgTEdYC4FI="; # mapml
+    version = "3.0.0"; # mapml
+    hash = "sha256-QKl1S0+w1Do12fbe1H1zw5PZnAbRNZ7Di83uCJLwO4I="; # mapml
   };
 
   mbstyle = mkGeoserverExtension {
     name = "mbstyle";
-    version = "2.28.4"; # mbstyle
-    hash = "sha256-OHEJ5u1r4KcikluRjah1S137IjbDDtGtVQQbqczjoco="; # mbstyle
+    version = "3.0.0"; # mbstyle
+    hash = "sha256-bIbJ1eAYvR6FdtTk6vvQi22BFuv4qxiT2VDZbt1c00E="; # mbstyle
   };
 
   metadata = mkGeoserverExtension {
     name = "metadata";
-    version = "2.28.4"; # metadata
-    hash = "sha256-pL1Xti6+TUPN0ujpJjGRt26q3ItEKQa37loNpmQvwVs="; # metadata
+    version = "3.0.0"; # metadata
+    hash = "sha256-OFP+q8LznAP0qhK2PTFCxcEQjXaQgX0bWOYh3R6V2Xo="; # metadata
   };
 
   mongodb = mkGeoserverExtension {
     name = "mongodb";
-    version = "2.28.4"; # mongodb
-    hash = "sha256-XwQAKp6XZH3W4qsNjhmA73hf6SjINz9/SOPwb2wGdcU="; # mongodb
+    version = "3.0.0"; # mongodb
+    hash = "sha256-9ad03z2cPsLBKZUwGgHrKaiTvwEtCxKyor5im6H6eBU="; # mongodb
   };
 
   monitor = mkGeoserverExtension {
     name = "monitor";
-    version = "2.28.4"; # monitor
-    hash = "sha256-JhmsDRoHGbTBCKxKqlxdpmn2WGC/aQnyeuWLs1u0xFE="; # monitor
+    version = "3.0.0"; # monitor
+    hash = "sha256-KLb983PxIGuKXq+glG9f71mYiUk5pshuF5C6eCZUuCU="; # monitor
   };
 
   mysql = mkGeoserverExtension {
     name = "mysql";
-    version = "2.28.4"; # mysql
-    hash = "sha256-f8xdJ2WVYQV+HG5U2J/1vKBAFo5srFWSPXVAyRUt8kE="; # mysql
+    version = "3.0.0"; # mysql
+    hash = "sha256-CH4OOafHV8B92yLuwv85Te8Vg8vCgz+KUHzSrS+nDD0="; # mysql
   };
 
   netcdf = mkGeoserverExtension {
     name = "netcdf";
-    version = "2.28.4"; # netcdf
-    hash = "sha256-wU5MkTYgxxOgBBybbbeHtT2Rj1CoTFBTjGzyLPlPT7A="; # netcdf
+    version = "3.0.0"; # netcdf
+    hash = "sha256-kftON+b5q5WuoVYa5haxkgm5fwvpCbMIiaYPm1GphLE="; # netcdf
     buildInputs = [ netcdf ];
   };
 
   netcdf-out = mkGeoserverExtension {
     name = "netcdf-out";
-    version = "2.28.4"; # netcdf-out
-    hash = "sha256-0RIRTDtTUEj9OUDpAD1LbCY1iGCbXAKbgmH7ZkNHWhM="; # netcdf-out
+    version = "3.0.0"; # netcdf-out
+    hash = "sha256-FmJHU+F4AB5idhexF1j3I24Apx6HBviJ7pUW7nkdzGY="; # netcdf-out
     buildInputs = [ netcdf ];
   };
 
   ogr-wfs = mkGeoserverExtension {
     name = "ogr-wfs";
-    version = "2.28.4"; # ogr-wfs
+    version = "3.0.0"; # ogr-wfs
     buildInputs = [ pkgs.gdal ];
-    hash = "sha256-UAsTKEMVlYTrCpbs8++Kxdn0w6ejzMiPrT7S2NlMNxc="; # ogr-wfs
+    hash = "sha256-o7RD99jbtktLtcujYPO2nILPTOmsjF+ZVgHeyJmmgSw="; # ogr-wfs
   };
 
   # Needs ogr-wfs extension.
   ogr-wps = mkGeoserverExtension {
     name = "ogr-wps";
-    version = "2.28.4"; # ogr-wps
+    version = "3.0.0"; # ogr-wps
     # buildInputs = [ pkgs.gdal ];
-    hash = "sha256-sjV0YwR21GQYt4YuDIE2H+5UQ2qRmP7tWVyOXNuLkSM="; # ogr-wps
+    hash = "sha256-tIxYBCVkx2IlOYTUEAln6FgxBTXwuw7XEEl8wqE+OF8="; # ogr-wps
   };
 
   oracle = mkGeoserverExtension {
     name = "oracle";
-    version = "2.28.4"; # oracle
-    hash = "sha256-xiIPgpWCDycE6rTW49QnB/7rHbns1GJhWCdIfMEBuXE="; # oracle
+    version = "3.0.0"; # oracle
+    hash = "sha256-CcBeaFU42WG+YzfGl/6aQji4D66H6FdjmkSHGFK2Hn0="; # oracle
   };
 
   params-extractor = mkGeoserverExtension {
     name = "params-extractor";
-    version = "2.28.4"; # params-extractor
-    hash = "sha256-/AOjfsA58btiOBv4zvF4jdLt2lE5GPDKUKzNZyX8fI0="; # params-extractor
+    version = "3.0.0"; # params-extractor
+    hash = "sha256-qtRu7CBmZWFTBrkOeQFC/fGAaJNhW0MUZUayqPw8PBE="; # params-extractor
   };
 
   printing = mkGeoserverExtension {
     name = "printing";
-    version = "2.28.4"; # printing
-    hash = "sha256-smytiUVPKq31YyWE/xLwiGPLQ6DxScj2gHjMbgKCjMc="; # printing
+    version = "3.0.0"; # printing
+    hash = "sha256-hRhOclptkTv/RB44UQ8v2h9RtdD65dYmQvT6Eia5Ars="; # printing
   };
 
   pyramid = mkGeoserverExtension {
     name = "pyramid";
-    version = "2.28.4"; # pyramid
-    hash = "sha256-xfOzBm5eTbzfRRiMQ63i29GW91IxWKIotrSUa6BgD5M="; # pyramid
+    version = "3.0.0"; # pyramid
+    hash = "sha256-pkuTzANjQyS8l328Cn83yheJBi5KcVgizVpvxkxu5To="; # pyramid
   };
 
   querylayer = mkGeoserverExtension {
     name = "querylayer";
-    version = "2.28.4"; # querylayer
-    hash = "sha256-WyLyUoLfv8JIKBqjphcXgWBbtkJEB3ig4cyY158lRQk="; # querylayer
+    version = "3.0.0"; # querylayer
+    hash = "sha256-uIX7x56O4pmjCmsK5SHL9ucD/7OYAAew0xhuemxHym4="; # querylayer
   };
 
   sldservice = mkGeoserverExtension {
     name = "sldservice";
-    version = "2.28.4"; # sldservice
-    hash = "sha256-DsN9tKZshcsz6/IsPA0l757YtmsakBi/NbgEUwnfafs="; # sldservice
+    version = "3.0.0"; # sldservice
+    hash = "sha256-vYgl3vqv5jxuNT7OJLAxw7D2LiQdreBPs7IW6X8hJEU="; # sldservice
   };
 
   sqlserver = mkGeoserverExtension {
     name = "sqlserver";
-    version = "2.28.4"; # sqlserver
-    hash = "sha256-MBMU4pJKgS3qra9pli8SAnOtIiDU2zD0sXJaKXlr0+A="; # sqlserver
+    version = "3.0.0"; # sqlserver
+    hash = "sha256-NPaprYtCQGanNCWlLHypmmNPAhYutq6orm/awJDRPqY="; # sqlserver
   };
 
   vectortiles = mkGeoserverExtension {
     name = "vectortiles";
-    version = "2.28.4"; # vectortiles
-    hash = "sha256-6E3lwH573lTSMYtQ00b3fVtJYSsIFETwT7JAZHI6ubQ="; # vectortiles
+    version = "3.0.0"; # vectortiles
+    hash = "sha256-UWCQG1IKCKI1V0u8BR2duV2H0Oo7TpPBAbSjXmfKNwo="; # vectortiles
   };
 
   wcs2_0-eo = mkGeoserverExtension {
     name = "wcs2_0-eo";
-    version = "2.28.4"; # wcs2_0-eo
-    hash = "sha256-w30lrzli6++7NDu59QsRFxyIQBMSV7M5BeTqGSJmw18="; # wcs2_0-eo
+    version = "3.0.0"; # wcs2_0-eo
+    hash = "sha256-ATH0taOpIOwIfncjavQtyMf2dxqxTe8SbSbLT5WlfOk="; # wcs2_0-eo
   };
 
   web-resource = mkGeoserverExtension {
     name = "web-resource";
-    version = "2.28.4"; # web-resource
-    hash = "sha256-GH0foPjbBcKOXahqgPv+02Jex3ZE5XKmeWNDew0DKF4="; # web-resource
+    version = "3.0.0"; # web-resource
+    hash = "sha256-jC1g/ZzdxdQBwKWDzctpIM+Ke6V3ZjGvGdBX0td4Rqc="; # web-resource
   };
 
   wmts-multi-dimensional = mkGeoserverExtension {
     name = "wmts-multi-dimensional";
-    version = "2.28.4"; # wmts-multi-dimensional
-    hash = "sha256-gi8qwwKG9K1l4AJ05vDGykxCmd42oSFSZtwhDwDI8m0="; # wmts-multi-dimensional
+    version = "3.0.0"; # wmts-multi-dimensional
+    hash = "sha256-RVbRthZvm849rxUSwvq2BgT9EFgFZJ5MI1ioQWGLaYA="; # wmts-multi-dimensional
   };
 
   wps = mkGeoserverExtension {
     name = "wps";
-    version = "2.28.4"; # wps
-    hash = "sha256-2qh7fDeJAswTb+P60zNQeH1nc0886Dfh7pWpUWCaEKc="; # wps
+    version = "3.0.0"; # wps
+    hash = "sha256-sKXpodTATiLgCjt3fmql4mqwamlo4F7QJ9Ok4Knmtms="; # wps
   };
 
   # Needs hazelcast (https://github.com/hazelcast/hazelcast (?)) which is not
   # available in nixpgs as of 2024/01.
   #wps-cluster-hazelcast = mkGeoserverExtension {
   #  name = "wps-cluster-hazelcast";
-  #  version = "2.28.4"; # wps-cluster-hazelcast
-  #  hash = "sha256-r9BpjvFL00lgTrbhIxY7c16sGu6ujKJ6D4oDz61KekA="; # wps-cluster-hazelcast
+  #  version = "3.0.0"; # wps-cluster-hazelcast
+  #  hash = "sha256-zPAgyzERMvcnsc5Q/tE3gyRjd+35DnYDvZ3lNCbx4mw="; # wps-cluster-hazelcast
   #};
 
   wps-download = mkGeoserverExtension {
     name = "wps-download";
-    version = "2.28.4"; # wps-download
-    hash = "sha256-MAL71aYRKOFSKnhj+3dxZhCDQL/6GAeAtB11Zs6C5tI="; # wps-download
+    version = "3.0.0"; # wps-download
+    hash = "sha256-fW5TgcsF2GBs7uXohiLkhgVP2LHoqio4wn9+5Nu7NUc="; # wps-download
   };
 
   # Needs Postrgres configuration or similar.
   # See https://docs.geoserver.org/main/en/user/extensions/wps-jdbc/index.html
   wps-jdbc = mkGeoserverExtension {
     name = "wps-jdbc";
-    version = "2.28.4"; # wps-jdbc
-    hash = "sha256-QBydO6EKLe22W+3pCP4p9TqMyp1KeKReyeidL5yxndo="; # wps-jdbc
+    version = "3.0.0"; # wps-jdbc
+    hash = "sha256-TOl0FeqKR12bU9LufkLZelTlXrPage9uOWdTLRTXpYk="; # wps-jdbc
   };
 
   ysld = mkGeoserverExtension {
     name = "ysld";
-    version = "2.28.4"; # ysld
-    hash = "sha256-Qg+wzMzRebqqOAK4Y7hsfcTyKcz/E5Fw/fHLcUr3KwY="; # ysld
+    version = "3.0.0"; # ysld
+    hash = "sha256-H8JngVk3Tuifv47rL3xQDC2r0TYuLIPEaysaP8RpUrc="; # ysld
   };
 
 }
diff --git a/pkgs/by-name/ge/geoserver/package.nix b/pkgs/by-name/ge/geoserver/package.nix
index d322bfae8b5b..e40346d18341 100644
--- a/pkgs/by-name/ge/geoserver/package.nix
+++ b/pkgs/by-name/ge/geoserver/package.nix
@@ -10,11 +10,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "geoserver";
-  version = "2.28.4";
+  version = "3.0.0";
 
   src = fetchurl {
     url = "mirror://sourceforge/geoserver/GeoServer/${finalAttrs.version}/geoserver-${finalAttrs.version}-bin.zip";
-    hash = "sha256-bQECI2MEk8OcALk21bbv/V/yNbOrHKlhcpoVy37U1i0=";
+    hash = "sha256-xbPclqLhZW+O/ONxs3O1Xf1cPSFcSrv++0cWEC4ahP4=";
   };
 
   sourceRoot = ".";
