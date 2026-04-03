From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/30] lib/contracts: share the file secrets contract interface
Date: Fri, 03 Apr 2026 16:53:34 +0000
Message-ID: <506343.patch.12b940e406a1@nixpkgs.nixlore.dev>
In-Reply-To: <506343@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343/commits/12b940e406a10ba8923190f7b45eeae37c16b577
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The stash consumer and the hardcoded-secret provider each declared the
same `request` and `response` options. Move these declarations into
the `interface` module of `lib/contracts/definitions/file-secrets.nix`,
available as `lib.contracts.fileSecrets`. Each side imports that
module into its submodule type and adds only its `default`,
`defaultText` and `readOnly` values through option declaration merging.

Thus a change to the contract occurs in one location, and the two sides
cannot have different options.

The contract type is in `lib` and not in `nixos`, so that each module
system can use it. Next to `interface`, the file has `meta` with a
description and the maintainers of the contract type.

The `interface` module sets `_file`. Without it, the module system
gives the options the location of the module that imports the
interface.

Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_01C1cyFmsXJdW4oEaqPAdXBz
Claude-Session: https://claude.ai/code/session_016rruTfmDuCSj848uMGiiYW
---
 lib/contracts/definitions/default.nix      |  7 ++
 lib/contracts/definitions/file-secrets.nix | 83 ++++++++++++++++++++++
 lib/default.nix                            |  3 +
 nixos/modules/services/web-apps/stash.nix  | 62 ++++------------
 nixos/modules/testing/hardcoded-secret.nix | 46 ++----------
 5 files changed, 114 insertions(+), 87 deletions(-)
 create mode 100644 lib/contracts/definitions/default.nix
 create mode 100644 lib/contracts/definitions/file-secrets.nix

diff --git a/lib/contracts/definitions/default.nix b/lib/contracts/definitions/default.nix
new file mode 100644
index 000000000000..271db6dc6db7
--- /dev/null
+++ b/lib/contracts/definitions/default.nix
@@ -0,0 +1,7 @@
+# Contract types that nixpkgs defines.
+# They are in `lib`, so that each module system can use them.
+# Each file has the `meta` and the `interface` of one contract type.
+{ lib, ... }:
+lib.mapAttrs (_: file: import file { inherit lib; }) {
+  fileSecrets = ./file-secrets.nix;
+}
diff --git a/lib/contracts/definitions/file-secrets.nix b/lib/contracts/definitions/file-secrets.nix
new file mode 100644
index 000000000000..b202ded17e08
--- /dev/null
+++ b/lib/contracts/definitions/file-secrets.nix
@@ -0,0 +1,83 @@
+# The file secrets contract.
+#
+# A consumer needs a secret in a file with given permissions.
+# A provider writes that file and tells the consumer its path.
+{ lib, ... }:
+let
+  inherit (lib) mkOption types;
+in
+{
+  meta = {
+    description = "A secret in a file, with given permissions.";
+    maintainers = with lib.maintainers; [
+      ibizaman
+      kiara
+    ];
+  };
+
+  # Both sides import this module into a submodule type, so that their options
+  # stay the same. Each side can add `default`, `defaultText` or `readOnly` to
+  # an option through option declaration merging:
+  #
+  # ```nix
+  # types.submodule {
+  #   imports = [ lib.contracts.fileSecrets.interface ];
+  #   options.request = mkOption {
+  #     default = { };
+  #     type = types.submodule {
+  #       options.owner = mkOption { default = cfg.user; };
+  #     };
+  #   };
+  # }
+  # ```
+  interface = {
+    _file = ./file-secrets.nix;
+    options = {
+      request = mkOption {
+        description = "Request of the file secrets contract: the consumer states the file permissions it needs.";
+        type = types.submodule {
+          options = {
+            mode = mkOption {
+              description = ''
+                Mode the secret file must have.
+              '';
+              type = types.str;
+              default = "0400";
+            };
+
+            owner = mkOption {
+              description = ''
+                Linux user that must own the secret file.
+              '';
+              type = types.str;
+            };
+
+            group = mkOption {
+              description = ''
+                Linux group that must own the secret file.
+              '';
+              type = types.str;
+            };
+          };
+        };
+      };
+
+      response = mkOption {
+        description = "Response of the file secrets contract: the provider states where the file is.";
+        type = types.submodule {
+          options = {
+            path = mkOption {
+              type = types.str;
+              description = ''
+                Path to the file containing the secret generated out of band.
+
+                This path will exist after deploying to a target host,
+                it is not available through the nix store.
+              '';
+            };
+          };
+        };
+      };
+    };
+  };
+}
diff --git a/lib/default.nix b/lib/default.nix
index a22b05d483b7..82b5da4f1cb3 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -72,6 +72,9 @@ let
       options = callLibs ./options.nix;
       types = callLibs ./types.nix;
 
