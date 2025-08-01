From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] lib.modules: Generalize the import hint to _module.args
Date: Fri, 01 Aug 2025 19:49:00 +0000
Message-ID: <430204.patch.9dad048f2118@nixpkgs.nixlore.dev>
In-Reply-To: <430204@nixpkgs.nixlore.dev>
References: <430204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430204/commits/9dad048f2118dd8678b8fbf69b7355b9a399d3cf
X-GitHub-Login: 49016
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix      | 14 +++-----------
 lib/tests/modules.sh |  4 ++--
 2 files changed, 5 insertions(+), 13 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 437f8298a58e..d723bf1656f2 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -254,11 +254,12 @@ let
                   inherit
                     lib
                     options
-                    config
                     specialArgs
                     ;
                   _class = class;
                   _prefix = prefix;
+                  config = builtins.addErrorContext "If you get an infinite recursion here, you probably reference `config`
+              in `imports`. This is not supported; consider using mkEnableOption." config;
                 }
                 // specialArgs
               );
@@ -637,15 +638,6 @@ let
     key: f:
     args@{ config, ... }:
     let
-      importHint =
-        name:
-        if name == "config" then
-          "\n\n"
-          + ''
-            … If you get an infinite recursion here, you probably reference `config`
-              in `imports`. This is not supported; consider using mkEnableOption.''
-        else
-          "";
       # Module arguments are resolved in a strict manner when attribute set
       # deconstruction is used.  As the arguments are now defined with the
       # config._module.args option, the strictness used on the attribute
@@ -658,7 +650,7 @@ let
       # a module will resolve strictly the attributes used as argument but
       # not their values.  The values are forwarding the result of the
       # evaluation of the option.
-      context = name: ''while evaluating the module argument `${name}' in "${key}":${importHint name}'';
+      context = name: ''while evaluating the module argument `${name}' in "${key}":'';
       extraArgs = mapAttrs (
         name: _: addErrorContext (context name) (args.${name} or config._module.args.${name})
       ) (functionArgs f);
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 8b021ab6980a..a4aa5201715c 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -315,8 +315,8 @@ checkConfigOutput '^true$' "$@" ./define-_module-args-custom.nix
 # Check that using _module.args on imports cause infinite recursions, with
 # the proper error context.
 set -- "$@" ./define-_module-args-custom.nix ./import-custom-arg.nix
-checkConfigError 'while evaluating the module argument .*custom.* in .*import-custom-arg.nix.*:' "$@"
-checkConfigError 'infinite recursion encountered' "$@"
+REQUIRE_INFINITE_RECURSION_HINT=1 checkConfigError 'while evaluating the module argument .*custom.* in .*import-custom-arg.nix.*:' "$@"
+REQUIRE_INFINITE_RECURSION_HINT=1 checkConfigError 'infinite recursion encountered' "$@"
 
 # Check _module.check.
 set -- config.enable ./declare-enable.nix ./define-enable.nix ./define-attrsOfSub-foo.nix
