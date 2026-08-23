From: "flippette" <me@flippo.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geoclue2: add [ip] source
Date: Sun, 23 Aug 2026 06:43:03 +0000
Message-ID: <555644.patch.4db1fc8099cb@nixpkgs.nixlore.dev>
In-Reply-To: <555644@nixpkgs.nixlore.dev>
References: <555644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555644/commits/4db1fc8099cbb43cb40a31995962235298159b55
X-GitHub-Login: flippette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/geoclue2.nix | 38 ++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
index e44816cf2542..6bb00068e098 100644
--- a/nixos/modules/services/desktops/geoclue2.nix
+++ b/nixos/modules/services/desktops/geoclue2.nix
@@ -141,6 +141,35 @@ in
         '';
       };
 
+      enableIP = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = ''
+          Whether to enable IP source.
+        '';
+      };
+
+      ipMethod = lib.mkOption {
+        type = lib.types.enum [
+          "ichnaea"
+          "gmaps"
+          "reallyfreegeoip"
+        ];
+        default = "ichnaea";
+        description = ''
+          Method (backend) to use for IP location.
+        '';
+      };
+
+      ipAccuracy = lib.mkOption {
+        type = lib.types.nullOr lib.types.float;
+        default = 30000.0;
+        description = ''
+          Value with which to hardcode as, or override, the accuracy in the
+          GeoIP service response.
+        '';
+      };
+
       enableStatic = lib.mkOption {
         type = lib.types.bool;
         default = false;
@@ -277,6 +306,7 @@ in
       enableModemGPS = lib.mkIf cfg.enableStatic false;
       enableNmea = lib.mkIf cfg.enableStatic false;
       enableWifi = lib.mkIf cfg.enableStatic false;
+      enableIP = lib.mkIf cfg.enableStatic false;
       staticLatitude = lib.mkDefault config.location.latitude;
       staticLongitude = lib.mkDefault config.location.longitude;
     };
@@ -353,6 +383,14 @@ in
           submission-url = cfg.submissionUrl;
           submission-nick = cfg.submissionNick;
         };
+        ip = {
+          enable = cfg.enableIP;
+        }
+        // lib.optionalAttrs cfg.enableIP {
+          method = cfg.ipMethod;
+          url = cfg.geoProviderUrl;
+          accuracy = lib.mkIf (cfg.ipAccuracy != null) cfg.ipAccuracy;
+        };
         static-source = {
           enable = cfg.enableStatic;
         };
