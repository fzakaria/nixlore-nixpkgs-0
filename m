From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] lib.options.optionAttrSetToDocList: add `visible = "transparent"`
Date: Wed, 10 Sep 2025 13:54:34 +0000
Message-ID: <441782.patch.6c2044247912@nixpkgs.nixlore.dev>
In-Reply-To: <441782@nixpkgs.nixlore.dev>
References: <441782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441782/commits/6c2044247912f9531ed1529623f8dd110d9b929f
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows marking an option as invisible, without excluding its sub-options.

In practice, this is similar to `visible = true; internal = true;`,
however it is more explicit and less reliant on implementation details.
---
 lib/options.nix    |  6 ++++--
 lib/tests/misc.nix | 16 ++++++++++++++++
 2 files changed, 20 insertions(+), 2 deletions(-)

diff --git a/lib/options.nix b/lib/options.nix
index 95802fa5c2c5..40fcca647385 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -116,6 +116,7 @@ rec {
       : Optional, whether the option and/or sub-options show up in the manual.
         Use false to hide the option and any sub-options from submodules.
         Use "shallow" to hide only sub-options.
+        Use "transparent" to hide this option, but not its sub-options.
         Default: true.
 
       `readOnly`
@@ -575,13 +576,14 @@ rec {
       opt:
       let
         name = showOption opt.loc;
+        visible = opt.visible or true;
         docOption = {
           loc = opt.loc;
           inherit name;
           description = opt.description or null;
           declarations = filter (x: x != unknownModule) opt.declarations;
           internal = opt.internal or false;
-          visible = if (opt ? visible && opt.visible == "shallow") then true else opt.visible or true;
+          visible = if isBool visible then visible else visible == "shallow";
           readOnly = opt.readOnly or false;
           type = opt.type.description or "unspecified";
         }
@@ -604,7 +606,7 @@ rec {
             ss = opt.type.getSubOptions opt.loc;
           in
           if ss != { } then optionAttrSetToDocList' opt.loc ss else [ ];
-        subOptionsVisible = docOption.visible && opt.visible or null != "shallow";
+        subOptionsVisible = if isBool visible then visible else visible == "transparent";
       in
       # To find infinite recursion in NixOS option docs:
       # builtins.trace opt.loc
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 92525b8caa40..a9c78defdffb 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -3232,6 +3232,10 @@ runTests {
                 type = lib.types.submodule submodule;
                 visible = "shallow";
               };
+              transparent = lib.mkOption {
+                type = lib.types.submodule submodule;
+                visible = "transparent";
+              };
               "true" = lib.mkOption {
                 type = lib.types.submodule submodule;
                 visible = true;
@@ -3268,6 +3272,18 @@ runTests {
         visible = true;
         internal = false;
       };
+      transparent = {
+        visible = false;
+        internal = false;
+      };
+      "transparent.foo" = {
+        visible = true;
+        internal = false;
+      };
+      "transparent.<name>.bar" = {
+        visible = true;
+        internal = false;
+      };
       "true" = {
         visible = true;
         internal = false;
