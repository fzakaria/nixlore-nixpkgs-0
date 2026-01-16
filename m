From: "Carlen White" <WhiterSuburban+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wivrn: allow specifying a config file for wivrn
Date: Fri, 16 Jan 2026 16:43:25 +0000
Message-ID: <480752.patch.664a5853212b@nixpkgs.nixlore.dev>
In-Reply-To: <480752@nixpkgs.nixlore.dev>
References: <480752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480752/commits/664a5853212bc3e1890ffb264b959dde73312ca0
X-GitHub-Login: WhiteHusky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based off how nixos/modules/services/networking/bind.nix handles
configuration
---
 nixos/modules/services/video/wivrn.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/video/wivrn.nix b/nixos/modules/services/video/wivrn.nix
index 5508a51137c3..25fd5303d81a 100644
--- a/nixos/modules/services/video/wivrn.nix
+++ b/nixos/modules/services/video/wivrn.nix
@@ -60,7 +60,9 @@ let
     optionalAttrs applicationCheck { application = applicationConcat; }
   );
   configFile = configFormat.generate "config.json" applicationUpdate;
-  enabledConfig = optionalString cfg.config.enable "-f ${configFile}";
+
+  # config.file, by default, points to configFile
+  enabledConfig = optionalString cfg.config.enable "-f ${cfg.config.file}";
 
   # Manage server executables and flags
   serverExec = concatStringsSep " " (
@@ -147,6 +149,14 @@ in
             }
           '';
         };
+        file = lib.mkOption {
+          type = lib.types.path;
+          default = configFile;
+          defaultText = lib.literalExpression "configFile";
+          description = ''
+            Overridable config file to use for WiVRn. By default, uses a generated file through `config.json`.
+          '';
+        };
       };
     };
   };
