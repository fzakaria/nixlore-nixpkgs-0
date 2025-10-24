From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] top-level: simplify config module
Date: Fri, 24 Oct 2025 09:21:53 +0000
Message-ID: <455182.patch.d1ac9ac163ba@nixpkgs.nixlore.dev>
In-Reply-To: <455182@nixpkgs.nixlore.dev>
References: <455182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455182/commits/d1ac9ac163ba038c73493f10f6305c23163381ff
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove the manual check for whether `config` is a function and the
explicit application of `{ pkgs }`. Instead, import the module
directly and provide `pkgs` via `specialArgs`.

Use `specialArgs.pkgs` instead of `_module.args.pkgs` to avoid
potential recursion issues. There should be no need to define a
different `pkgs` within `configEval`.

This will fail in the edge case where `config` is a module function
accepting `{ pkgs }:` instead of `{ pkgs, ... }:`, since the module
system always applies certain arguments such as `lib` and `specialArgs`.

Unfortunately, there is no way to detect this failure mode because:
1. `builtins.functionArgs` doesn't distinguish between `{ pkgs }:`
   and `{ pkgs, ... }`
2. `tryEval` can't catch the "unexpected argument 'foo'" error.
---
 doc/release-notes/rl-2511.section.md | 14 ++++++++++++++
 pkgs/top-level/default.nix           | 16 +++-------------
 2 files changed, 17 insertions(+), 13 deletions(-)

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index f83792f0a3cd..159065971db3 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -26,6 +26,20 @@
 
 - The minimum version of Nix required to evaluate Nixpkgs has been raised from 2.3 to 2.18.
 
+- Nixpkgs `config` can no longer be supplied as a function without `...`. \
+  If you were previously using:
+  ```nix
+  config = { pkgs }: { /* config */ };
+  ```
+  you should switch to:
+  ```nix
+  config = { pkgs, ... }: { /* config */ };
+  ```
+  Otherwise, you will see an error like:
+  ```
+  error: function 'config' called with unexpected argument 'config'
+  ```
+
 - `mono4` and `mono5` have been removed. Use `mono6` or `mono` instead.
 
 - Everything related to `bower` was removed, as it is deprecated and not used by anything in nixpkgs.
diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index 12329d0af82f..761bef32a069 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -27,7 +27,7 @@
   # The system packages will ultimately be run on.
   crossSystem ? localSystem,
 
-  # Allow a configuration attribute set to be passed in as an argument.
+  # Allow a configuration module to be passed in as an argument.
   config ? { },
 
   # Temporary hack to let Nixpkgs forbid internal use of `lib.fileset`
@@ -111,22 +111,12 @@ let
     in
     if crossSystem0 == null || lib.systems.equals system localSystem then localSystem else system;
 
-  # Allow both:
-  # { /* the config */ } and
-  # { pkgs, ... } : { /* the config */ }
-  config1 = if lib.isFunction config0 then config0 { inherit pkgs; } else config0;
-
   configEval = lib.evalModules {
     modules = [
       ./config.nix
-      (
-        { options, ... }:
-        {
-          _file = "nixpkgs.config";
-          config = config1;
-        }
-      )
+      (lib.modules.setDefaultModuleLocation "nixpkgs.config" config0)
     ];
+    specialArgs = { inherit pkgs; };
     class = "nixpkgsConfig";
   };
 
