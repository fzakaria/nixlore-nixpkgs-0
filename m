From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] nixos/pam: use types.record for security.pam.services.<name>.rules
Date: Sun, 12 Apr 2026 07:41:59 +0000
Message-ID: <509197.patch.43f2d2df13b6@nixpkgs.nixlore.dev>
In-Reply-To: <509197@nixpkgs.nixlore.dev>
References: <509197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509197/commits/43f2d2df13b676ad1b538344524e74abccf807fe
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The per-rule submodule under
security.pam.services.<name>.rules.<type>.<rule> is pure typed data
(7 fields, one self-reference for args<-settings) and is instantiated
~80 times for every PAM service. A minimal NixOS system already
carries 23 PAM services, so the module fixpoint here runs ~1800 times
and is the single largest submodule cost in a minimal evaluation.

Replacing both the per-rule submodule and the 4-slot rules wrapper
with types.record removes that fixpoint while producing bit-identical
/etc/pam.d/* output (system / etc drv hashes unchanged,
nixosTests.pam-file-contents passes).

Minimal system (-A system, docs disabled):
  nrThunks         6703169 -> 5525419  (-17.6%)
  nrFunctionCalls  4455629 -> 3637411  (-18.4%)
  gc.totalBytes      533MB -> 459MB    (-13.8%)
  cpuTime (best/3)   4.34s -> 3.86s    (-11.0%)

200 synthetic PAM services:
  nrThunks        22728010 -> 8537060  (-62.4%)
  cpuTime (best/3)  15.55s -> 5.62s    (-63.9%)

The outer security.pam.services.<name> submodule is left as-is: it
carries a mkRenamedOptionModule import (enableKwallet ->
kwallet.enable) and ~15 nested option groups that types.record cannot
express without dropping the rename alias and substantial churn, for
only 23 remaining fixpoints.

rules.<type>.<rule>.name loses readOnly (record has no such flag); the
field is internal and the whole rules tree is visible=false /
experimental.
---
 nixos/modules/security/pam.nix | 187 +++++++++++++++++----------------
 1 file changed, 95 insertions(+), 92 deletions(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index d568b32a45a3..5324264be314 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -24,101 +24,103 @@ let
     All other values are rendered as key-value pairs.
   '';
 
-  mkRulesTypeOption =
-    type:
-    lib.mkOption {
-      # These options are experimental and subject to breaking changes without notice.
-      description = ''
-        PAM `${type}` rules for this service.
+  pamRuleType = lib.types.record {
+    declarations = [ ./pam.nix ];
+    fields =
+      let
+        field = lib.id;
+      in
+      {
+        name = field {
+          type = lib.types.str;
+          description = ''
+            Name of this rule.
+          '';
+          internal = true;
+        };
+        enable = field {
+          type = lib.types.bool;
+          default = true;
+          description = ''
+            Whether this rule is added to the PAM service config file.
+          '';
+        };
+        order = field {
+          type = lib.types.int;
+          description = ''
+            Order of this rule in the service file. Rules are arranged in ascending order of this value.
 
-        Attribute keys are the name of each rule.
-      '';
-      type = lib.types.attrsOf (
-        lib.types.submodule (
-          { name, config, ... }:
-          {
-            options = {
-              name = lib.mkOption {
-                type = lib.types.str;
-                description = ''
-                  Name of this rule.
-                '';
-                internal = true;
-                readOnly = true;
-              };
-              enable = lib.mkOption {
-                type = lib.types.bool;
-                default = true;
-                description = ''
-                  Whether this rule is added to the PAM service config file.
-                '';
-              };
-              order = lib.mkOption {
-                type = lib.types.int;
-                description = ''
-                  Order of this rule in the service file. Rules are arranged in ascending order of this value.
+            ::: {.warning}
+            The `order` values for the built-in rules are subject to change. If you assign a constant value to this option, a system update could silently reorder your rule. You could be locked out of your system, or your system could be left wide open. When using this option, set it to a relative offset from another rule's `order` value:
+
+            ```nix
+            {
+              security.pam.services.login.rules.auth.foo.order =
+                config.security.pam.services.login.rules.auth.unix.order + 10;
+            }
+            ```
+            :::
+          '';
+        };
+        control = field {
+          type = lib.types.str;
+          description = ''
+            Indicates the behavior of the PAM-API should the module fail to succeed in its authentication task. See `control` in {manpage}`pam.conf(5)` for details.
+          '';
+        };
+        modulePath = field {
+          type = lib.types.str;
+          description = ''
+            Either the full filename of the PAM to be used by the application (it begins with a '/'), or a relative pathname from the default module location. See `module-path` in {manpage}`pam.conf(5)` for details.
+          '';
+        };
+        args = field {
+          type = lib.types.listOf lib.types.str;
+          description = ''
+            Tokens that can be used to modify the specific behavior of the given PAM. Such arguments will be documented for each individual module. See `module-arguments` in {manpage}`pam.conf(5)` for details.
 
-                  ::: {.warning}
-                  The `order` values for the built-in rules are subject to change. If you assign a constant value to this option, a system update could silently reorder your rule. You could be locked out of your system, or your system could be left wide open. When using this option, set it to a relative offset from another rule's `order` value:
+            Escaping rules for spaces and square brackets are automatically applied.
 
-                  ```nix
-                  {
-                    security.pam.services.login.rules.auth.foo.order =
-                      config.security.pam.services.login.rules.auth.unix.order + 10;
-                  }
-                  ```
-                  :::
-                '';
-              };
-              control = lib.mkOption {
-                type = lib.types.str;
-                description = ''
-                  Indicates the behavior of the PAM-API should the module fail to succeed in its authentication task. See `control` in {manpage}`pam.conf(5)` for details.
-                '';
-              };
-              modulePath = lib.mkOption {
-                type = lib.types.str;
-                description = ''
-                  Either the full filename of the PAM to be used by the application (it begins with a '/'), or a relative pathname from the default module location. See `module-path` in {manpage}`pam.conf(5)` for details.
-                '';
-              };
-              args = lib.mkOption {
-                type = lib.types.listOf lib.types.str;
-                description = ''
-                  Tokens that can be used to modify the specific behavior of the given PAM. Such arguments will be documented for each individual module. See `module-arguments` in {manpage}`pam.conf(5)` for details.
+            {option}`settings` are automatically added as {option}`args`. It's recommended to use the {option}`settings` option whenever possible so that arguments can be overridden.
+          '';
+        };
+        settings = field {
+          type = moduleSettingsType;
+          default = { };
+          description = ''
+            Settings to add as `module-arguments`.
 
-                  Escaping rules for spaces and square brackets are automatically applied.
+            ${moduleSettingsDescription}
+          '';
+        };
+      };
+    finalise =
+      { name, self, ... }:
+      {
+        inherit name;
+        # Formats an attrset of settings as args for use as `module-arguments`.
+        args = lib.concatLists (
+          lib.flip lib.mapAttrsToList self.settings (
+            name: value:
+            if lib.isBool value then
+              lib.optional value name
+            else
+              lib.optional (value != null) "${name}=${toString value}"
+          )
+        );
+      };
+  };
 
-                  {option}`settings` are automatically added as {option}`args`. It's recommended to use the {option}`settings` option whenever possible so that arguments can be overridden.
-                '';
-              };
-              settings = lib.mkOption {
-                type = moduleSettingsType;
-                default = { };
-                description = ''
-                  Settings to add as `module-arguments`.
-
-                  ${moduleSettingsDescription}
-                '';
-              };
-            };
-            config = {
-              inherit name;
-              # Formats an attrset of settings as args for use as `module-arguments`.
-              args = lib.concatLists (
-                lib.flip lib.mapAttrsToList config.settings (
-                  name: value:
-                  if lib.isBool value then
-                    lib.optional value name
-                  else
-                    lib.optional (value != null) "${name}=${toString value}"
-                )
-              );
-            };
-          }
-        )
-      );
-    };
+  mkRulesTypeField = type: {
+    # These options are experimental and subject to breaking changes without notice.
+    description = ''
+      PAM `${type}` rules for this service.
+
+      Attribute keys are the name of each rule.
+    '';
+    type = lib.types.attrsOf pamRuleType;
+    default = { };
+  };
 
   package = config.security.pam.package;
   parentConfig = config;
@@ -167,8 +169,9 @@ let
             You may freely use this option within `nixpkgs`, and future changes will account for those use sites.
             :::
           '';
-          type = lib.types.submodule {
-            options = lib.genAttrs [ "account" "auth" "password" "session" ] mkRulesTypeOption;
+          type = lib.types.record {
+            declarations = [ ./pam.nix ];
+            fields = lib.genAttrs [ "account" "auth" "password" "session" ] mkRulesTypeField;
           };
         };
 