+      # contracts
+      contracts = callLibs ./contracts/definitions;
+
       # constants
       licenses = callLibs ./licenses;
       sourceTypes = callLibs ./source-types.nix;
diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
index d9f648ab75fa..6200ae01ffcc 100644
--- a/nixos/modules/services/web-apps/stash.nix
+++ b/nixos/modules/services/web-apps/stash.nix
@@ -370,55 +370,21 @@ let
   secretOptionType =
     let
       contractSecretsType = types.submodule {
-        options = {
-          request = mkOption {
-            description = "Request of the file secrets contract: the consumer states the file permissions it needs.";
-            default = { };
-            type = types.submodule {
-              options = {
-                mode = mkOption {
-                  description = ''
-                    Mode the secret file must have.
-                  '';
-                  type = types.str;
-                  default = "0400";
-                  readOnly = true;
-                };
-
-                owner = mkOption {
-                  description = ''
-                    Linux user that must own the secret file.
-                  '';
-                  type = types.str;
-                  default = cfg.user;
-                  readOnly = true;
-                };
-
-                group = mkOption {
-                  description = ''
-                    Linux group that must own the secret file.
-                  '';
-                  type = types.str;
-                  default = cfg.group;
-                  readOnly = true;
-                };
+        imports = [ lib.contracts.fileSecrets.interface ];
+        options.request = mkOption {
+          default = { };
+          type = types.submodule {
+            options = {
+              mode = mkOption { readOnly = true; };
+              owner = mkOption {
+                default = cfg.user;
+                defaultText = literalExpression "config.services.stash.user";
+                readOnly = true;
               };
-            };
-          };
-
-          response = mkOption {
-            description = "Response of the file secrets contract: the provider states where the file is.";
-            type = types.submodule {
-              options = {
-                path = mkOption {
-                  type = types.str;
-                  description = ''
-                    Path to the file containing the secret generated out of band.
-
-                    This path will exist after deploying to a target host,
-                    it is not available through the nix store.
-                  '';
-                };
+              group = mkOption {
+                default = cfg.group;
+                defaultText = literalExpression "config.services.stash.group";
+                readOnly = true;
               };
             };
           };
diff --git a/nixos/modules/testing/hardcoded-secret.nix b/nixos/modules/testing/hardcoded-secret.nix
index 433b0ed63436..d498c3e8a486 100644
--- a/nixos/modules/testing/hardcoded-secret.nix
+++ b/nixos/modules/testing/hardcoded-secret.nix
@@ -42,54 +42,22 @@ in
       submodule (
         { name, ... }:
         {
+          imports = [ lib.contracts.fileSecrets.interface ];
+
           options = {
             request = mkOption {
-              description = "Request of the file secrets contract: the consumer states the file permissions it needs.";
-              type = lib.types.submodule {
+              type = submodule {
                 options = {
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
+                  owner = mkOption { default = "root"; };
+                  group = mkOption { default = "root"; };
                 };
               };
             };
 
             response = mkOption {
-              description = "Response of the file secrets contract: the provider states where the file is.";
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
+              type = submodule {
+                options.path = mkOption { default = "/run/hardcodedsecrets/${name}"; };
               };
             };
 
