From: "ibizaman" <ibizaman@tiserbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/16] hardcodedSecret: new secret contract consumer
Date: Sun, 10 Aug 2025 13:48:04 +0000
Message-ID: <432529.patch.50ecd983ba57@nixpkgs.nixlore.dev>
In-Reply-To: <432529@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529/commits/50ecd983ba570830f9a57fb10aae7429d651d1a8
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit makes the manual impossible to build. I understand the reason
but do not know how to fix it.
---
 nixos/modules/module-list.nix             |   1 +
 nixos/modules/testing/hardcodedSecret.nix | 142 ++++++++++++++++++++++
 2 files changed, 143 insertions(+)
 create mode 100644 nixos/modules/testing/hardcodedSecret.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index d797a7f4a98a..1529385815be 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1943,6 +1943,7 @@
   ./tasks/stratis.nix
   ./tasks/swraid.nix
   ./tasks/trackpoint.nix
+  ./testing/hardcodedSecret.nix
   ./testing/service-runner.nix
   ./virtualisation/amazon-options.nix
   ./virtualisation/appvm.nix
diff --git a/nixos/modules/testing/hardcodedSecret.nix b/nixos/modules/testing/hardcodedSecret.nix
new file mode 100644
index 000000000000..c63619f6a00c
--- /dev/null
+++ b/nixos/modules/testing/hardcodedSecret.nix
@@ -0,0 +1,142 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.testing.hardcodedSecret;
+
+  inherit (lib) mapAttrs' mkOption nameValuePair;
+  inherit (lib.types)
+    attrsOf
+    nullOr
+    str
+    submodule
+    ;
+  inherit (pkgs) writeText;
+in
+{
+  options.testing.hardcodedSecret = mkOption {
+    default = { };
+    description = ''
+      Hardcoded secrets. These should only be used in tests.
+    '';
+
+    example = lib.literalExpression ''
+      {
+        mySecret = {
+          secret.input = {
+            user = "me";
+            mode = "0400";
+            restartUnits = [ "myservice.service" ];
+          };
+          settings.content = "My Secret";
+        };
+      }
+    '';
+    type = attrsOf (
+      submodule (
+        mod@{ name, options, ... }:
+        {
+          options = {
+            mode = mkOption {
+              description = ''
+                Mode of the secret file.
+              '';
+              type = str;
+              default = "0400";
+            };
+
+            owner = mkOption {
+              description = ''
+                Linux user owning the secret file.
+              '';
+              type = str;
+            };
+
+            group = mkOption {
+              description = ''
+                Linux group owning the secret file.
+              '';
+              type = str;
+              default = options.user.default;
+              defaultText = "user";
+            };
+
+            content = mkOption {
+              type = nullOr str;
+              description = ''
+                Content of the secret as a string.
+
+                This will be stored in the nix store and should only be used for testing or maybe in dev.
+              '';
+              default = null;
+            };
+
+            source = mkOption {
+              type = nullOr str;
+              description = ''
+                Source of the content of the secret as a path in the nix store.
+              '';
+              default = null;
+            };
+
+            path = mkOption {
+              type = str;
+              description = ''
+                Path where the secret should be located.
+              '';
+              default = "/run/hardcodedSecrets/hardcodedSecret_${name}";
+            };
+
+            secret = mkOption {
+              type = config.contracts.secret.provider;
+            };
+          };
+
+          config = {
+            inherit (mod.config.secret.input) mode owner group;
+            secret.output.path = mod.config.path;
+          };
+        }
+      )
+    );
+  };
+
+  config = {
+    system.activationScripts = mapAttrs' (
+      n: cfg':
+      let
+        source =
+          if cfg'.source != null then cfg'.source else writeText "hardcodedSecret_${n}_content" cfg'.content;
+      in
+      nameValuePair "hardcodedSecret_${n}" ''
+        (
+          set -e
+          mkdir -p "$(dirname "${cfg'.path}")"
+          touch "${cfg'.path}"
+          chmod ${cfg'.mode} "${cfg'.path}"
+          chown ${cfg'.owner}:${cfg'.group} "${cfg'.path}"
+          cp ${source} "${cfg'.path}"
+        ) || echo "Failed to create hardcoded secret at ${cfg'.path}"
+      ''
+    ) cfg;
+  };
+
+  # Without `meta.buildDocsInSandbox = false;`, I get:
+  #
+  #     >        error: attribute 'contracts' missing
+  #     >        at /nix/store/2gd9yzcfpqqp00vskxlqq4ds48mpgdzv-nixos/modules/testing/hardcodedSecret.nix:81:18:
+  #     >            80|         secret = mkOption {
+  #     >            81|           type = config.contracts.secret.provider;
+  #     >              |                  ^
+  #     >            82|         };
+  #     > Cacheable portion of option doc build failed.
+  #     > Usually this means that an option attribute that ends up in documentation (eg `default` or `description`) depends on the restricted module arguments `config` or `pkgs`.
+  #     >
+  #     > Rebuild your configuration with `--show-trace` to find the offending location. Remove the references to restricted arguments (eg by escaping their antiquotations or adding a `defaultText`) or disable the sandboxed build for the failing module by setting `meta.buildDocsInSandbox = false`.
+  #
+  # With the line, I don't get the warning but still get the missing 'contracts' attribute error.
+  meta.buildDocsInSandbox = false;
+}
