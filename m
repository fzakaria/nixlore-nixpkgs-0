From: "Benedikt Rips" <benedikt.rips@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/btrbk: add setting for CLI options
Date: Mon, 09 Mar 2026 22:53:12 +0000
Message-ID: <498378.patch.ee6d12abbe29@nixpkgs.nixlore.dev>
In-Reply-To: <498378@nixpkgs.nixlore.dev>
References: <498378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498378/commits/ee6d12abbe29b05a3f82240295f5aad8ee7bd7db
X-GitHub-Login: bmrips
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, the CLI options that are passed to `btrbk` are fixed. This
commit adds the `services.btrbk.instances.<name>.options` option to
specify additional CLI options.
---
 nixos/modules/services/backup/btrbk.nix | 29 +++++++++++++++++++++----
 1 file changed, 25 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/backup/btrbk.nix b/nixos/modules/services/backup/btrbk.nix
index 4b705b3fb88b..ed37046b587a 100644
--- a/nixos/modules/services/backup/btrbk.nix
+++ b/nixos/modules/services/backup/btrbk.nix
@@ -11,7 +11,6 @@ let
     concatMapStringsSep
     concatStringsSep
     filterAttrs
-    flatten
     getAttr
     isAttrs
     literalExpression
@@ -185,6 +184,24 @@ in
                   Setting it to null disables the timer, thus this instance can only be started manually.
                 '';
               };
+              options = mkOption {
+                description = ''
+                  Command line options to pass to {command}`btrbk`. See {manpage}`btrbk(1)` for the available
+                  options.
+                '';
+                example = {
+                  format = "table";
+                  preserve = true;
+                };
+                default = { };
+                type =
+                  with types;
+                  attrsOf (oneOf [
+                    bool
+                    int
+                    str
+                  ]);
+              };
               snapshotOnly = mkOption {
                 type = types.bool;
                 default = false;
@@ -365,9 +382,13 @@ in
           User = "btrbk";
           Group = "btrbk";
           Type = "oneshot";
-          ExecStart = "${pkgs.btrbk}/bin/btrbk -c /etc/btrbk/${name}.conf ${
-            if instance.snapshotOnly then "snapshot" else "run"
-          }";
+          ExecStart = lib.concatStringsSep " " (
+            [
+              "${pkgs.btrbk}/bin/btrbk -c /etc/btrbk/${name}.conf"
+              (if instance.snapshotOnly then "snapshot" else "run")
+            ]
+            ++ lib.optional (instance.options != { }) (lib.cli.toCommandLineShellGNU { } instance.options)
+          );
           Nice = cfg.niceness;
           IOSchedulingClass = cfg.ioSchedulingClass;
           StateDirectory = "btrbk";
