From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/garage: improve and fix option descriptions
Date: Mon, 02 Nov 2026 00:03:24 +0000
Message-ID: <582016.patch.c40d14485938@nixpkgs.nixlore.dev>
In-Reply-To: <582016@nixpkgs.nixlore.dev>
References: <582016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582016/commits/c40d144859380c4d56bd020cc3bc28db5e88f45f
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/garage.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/web-servers/garage.nix b/nixos/modules/services/web-servers/garage.nix
index 31149b1d7ff3..5adfcb5cace4 100644
--- a/nixos/modules/services/web-servers/garage.nix
+++ b/nixos/modules/services/web-servers/garage.nix
@@ -49,7 +49,7 @@ in
       ];
       default = "info";
       example = "debug";
-      description = "Garage log level, see <https://garagehq.deuxfleurs.fr/documentation/quick-start/#launching-the-garage-server> for examples.";
+      description = "Garage log level, see <https://garagehq.deuxfleurs.fr/documentation/quick-start/#troubleshooting> for examples.";
     };
 
     settings = mkOption {
@@ -73,8 +73,8 @@ in
             ];
             type = with types; either path (listOf attrs);
             description = ''
-              The directory in which Garage will store the data blocks of objects. This folder can be placed on an HDD.
-              Since v0.9.0, Garage supports multiple data directories, refer to <https://garagehq.deuxfleurs.fr/documentation/reference-manual/configuration/#data_dir> for the exact format.
+              The directory in which Garage will store the data blocks of objects. This folder can be placed on an HDD. It is possible to have multiple data directories.
+              Refer to <https://garagehq.deuxfleurs.fr/documentation/reference-manual/configuration/#data_dir> for the exact format.
             '';
           };
         };
@@ -82,9 +82,12 @@ in
       description = "Garage configuration, see <https://garagehq.deuxfleurs.fr/documentation/reference-manual/configuration/> for reference.";
     };
 
-    package = mkOption {
-      type = types.package;
-      description = "Garage package to use, needs to be set explicitly. If you are upgrading from a major version, please read NixOS and Garage release notes for upgrade instructions.";
+    package = mkPackageOption pkgs "garage" {
+      default = null;
+      example = "garage_2";
+      extraDescription = ''
+        Needs to be set explicitly. If you are upgrading between major versions, please read NixOS and Garage release notes for upgrade instructions.
+      '';
     };
   };
 
