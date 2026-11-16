From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/firefly-iii-data-importer: add APP_URL default, fix option docs, use mkPackageOption, add maintainer
Date: Mon, 16 Nov 2026 03:53:37 +0000
Message-ID: <588876.patch.f11218ef26e0@nixpkgs.nixlore.dev>
In-Reply-To: <588876@nixpkgs.nixlore.dev>
References: <588876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588876/commits/f11218ef26e0cf7f94436e9e7b37eda8d87fb289
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../web-apps/firefly-iii-data-importer.nix    | 51 ++++++++++++-------
 1 file changed, 33 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/services/web-apps/firefly-iii-data-importer.nix b/nixos/modules/services/web-apps/firefly-iii-data-importer.nix
index ed2e9933e809..d2ebf557f100 100644
--- a/nixos/modules/services/web-apps/firefly-iii-data-importer.nix
+++ b/nixos/modules/services/web-apps/firefly-iii-data-importer.nix
@@ -101,22 +101,15 @@ in
       '';
     };
 
-    package = lib.mkOption {
-      type = lib.types.package;
-      default = pkgs.firefly-iii-data-importer;
-      defaultText = lib.literalExpression "pkgs.firefly-iii-data-importer";
-      description = ''
-        The firefly-iii-data-importer package served by php-fpm and the webserver of choice.
-        This option can be used to point the webserver to the correct root. It
-        may also be used to set the package to a different version, say a
-        development version.
-      '';
-      apply =
-        firefly-iii-data-importer:
-        firefly-iii-data-importer.override (prev: {
-          dataDir = cfg.dataDir;
-        });
-    };
+    package =
+      lib.mkPackageOption pkgs "firefly-iii-data-importer" { }
+      // lib.mkOption {
+        apply =
+          firefly-iii-data-importer:
+          firefly-iii-data-importer.override (prev: {
+            dataDir = cfg.dataDir;
+          });
+      };
 
     enableNginx = lib.mkOption {
       type = lib.types.bool;
@@ -162,7 +155,7 @@ in
         }
       '';
       description = ''
-        Options for the Firefly III Data Importer PHP pool. See the documentation on <literal>php-fpm.conf</literal>
+        Options for the Firefly III Data Importer PHP pool. See the documentation on `php-fpm.conf`
         for details on configuration directives.
       '';
     };
@@ -182,7 +175,7 @@ in
         {
           APP_ENV = "local";
           LOG_CHANNEL = "syslog";
-          FIREFLY_III_ACCESS_TOKEN= = "/var/secrets/firefly-iii-access-token.txt";
+          FIREFLY_III_ACCESS_TOKEN_FILE = "/var/secrets/firefly-iii-access-token.txt";
         }
       '';
       type = lib.types.submodule {
@@ -193,6 +186,26 @@ in
             lib.types.bool
           ]
         );
+        options = {
+          APP_URL = lib.mkOption {
+            type = lib.types.str;
+            default =
+              if cfg.virtualHost == "localhost" then
+                "http://${cfg.virtualHost}"
+              else
+                "https://${cfg.virtualHost}";
+            defaultText = lib.literalExpression ''
+              if config.services.firefly-iii-data-importer.virtualHost == "localhost" then
+                "http://''${config.services.firefly-iii-data-importer.virtualHost}"
+              else
+                "https://''${config.services.firefly-iii-data-importer.virtualHost}"
+            '';
+            description = ''
+              The URL at which the data importer is reachable.
+              It is mainly used to generate links.
+            '';
+          };
+        };
       };
     };
   };
@@ -305,4 +318,6 @@ in
       groups = lib.mkIf (group == defaultGroup) { ${defaultGroup} = { }; };
     };
   };
+
+  meta.maintainers = with lib.maintainers; [ savyajha ];
 }
