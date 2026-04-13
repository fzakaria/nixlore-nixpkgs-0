From: "lassulus" <git@lassul.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/services/service: add flags and flagFormat options
Date: Mon, 13 Apr 2026 14:56:32 +0000
Message-ID: <509595.patch.ba2d090fc272@nixpkgs.nixlore.dev>
In-Reply-To: <509595@nixpkgs.nixlore.dev>
References: <509595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509595/commits/ba2d090fc27235778cb2bc88e6291c4850496af5
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `process.flags` for declarative command-line flag generation
using `lib.cli.toCommandLine`, with per-flag ordering via valueMeta.
Add `process.flagFormat` to control flag rendering.
---
 lib/services/service.nix | 86 +++++++++++++++++++++++++++++++++++++++-
 lib/services/test.nix    |  3 +-
 2 files changed, 86 insertions(+), 3 deletions(-)

diff --git a/lib/services/service.nix b/lib/services/service.nix
index 1bcf0845f0d7..ef41a9852629 100644
--- a/lib/services/service.nix
+++ b/lib/services/service.nix
@@ -6,11 +6,13 @@
 # The module
 {
   lib,
+  config,
+  options,
   ...
 }:
 let
   inherit (lib) mkOption types;
-  pathOrStr = types.coercedTo types.path (x: "${x}") types.str;
+  pathOrStr = types.coercedTo types.path toString types.str;
 in
 {
   # https://nixos.org/manual/nixos/unstable/#modular-services
@@ -39,7 +41,7 @@ in
       visible = "shallow";
     };
     process = {
-      argv = lib.mkOption {
+      argv = mkOption {
         type = types.listOf pathOrStr;
         example = lib.literalExpression ''[ (lib.getExe config.package) "--nobackground" ]'';
         description = ''
@@ -47,8 +49,88 @@ in
           This is a raw command-line that should not contain any shell escaping.
           If expansion of environmental variables is required then use
           a shell script or `importas` from `pkgs.execline`.
+
+          When `flags` are set, the generated arguments are appended to `argv`.
+        '';
+      };
+      flagFormat = mkOption {
+        type = types.functionTo (types.attrsOf types.anything);
+        default = name: {
+          option = name;
+          sep = null;
+          explicitBool = false;
+        };
+        description = ''
+          Function mapping flag names to option format specs
+          for `lib.cli.toCommandLine`.
+
+          Receives the flag name and returns `{ option, sep, explicitBool, formatArg? }`.
+        '';
+        example = lib.literalExpression ''
+          name: {
+            option = name;
+            sep = "=";
+            explicitBool = false;
+          }
+        '';
+      };
+      flags = mkOption {
+        type = types.attrListWith {
+          elemType = types.nullOr (
+            types.oneOf [
+              types.bool
+              types.int
+              types.path
+              types.str
+            ]
+          );
+          asAttrs = true;
+        };
+        default = { };
+        description = ''
+          Flags to pass to the service process.
+          The key is the flag name (e.g. `"--port"`), the value is the flag value.
+
+          Each `name = value` pair is rendered via `lib.cli.toCommandLine`
+          using `flagFormat`.
+
+          - `null`: the flag is omitted (regardless of `flagFormat`)
+          - bool: rendered per `flagFormat.explicitBool`
+            - `explicitBool = false` (default): `true` emits the bare flag,
+              `false` is omitted
+            - `explicitBool = true`: both `true` and `false` are rendered as
+              explicit arguments via `flagFormat.formatArg`
+          - string / path / int: rendered as the option's argument, joined to the
+            option name per `flagFormat.sep` and stringified by
+            `flagFormat.formatArg`
+
+          To pass the same flag multiple times, use the list form with
+          repeated keys, e.g.
+          `[ { "--host" = "a"; } { "--host" = "b"; } ]`.
+
+          Use `lib.mkOrder` to influence ordering between flags
+          (lower = earlier, default 1000).
+
+          The generated arguments are appended to `argv`.
+        '';
+        example = lib.literalExpression ''
+          {
+            "--port" = "8080";
+            "--verbose" = true;
+            "--config" = lib.mkOrder 500 "/etc/foo.conf";
+          }
+          # or, for repeated flags:
+          [
+            { "--host" = "localhost"; }
+            { "--host" = "0.0.0.0"; }
+          ]
         '';
       };
     };
   };
+  config = {
+    process.argv = lib.modules.mapDefinitionValue (
+      attr: lib.cli.toCommandLine config.process.flagFormat attr
+    ) (lib.mkMerge options.process.flags.valueMeta.definitions);
+  };
 }
diff --git a/lib/services/test.nix b/lib/services/test.nix
index 65d05ceb39e9..d6d5108ec2c2 100644
--- a/lib/services/test.nix
+++ b/lib/services/test.nix
@@ -94,7 +94,8 @@ let
   filterEval =
     config:
     lib.optionalAttrs (config ? process) {
-      inherit (config) assertions warnings process;
+      inherit (config) assertions warnings;
+      process = { inherit (config.process) argv; };
     }
     // {
       services = lib.mapAttrs (k: filterEval) config.services;
