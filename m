From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/30] nixos/testing/hardcoded-secret: use `mkProviderType`
Date: Fri, 03 Apr 2026 16:53:53 +0000
Message-ID: <506343.patch.034d7c8e590c@nixpkgs.nixlore.dev>
In-Reply-To: <506343@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343/commits/034d7c8e590c217a8542a9639f55151e27d3c50a
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use `lib.contracts.fileSecrets.mkProviderType` to make the type of
`testing.hardcoded-secret.fileSecrets`. `fulfill'` makes the path of
each secret file from the location of its entry. The configuration of
the VM tests does not change.

Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_016rruTfmDuCSj848uMGiiYW
---
 nixos/doc/manual/development/contracts.md  | 23 +++++--
 nixos/modules/testing/hardcoded-secret.nix | 72 ++++++----------------
 2 files changed, 39 insertions(+), 56 deletions(-)

diff --git a/nixos/doc/manual/development/contracts.md b/nixos/doc/manual/development/contracts.md
index 7fd829880c90..be29d5914fe9 100644
--- a/nixos/doc/manual/development/contracts.md
+++ b/nixos/doc/manual/development/contracts.md
@@ -81,11 +81,17 @@ If a provider declares an option at the top level, a new option of the contract
 In `providerOptions`, an option of the provider cannot conflict with an option of the contract type.
 `request` and `response` are not in a namespace, because the contract type declares them.
 
-Example, a simplified version of the provider option `testing.hardcoded-secret.fileSecrets`:
+Example, a provider option of the contract type `fileSecrets`:
 
 ```nix
-{ lib, options, ... }:
+{
+  config,
+  lib,
+  options,
+  ...
+}:
 let
+  cfg = config.testing.hardcoded-secret;
   opt = options.testing.hardcoded-secret;
 in
 {
@@ -129,10 +135,19 @@ The function `mkProviderType` of a contract type makes a type of the same shape.
 `overrides` adds attributes to the options of the interface, as in `mkContract`.
 `providerOptions` contains the options of `providerOptions`.
 `fulfill` is a function from the `request` of an entry to its `response`.
-Example, the provider option from the example before, with `mkProviderType`:
+Example, a simplified version of the provider option `testing.hardcoded-secret.fileSecrets`, which declares the same option as the example before with `mkProviderType`:
 
 ```nix
-{ lib, ... }:
+{
+  config,
+  lib,
+  options,
+  ...
+}:
+let
+  cfg = config.testing.hardcoded-secret;
+  opt = options.testing.hardcoded-secret;
+in
 {
   options.testing.hardcoded-secret.fileSecrets = lib.mkOption {
     type = lib.contracts.fileSecrets.mkProviderType {
diff --git a/nixos/modules/testing/hardcoded-secret.nix b/nixos/modules/testing/hardcoded-secret.nix
index 9f5362a55a02..4dd3e93abae6 100644
--- a/nixos/modules/testing/hardcoded-secret.nix
+++ b/nixos/modules/testing/hardcoded-secret.nix
@@ -10,11 +10,7 @@ let
   opt = options.testing.hardcoded-secret;
 
   inherit (lib) mkOption;
-  inherit (lib.types)
-    nestedAttrsOf
-    str
-    submodule
-    ;
+  inherit (lib.types) str;
   inherit (pkgs) writeText;
 in
 {
@@ -58,54 +54,26 @@ in
           };
         }
       '';
-      type = nestedAttrsOf (
-        submodule (
-          { options, ... }:
-          let
-            # Path of this entry in `fileSecrets`, for example `[ "stash" "passwordFile" ]`.
-            entryPath = lib.drop (lib.length opt.fileSecrets.loc) (lib.init options.response.loc);
-          in
-          {
-            imports = [ lib.contracts.fileSecrets.interface ];
-
-            options = {
-              request = mkOption {
-                type = submodule {
-                  options = {
-                    owner = mkOption { default = "root"; };
-                    group = mkOption { default = "root"; };
-                  };
-                };
-              };
-
-              response = mkOption {
-                default = { };
-                type = submodule {
-                  options.path = mkOption {
-                    default = "${cfg.directory}/${lib.concatStringsSep "/" entryPath}";
-                    defaultText = lib.literalExpression ''"''${config.testing.hardcoded-secret.directory}/<path>"'';
-                  };
-                };
-              };
-
-              providerOptions = mkOption {
-                description = "Options of this provider that are not part of the file secrets contract.";
-                default = { };
-                type = submodule {
-                  options.content = mkOption {
-                    type = str;
-                    description = ''
-                      Content of the secret as a string.
+      type = lib.contracts.fileSecrets.mkProviderType {
+        overrides.request = {
+          owner.default = "root";
+          group.default = "root";
+        };
+        providerOptions.content = mkOption {
+          type = str;
+          description = ''
+            Content of the secret as a string.
 
-                      This will be stored in the nix store and should only be used for testing or maybe in dev.
-                    '';
-                  };
-                };
-              };
-            };
-          }
-        )
-      );
+            This will be stored in the nix store and should only be used for testing or maybe in dev.
+          '';
+        };
+        # The path of the entry in `fileSecrets`, for example `stash/passwordFile`.
+        fulfill' =
+          { loc, ... }:
+          {
+            path = "${cfg.directory}/${lib.concatStringsSep "/" (lib.drop (lib.length opt.fileSecrets.loc) loc)}";
+          };
+      };
     };
   };
 
