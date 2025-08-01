From: "49016" <49016@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] lib.modules: Add hint when using `config` in `imports`
Date: Fri, 01 Aug 2025 19:48:58 +0000
Message-ID: <430204.patch.7a787e122bb7@nixpkgs.nixlore.dev>
In-Reply-To: <430204@nixpkgs.nixlore.dev>
References: <430204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430204/commits/7a787e122bb704cf5a889ccdb3e1fcd773480f49
X-GitHub-Login: 49016
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 36a2ee5c4181..437f8298a58e 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -637,6 +637,15 @@ let
     key: f:
     args@{ config, ... }:
     let
+      importHint =
+        name:
+        if name == "config" then
+          "\n\n"
+          + ''
+            … If you get an infinite recursion here, you probably reference `config`
+              in `imports`. This is not supported; consider using mkEnableOption.''
+        else
+          "";
       # Module arguments are resolved in a strict manner when attribute set
       # deconstruction is used.  As the arguments are now defined with the
       # config._module.args option, the strictness used on the attribute
@@ -649,7 +658,7 @@ let
       # a module will resolve strictly the attributes used as argument but
       # not their values.  The values are forwarding the result of the
       # evaluation of the option.
-      context = name: ''while evaluating the module argument `${name}' in "${key}":'';
+      context = name: ''while evaluating the module argument `${name}' in "${key}":${importHint name}'';
       extraArgs = mapAttrs (
         name: _: addErrorContext (context name) (args.${name} or config._module.args.${name})
       ) (functionArgs f);
