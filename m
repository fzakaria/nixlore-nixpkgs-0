From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/nginx: add build time syntax checking
Date: Sun, 28 Dec 2025 18:25:37 +0000
Message-ID: <474858.patch.45efb0f0e1cb@nixpkgs.nixlore.dev>
In-Reply-To: <474858@nixpkgs.nixlore.dev>
References: <474858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474858/commits/45efb0f0e1cb5d91caa10c301cc3cdc478b9e72b
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-servers/nginx/default.nix    | 20 +++++++++++-
 nixos/tests/nginx/basic.nix                   |  1 +
 pkgs/build-support/writers/scripts.nix        | 31 +++++++++++++++----
 3 files changed, 45 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 9bef1b87b5bb..342f751dd96a 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -187,7 +187,13 @@ let
   '';
 
   configFile =
-    (if cfg.validateConfigFile then pkgs.writers.writeNginxConfig else pkgs.writeText) "nginx.conf"
+    let
+      writeNginxConfig = pkgs.writers.writeNginxConfig {
+        nginxPackage = cfg.package;
+        inherit (cfg) validateSyntax;
+      };
+    in
+    (if cfg.validateConfigFile then writeNginxConfig else pkgs.writeText) "nginx.conf"
       ''
         ${cfg.prependConfig}
 
@@ -1418,6 +1424,11 @@ in
       validateConfigFile = lib.mkEnableOption "validating configuration with pkgs.writeNginxConfig" // {
         default = true;
       };
+
+      validateSyntax = mkEnableOption "validating the syntax of the configuration" // {
+        default = cfg.validateConfigFile;
+        defaultText = lib.literalExpression "config.services.nginx.validateConfigFile";
+      };
     };
   };
 
@@ -1562,6 +1573,13 @@ in
             At least one of services.nginx.resolver.ipv4 and services.nginx.resolver.ipv6 must be true.
           '';
         }
+
+        {
+          assertion = cfg.validateSyntax -> cfg.validateConfigFile;
+          message = ''
+            Validating syntax depends on validating the config file.
+          '';
+        }
       ]
       ++ map (
         name:
diff --git a/nixos/tests/nginx/basic.nix b/nixos/tests/nginx/basic.nix
index 65d9ea872e04..18b571350a1a 100644
--- a/nixos/tests/nginx/basic.nix
+++ b/nixos/tests/nginx/basic.nix
@@ -85,6 +85,7 @@
             reloadWithErrorsSystem.configuration = {
               services.nginx.package = lib.mkForce pkgs.nginxMainline;
               services.nginx.virtualHosts."!@$$(#*%".locations."~@#*$*!)".proxyPass = ";;;";
+              services.nginx.validateSyntax = false;
             };
           })
         ];
diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
index 091f4ebe38e8..4bb6674addf9 100644
--- a/pkgs/build-support/writers/scripts.nix
+++ b/pkgs/build-support/writers/scripts.nix
@@ -1127,6 +1127,10 @@ rec {
   writeJSBin = name: writeJS "/bin/${name}";
 
   writeNginxConfig =
+    {
+      nginxPackage,
+      validateSyntax,
+    }:
     name: text:
     pkgs.runCommandLocal name
       {
@@ -1135,13 +1139,28 @@ rec {
         nativeBuildInputs = [
           gixy
           nginx-config-formatter
-        ];
+        ]
+        ++ lib.optional validateSyntax nginxPackage;
       } # sh
-      ''
-        printf "%s" "$text" | nginxfmt --max-empty-lines 0 - > $out
-        sed -i 's/ ;/;/g' $out
-        gixy $out || (echo "\n\nThis can be caused by combining multiple incompatible services on the same hostname.\n\nFull merged config:\n\n"; cat $out; exit 1)
-      '';
+      (
+        ''
+          printf "%s" "$text" | nginxfmt --max-empty-lines 0 - > $out
+          sed -i 's/ ;/;/g' $out
+          gixy $out || (echo "\n\nThis can be caused by combining multiple incompatible services on the same hostname.\n\nFull merged config:\n\n"; cat $out; exit 1)
+        ''
+        + lib.optionalString validateSyntax ''
+          if nginx -h 2>&1 | grep -- -S; then
+            if ! nginx -S -c $out; then
+              echo "Nginx syntax validation failed. If it's a false positive, you can set \`services.nginx.validateSyntax = false\` to disable this check."
+              exit 1
+            fi
+          else
+            echo "Nginx package doesn't support syntax checking."
+            echo "Either disable syntax checking with \`services.nginx.validateSyntax = false\` or use a patched version of nginx that supports it."
+            exit 1
+          fi
+        ''
+      );
 
   /**
     writePerl takes a name an attributeset with libraries and some perl sourcecode and
