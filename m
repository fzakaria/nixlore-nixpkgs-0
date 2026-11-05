From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] lib/modules/mergeModules: inline attrs check for `config`
Date: Thu, 05 Nov 2026 08:13:53 +0000
Message-ID: <583510.patch.3d8f3041ebd3@nixpkgs.nixlore.dev>
In-Reply-To: <583510@nixpkgs.nixlore.dev>
References: <583510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583510/commits/3d8f3041ebd34f8df5f66ec6bfcf3bd5fc591eab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could probably drop this at some point in the future - but for now,
inlining it prevents the need to iterate again.
---
 lib/modules.nix | 65 +++++++++++++++++++++++++++++++------------------
 1 file changed, 41 insertions(+), 24 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 6f152c375930..52f1b0977060 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -798,7 +798,16 @@ let
         m:
         map (config: {
           file = m._file;
-          inherit config;
+          config =
+            if isAttrs config then
+              config
+            else
+              throw (
+                messages.non_attrs_config {
+                  inherit config prefix;
+                  file = m._file;
+                }
+              );
         }) (pushDownProperties m.config)
       ) modules
     );
@@ -828,26 +837,6 @@ let
         ) modules
       );
 
-      # The root of any module definition must be an attrset.
-      checkedConfigs =
-        assert all (
-          c:
-          # TODO: I have my doubts that this error would occur when option definitions are not matched.
-          #       The implementation of this check used to be tied to a superficially similar check for
-          #       options, so maybe that's why this is here.
-          isAttrs c.config
-          || throw ''
-            In module `${c.file}', you're trying to define a value of type `${typeOf c.config}'
-            rather than an attribute set for the option
-            `${concatStringsSep "." prefix}'!
-
-            This usually happens if `${concatStringsSep "." prefix}' has option
-            definitions inside that are not matched. Please check how to properly define
-            this option by e.g. referring to `man 5 configuration.nix'!
-          ''
-        ) configs;
-        configs;
-
       # an attrset 'name' => list of submodules that define ‘name’.
       pushedDownDefinitionsByName = zipAttrsWith (n: concatLists) (
         map (
@@ -856,10 +845,20 @@ let
             n: value:
             map (config: {
               inherit (module) file;
-              inherit config;
+              config =
+                if isAttrs config then
+                  config
+                else
+                  throw (
+                    messages.non_attrs_config {
+                      inherit config;
+                      prefix = prefix ++ [ n ];
+                      file = module.file;
+                    }
+                  );
             }) (pushDownProperties value)
           ) module.config
-        ) checkedConfigs
+        ) configs
       );
       # extract the definitions for each loc
       rawDefinitionsByName = zipAttrs (
@@ -869,7 +868,7 @@ let
             inherit (module) file;
             inherit value;
           }) module.config
-        ) checkedConfigs
+        ) configs
       );
 
       # Convert an option tree decl to a submodule option decl
@@ -2430,6 +2429,24 @@ let
 
     in
     {
+      # TODO: I have my doubts that this error would occur when option definitions are not matched.
+      #       The implementation of this check used to be tied to a superficially similar check for
+      #       options, so maybe that's why this is here.
+      non_attrs_config =
+        {
+          file,
+          config,
+          prefix,
+        }:
+        ''
+          In module `${file}', you're trying to define a value of type `${typeOf config}'
+          rather than an attribute set for the option
+          `${concatStringsSep "." prefix}'!
+
+          This usually happens if `${concatStringsSep "." prefix}' has option
+          definitions inside that are not matched. Please check how to properly define
+          this option by e.g. referring to `man 5 configuration.nix'!
+        '';
 
       /**
         When load a value with a (wrong) _type as a module
