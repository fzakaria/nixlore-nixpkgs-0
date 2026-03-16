From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] contracts: use contracts.fileSecrets in contract test hardcoded-secret
Date: Mon, 16 Mar 2026 03:53:11 +0000
Message-ID: <500287.patch.36c20d6ac308@nixpkgs.nixlore.dev>
In-Reply-To: <500287@nixpkgs.nixlore.dev>
References: <500287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500287/commits/36c20d6ac30895553ad480ba8b2ecc5708a0f4c2
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: cinereal <cinereal@riseup.net>
---
 nixos/modules/testing/hardcoded-secret.nix    | 53 +++--------
 .../filesecrets/hardcoded-secret.nix          | 17 ++--
 nixos/tests/contracts/filesecrets/test.nix    | 89 -------------------
 3 files changed, 18 insertions(+), 141 deletions(-)
 delete mode 100644 nixos/tests/contracts/filesecrets/test.nix

diff --git a/nixos/modules/testing/hardcoded-secret.nix b/nixos/modules/testing/hardcoded-secret.nix
index f553576868aa..73453698fce5 100644
--- a/nixos/modules/testing/hardcoded-secret.nix
+++ b/nixos/modules/testing/hardcoded-secret.nix
@@ -7,13 +7,19 @@
 let
   cfg = config.testing.hardcoded-secret;
 
-  inherit (lib) mapAttrs' mkOption nameValuePair;
+  inherit (lib)
+    contracts
+    mapAttrs'
+    mkOption
+    nameValuePair
+    ;
   inherit (lib.types)
     attrsOf
     str
     submodule
     ;
   inherit (pkgs) writeText;
+  inherit (contracts) fileSecrets;
 in
 {
   options.testing.hardcoded-secret = mkOption {
@@ -45,51 +51,16 @@ in
           options = {
             input = mkOption {
               description = "Input of the contract for file secrets.";
-              type = lib.types.submodule {
-                options = {
-                  mode = mkOption {
-                    description = ''
-                      Mode the secret file must have.
-                    '';
-                    type = str;
-                    default = "0400";
-                  };
-
-                  owner = mkOption {
-                    description = ''
-                      Linux user that must own the secret file.
-                    '';
-                    type = str;
-                    default = "root";
-                  };
-
-                  group = mkOption {
-                    description = ''
-                      Linux group that must own the secret file.
-                    '';
-                    type = str;
-                    default = "root";
-                  };
-                };
+              type = fileSecrets.input {
+                owner.default = "root";
+                group.default = "root";
               };
             };
-
             output = mkOption {
               description = "Output of the contract for file secrets.";
               default = { };
-              type = lib.types.submodule {
-                options = {
-                  path = mkOption {
-                    type = str;
-                    description = ''
-                      Path to the file containing the secret generated out of band.
-
-                      This path will exist after deploying to a target host,
-                      it is not available through the nix store.
-                    '';
-                    default = "/run/hardcodedsecrets/${name}";
-                  };
-                };
+              type = fileSecrets.output {
+                path.default = "/run/hardcodedsecrets/${name}";
               };
             };
 
diff --git a/nixos/tests/contracts/filesecrets/hardcoded-secret.nix b/nixos/tests/contracts/filesecrets/hardcoded-secret.nix
index e90cadb767bd..ec137074f1f8 100644
--- a/nixos/tests/contracts/filesecrets/hardcoded-secret.nix
+++ b/nixos/tests/contracts/filesecrets/hardcoded-secret.nix
@@ -1,14 +1,12 @@
-args@{
+{
   lib,
-  config,
-  pkgs,
   ...
 }:
-let
-  test = import ./test.nix args;
-in
-test {
-  name = "contracts-secrets-hardcoded-secret";
+{
+  meta.maintainers = [ lib.maintainers.ibizaman ];
+}
+// lib.contracts.fileSecrets.behaviorTest {
+  name = "hardcoded-secret";
   providerRoot = [
     "testing"
     "hardcoded-secret"
@@ -24,6 +22,3 @@ test {
     )
   ];
 }
-// {
-  meta.maintainers = [ lib.maintainers.ibizaman ];
-}
diff --git a/nixos/tests/contracts/filesecrets/test.nix b/nixos/tests/contracts/filesecrets/test.nix
deleted file mode 100644
index 00d2bdf251df..000000000000
--- a/nixos/tests/contracts/filesecrets/test.nix
+++ /dev/null
@@ -1,89 +0,0 @@
-{
-  lib,
-  config,
-  pkgs,
-  ...
-}:
-let
-  inherit (lib) getAttrFromPath setAttrByPath;
-  inherit (lib) mkOption types;
-in
-{
-  name,
-  providerRoot,
-  extraModules ? [ ],
-}:
-{
-  name = "contracts_filesecrets_${name}";
-
-  nodes.machine =
-    { config, ... }:
-    {
-      imports = extraModules;
-
-      options.test = {
-        owner = mkOption {
-          type = types.str;
-          default = "root";
-        };
-
-        group = mkOption {
-          type = types.str;
-          default = "root";
-        };
-
-        mode = mkOption {
-          type = types.str;
-          default = "0400";
-        };
-
-        content = mkOption {
-          type = types.str;
-          default = "a super secret secret!";
-        };
-      };
-
-      config = lib.mkMerge [
-        (setAttrByPath providerRoot {
-          input = {
-            inherit (config.test) owner group mode;
-          };
-        })
-        (lib.mkIf (config.test.owner != "root") {
-          users.users.${config.test.owner}.isNormalUser = true;
-        })
-        (lib.mkIf (config.test.group != "root") {
-          users.groups.${config.test.group} = { };
-        })
-      ];
-    };
-
-  testScript =
-    { nodes, ... }:
-    let
-      cfg = nodes.machine;
-      inherit (getAttrFromPath providerRoot nodes.machine) output;
-    in
-    ''
-      owner = machine.succeed("stat -c '%U' ${output.path}").strip()
-      print(f"Got owner {owner}")
-      if owner != "${cfg.test.owner}":
-          raise Exception(f"Owner should be '${cfg.test.owner}' but got '{owner}'")
-
-      group = machine.succeed("stat -c '%G' ${output.path}").strip()
-      print(f"Got group {group}")
-      if group != "${cfg.test.group}":
-          raise Exception(f"Group should be '${cfg.test.group}' but got '{group}'")
-
-      mode = str(int(machine.succeed("stat -c '%a' ${output.path}").strip()))
-      print(f"Got mode {mode}")
-      wantedMode = str(int("${cfg.test.mode}"))
-      if mode != wantedMode:
-          raise Exception(f"Mode should be '{wantedMode}' but got '{mode}'")
-
-      content = machine.succeed("cat ${output.path}").strip()
-      print(f"Got content {content}")
-      if content != "${cfg.test.content}":
-          raise Exception(f"Content should be '${cfg.test.content}' but got '{content}'")
-    '';
-}
