From: "Fabian Kammel" <fabian@kammel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/opkssh: init opkssh service
Date: Fri, 18 Jul 2025 21:14:35 +0000
Message-ID: <426493.patch.5d653c251fcd@nixpkgs.nixlore.dev>
In-Reply-To: <426493@nixpkgs.nixlore.dev>
References: <426493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426493/commits/5d653c251fcdd6c804ac189d49e26bfba6a57431
X-GitHub-Login: datosh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fabian Kammel <fabian@kammel.dev>
---
 nixos/modules/module-list.nix                 |   1 +
 .../services/networking/opkssh/opkssh.nix     | 170 ++++++++++++++++++
 2 files changed, 171 insertions(+)
 create mode 100644 nixos/modules/services/networking/opkssh/opkssh.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 01e55d267bf2..6d3f39efe67e 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1296,6 +1296,7 @@
   ./services/networking/openconnect.nix
   ./services/networking/opengfw.nix
   ./services/networking/openvpn.nix
+  ./services/networking/opkssh/opkssh.nix
   ./services/networking/ostinato.nix
   ./services/networking/owamp.nix
   ./services/networking/pangolin.nix
diff --git a/nixos/modules/services/networking/opkssh/opkssh.nix b/nixos/modules/services/networking/opkssh/opkssh.nix
new file mode 100644
index 000000000000..035b8f9f7ff4
--- /dev/null
+++ b/nixos/modules/services/networking/opkssh/opkssh.nix
@@ -0,0 +1,170 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.opkssh;
+
+  providerFile = pkgs.writeText "opkssh-providers" (
+    lib.concatStringsSep "\n" (
+      lib.mapAttrsToList (
+        name: provider: "${provider.issuer} ${provider.clientId} ${provider.lifetime}"
+      ) cfg.providers
+    )
+  );
+
+  authIdFile = pkgs.writeText "opkssh-auth-id" (
+    lib.concatStringsSep "\n" (
+      lib.map (auth: "${auth.user} ${auth.principal} ${auth.issuer}") cfg.authorizations
+    )
+  );
+in
+{
+  options.services.opkssh = {
+    enable = lib.mkEnableOption "OpenID Connect SSH authentication";
+
+    package = lib.mkPackageOption pkgs "opkssh" { };
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "opksshuser";
+      description = "System user for running opkssh";
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "opksshuser";
+      description = "System group for opkssh";
+    };
+
+    providers = lib.mkOption {
+      type = lib.types.attrsOf (
+        lib.types.submodule {
+          options = {
+            issuer = lib.mkOption {
+              type = lib.types.str;
+              description = "Issuer URI";
+              example = "https://accounts.google.com";
+            };
+
+            clientId = lib.mkOption {
+              type = lib.types.str;
+              description = "OAuth client ID";
+            };
+
+            lifetime = lib.mkOption {
+              type = lib.types.enum [
+                "12h"
+                "24h"
+                "48h"
+                "1week"
+                "oidc"
+                "oidc-refreshed"
+              ];
+              default = "24h";
+              description = "Token lifetime";
+            };
+          };
+        }
+      );
+      default = {
+        google = {
+          issuer = "https://accounts.google.com";
+          clientId = "206584157355-7cbe4s640tvm7naoludob4ut1emii7sf.apps.googleusercontent.com";
+          lifetime = "24h";
+        };
+        microsoft = {
+          issuer = "https://login.microsoftonline.com/9188040d-6c67-4c5b-b112-36a304b66dad/v2.0";
+          clientId = "096ce0a3-5e72-4da8-9c86-12924b294a01";
+          lifetime = "24h";
+        };
+        github = {
+          issuer = "https://token.actions.githubusercontent.com";
+          clientId = "github";
+          lifetime = "oidc";
+        };
+      };
+      description = "OpenID Connect providers configuration";
+    };
+
+    authorizations = lib.mkOption {
+      type = lib.types.listOf (
+        lib.types.submodule {
+          options = {
+            user = lib.mkOption {
+              type = lib.types.str;
+              description = "Linux user to authorize";
+            };
+
+            principal = lib.mkOption {
+              type = lib.types.str;
+              description = "Principal identifier (email, repo, etc.)";
+            };
+
+            issuer = lib.mkOption {
+              type = lib.types.str;
+              description = "Issuer URI";
+            };
+          };
+        }
+      );
+      default = [ ];
+      description = "User authorization mappings";
+      example = lib.literalExpression ''
+        # This example refers to values in the providers example
+        # adjust your expressions as necessary
+        [
+          {
+            user = "alice";
+            principal = "alice@gmail.com";
+            inherit (config.services.opkssh.providers.google) issuer;
+          }
+          {
+            user = "bob";
+            principal = "repo:NixOs/nixpkgs:environment:production";
+            inherit (config.services.opkssh.providers.github) issuer;
+          }
+        ];
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    users.groups.${cfg.group} = { };
+    users.users.${cfg.user} = {
+      isSystemUser = true;
+      description = "OpenPubkey OpenID Connect SSH User";
+      group = cfg.group;
+    };
+
+    services.openssh = {
+      authorizedKeysCommand = "/run/wrappers/bin/opkssh verify %u %k %t";
+      authorizedKeysCommandUser = cfg.user;
+    };
+
+    security.wrappers."opkssh" = {
+      source = "${cfg.package}/bin/opkssh";
+      owner = "root";
+      group = "root";
+    };
+
+    environment.etc."opk/providers" = {
+      mode = "0640";
+      user = cfg.user;
+      group = cfg.group;
+      source = providerFile;
+    };
+
+    environment.etc."opk/auth_id" = {
+      mode = "0640";
+      user = cfg.user;
+      group = cfg.group;
+      source = authIdFile;
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ datosh ];
+}
