From: "ibizaman" <ibizaman@tiserbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] hardcoded-secret: new contract for secrets consumer
Date: Fri, 30 Jan 2026 20:04:49 +0000
Message-ID: <485453.patch.45bcadf48203@nixpkgs.nixlore.dev>
In-Reply-To: <485453@nixpkgs.nixlore.dev>
References: <485453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485453/commits/45bcadf48203f122e04be3a2ae54da66d78b2d61
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix              |   1 +
 nixos/modules/testing/hardcoded-secret.nix | 100 +++++++++++++++++++++
 2 files changed, 101 insertions(+)
 create mode 100644 nixos/modules/testing/hardcoded-secret.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f0beafd77364..b81c5ed28956 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1941,6 +1941,7 @@
   ./tasks/stratis.nix
   ./tasks/swraid.nix
   ./tasks/trackpoint.nix
+  ./testing/hardcoded-secret.nix
   ./testing/service-runner.nix
   ./virtualisation/amazon-options.nix
   ./virtualisation/appvm.nix
diff --git a/nixos/modules/testing/hardcoded-secret.nix b/nixos/modules/testing/hardcoded-secret.nix
new file mode 100644
index 000000000000..6ce4acd099e8
--- /dev/null
+++ b/nixos/modules/testing/hardcoded-secret.nix
@@ -0,0 +1,100 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.testing.hardcoded-secret;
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
+  options.testing.hardcoded-secret = mkOption {
+    default = { };
+    description = ''
+      Hardcoded secrets. These should only be used in tests.
+    '';
+    example = lib.literalExpression ''
+      {
+        mySecret = {
+          input = {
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
+        { name, ... }:
+        {
+          options = lib.contracts.secrets.mkProvider {
+            providerOptions = mkOption {
+              description = ''
+                Settings specific to the hardcoded secrets module.
+
+                Define either `content` or `source`.
+              '';
+
+              type = submodule {
+                options = {
+                  content = mkOption {
+                    type = nullOr str;
+                    description = ''
+                      Content of the secret as a string.
+
+                      This will be stored in the nix store and should only be used for testing or maybe in dev.
+                    '';
+                    default = null;
+                  };
+
+                  source = mkOption {
+                    type = nullOr str;
+                    description = ''
+                      Source of the content of the secret as a path in the nix store.
+                    '';
+                    default = null;
+                  };
+                };
+              };
+            };
+
+            outputDefaults = {
+              path = "/run/hardcodedsecrets/hardcodedsecret_${name}";
+            };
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
+          if cfg'.providerOptions.source != null then
+            cfg'.providerOptions.source
+          else
+            writeText "hardcodedsecret_${n}_content" cfg'.providerOptions.content;
+      in
+      nameValuePair "hardcodedsecret_${n}" ''
+        mkdir -p "$(dirname "${cfg'.output.path}")"
+        touch "${cfg'.output.path}"
+        chmod ${cfg'.input.mode} "${cfg'.output.path}"
+        chown ${cfg'.input.owner}:${cfg'.input.group} "${cfg'.output.path}"
+        cp ${source} "${cfg'.output.path}"
+      ''
+    ) cfg;
+  };
+}
