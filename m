From: "lassulus" <git@lassul.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lib/services/service: add flags and flagFormat options
Date: Sun, 26 Jul 2026 17:11:18 +0000
Message-ID: <546008.patch.85f295f5665e@nixpkgs.nixlore.dev>
In-Reply-To: <546008@nixpkgs.nixlore.dev>
References: <546008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546008/commits/85f295f5665e2d66ac5bb8af8d60e52389f8c5a6
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `process.flags` for declarative command-line flag generation
using `lib.cli.toCommandLine`, with per-flag ordering via valueMeta.
Add `process.flagFormat` to control flag rendering.
---
 lib/services/service.nix | 81 ++++++++++++++++++++++++++++++++++++++++
 1 file changed, 81 insertions(+)

diff --git a/lib/services/service.nix b/lib/services/service.nix
index 5911202547fe..63fe7a085ce5 100644
--- a/lib/services/service.nix
+++ b/lib/services/service.nix
@@ -49,6 +49,83 @@ in
           This is a raw command-line that should not contain any shell escaping.
           If expansion of environmental variables is required then use
           a shell script or `importas` from `pkgs.execline`.
+
+          When `flags` are set, the generated arguments are appended to `argv`.
+        '';
+      };
+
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
+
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
 
@@ -103,5 +180,9 @@ in
     process.reloadCommand = lib.mkIf (config.process.reloadSignal != null) (
       lib.mkDefault "${pkgs.coreutils}/bin/kill -${config.process.reloadSignal} $MAINPID"
     );
+
+    process.argv = lib.modules.mapDefinitionValue (
+      attr: lib.cli.toCommandLine config.process.flagFormat attr
+    ) (lib.mkMerge options.process.flags.valueMeta.definitions);
   };
 }
