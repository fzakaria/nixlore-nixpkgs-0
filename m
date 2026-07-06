From: "BiggestGoos" <gustav@fagerlind.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/pam: add globalRules option
Date: Mon, 06 Jul 2026 16:44:46 +0000
Message-ID: <539011.patch.2ec02912a3de@nixpkgs.nixlore.dev>
In-Reply-To: <539011@nixpkgs.nixlore.dev>
References: <539011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539011/commits/2ec02912a3def4f08991f611ccd8a4052fd45c43
X-GitHub-Login: BiggestGoos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `globalRules` option to `security.pam`. This allows setting rules
for all `security.pam.services`.
---
 nixos/modules/security/pam.nix | 45 ++++++++++++++++++++++++++++------
 1 file changed, 38 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index d9ac409599f6..ef2a247d66be 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -911,13 +911,19 @@ let
                     } # ${rule.name} (order ${toString rule.order})"
                   )
                   (
-                    sort (
-                      a: b:
-                      if a.order != b.order then
-                        a.order < b.order
-                      else
-                        throw "security.pam.services.${name}.rules.${type}: rules '${a.name}' and '${b.name}' cannot have the same order value (${toString a.order})"
-                    ) (filter (rule: rule.enable) (attrValues cfg.rules.${type}))
+                    sort
+                      (
+                        a: b:
+                        if a.order != b.order then
+                          a.order < b.order
+                        else
+                          throw "security.pam.services.${name}.rules.${type}: rules '${a.name}' and '${b.name}' cannot have the same order value (${toString a.order})"
+                      )
+                      (
+                        filter (rule: rule.enable) (
+                          attrValues (config.security.pam.globalRules.${type} // cfg.rules.${type}) # Global rules can be overriden by defining rule with same name
+                        )
+                      )
                   )
               );
           in
@@ -1911,6 +1917,31 @@ in
       '';
     };
 
+    security.pam.globalRules = lib.mkOption {
+      # This option is experimental and subject to breaking changes without notice.
+      visible = false;
+
+      description = ''
+        PAM rules for all services.
+
+        These rules will be used by all services. If a service defines a rule with the same name,
+        the global rule will be overriden.
+
+        ::: {.warning}
+        This option and its suboptions are experimental and subject to breaking changes without notice.
+
+        If you use this option in your system configuration, you will need to manually monitor this module for any changes. Otherwise, failure to adjust your configuration properly could lead to you being locked out of your system, or worse, your system could be left wide open to attackers.
+
+        If you share configuration examples that use this option, you MUST include this warning so that users are informed.
+
+        You may freely use this option within `nixpkgs`, and future changes will account for those use sites.
+        :::
+      '';
+      type = lib.types.submodule {
+        options = lib.genAttrs [ "account" "auth" "password" "session" ] mkRulesTypeOption;
+      };
+    };
+
     security.pam.services = lib.mkOption {
       default = { };
       type = with lib.types; attrsOf (submodule pamOpts);
