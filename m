From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] lib/modules/applyModuleArgs: inline let binding
Date: Wed, 04 Nov 2026 06:37:55 +0000
Message-ID: <583020.patch.cfffa65d8c0c@nixpkgs.nixlore.dev>
In-Reply-To: <583020@nixpkgs.nixlore.dev>
References: <583020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583020/commits/cfffa65d8c0c0bf2d2ffb266eb5421399308e733
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 43 +++++++++++++++++++++----------------------
 1 file changed, 21 insertions(+), 22 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index a82b864e9255..9498702dcdcf 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -727,23 +727,28 @@ let
   applyModuleArgsIfFunction =
     key: f: args@{ config, ... }: if isFunction f then applyModuleArgs args key f else f;
 
+  # Module arguments are resolved in a strict manner when attribute set
+  # deconstruction is used.  As the arguments are now defined with the
+  # config._module.args option, the strictness used on the attribute
+  # set argument would cause an infinite loop, if the result of the
+  # option is given as argument.
+  #
+  # To work-around the strictness issue on the deconstruction of the
+  # attributes set argument, we create a new attribute set which is
+  # constructed to satisfy the expected set of attributes.  Thus calling
+  # a module will resolve strictly the attributes used as argument but
+  # not their values.  The values are forwarding the result of the
+  # evaluation of the option.
   applyModuleArgs =
     args@{ config, ... }:
     key: f:
-    let
-      # Module arguments are resolved in a strict manner when attribute set
-      # deconstruction is used.  As the arguments are now defined with the
-      # config._module.args option, the strictness used on the attribute
-      # set argument would cause an infinite loop, if the result of the
-      # option is given as argument.
-      #
-      # To work-around the strictness issue on the deconstruction of the
-      # attributes set argument, we create a new attribute set which is
-      # constructed to satisfy the expected set of attributes.  Thus calling
-      # a module will resolve strictly the attributes used as argument but
-      # not their values.  The values are forwarding the result of the
-      # evaluation of the option.
-      extraArgs = mapAttrs (
+    f (
+      # Note: we append in the opposite order such that we can add an error
+      # context on the explicit arguments of "args" too. This update
+      # operator is used to make the "args@{ ... }: with args.lib;" notation
+      # works.
+      args
+      // mapAttrs (
         name: _:
         addErrorContext ''while evaluating the module argument `${name}' in "${key}":'' (
           args.${name} or (addErrorContext
@@ -751,14 +756,8 @@ let
             config._module.args.${name}
           )
         )
-      ) (functionArgs f);
-
-      # Note: we append in the opposite order such that we can add an error
-      # context on the explicit arguments of "args" too. This update
-      # operator is used to make the "args@{ ... }: with args.lib;" notation
-      # works.
-    in
-    f (args // extraArgs);
+      ) (functionArgs f)
+    );
 
   /**
     Merge a list of modules.  This will recurse over the option
