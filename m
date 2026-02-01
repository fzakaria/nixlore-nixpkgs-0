From: "haennetz" <johannes.kress@hotmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/(pretalx): add mail password from file
Date: Sun, 01 Feb 2026 13:59:56 +0000
Message-ID: <485942.patch.57de0b2d13a3@nixpkgs.nixlore.dev>
In-Reply-To: <485942@nixpkgs.nixlore.dev>
References: <485942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485942/commits/57de0b2d13a38b95380a937b1d64e716317fb6d9
X-GitHub-Login: Haennetz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mail password shouldn't be added as plain text because then it will
be stored in the nix store. With the file option we allow to use
something like sops
---
 nixos/modules/services/web-apps/pretalx.nix | 33 +++++++++++++++++++--
 1 file changed, 31 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/pretalx.nix b/nixos/modules/services/web-apps/pretalx.nix
index f1f56ffb0d51..4bf1006a6f0a 100644
--- a/nixos/modules/services/web-apps/pretalx.nix
+++ b/nixos/modules/services/web-apps/pretalx.nix
@@ -9,8 +9,18 @@
 let
   cfg = config.services.pretalx;
   format = pkgs.formats.ini { };
+  removeByPath = pathList: set:
+    lib.updateManyAttrsByPath [
+      {
+        path = lib.init pathList;
+        update = old:
+          lib.filterAttrs (n: v: n != (lib.last pathList)) old;
+       }
+     ] set;
+  removeEmptyByPath = pathList: set:
+    if (lib.attrByPath pathList {} set == {}) then (removeByPath pathList set) else set;
 
-  configFile = format.generate "pretalx.cfg" cfg.settings;
+  configFile = format.generate "pretalx.cfg" (removeEmptyByPath ["mail"] ( removeByPath [ "mail" "password_file"] cfg.settings ));
 
   inherit (cfg) finalPackage;
 
@@ -265,6 +275,16 @@ in
             };
           };
 
+          mail = {
+            password_file = lib.mkOption {
+              type = with lib.types; nullOr path;
+              default = null;
+              description = ''
+                Path to the secret file to read the mail password from
+              '';
+            };
+          };
+
           redis = {
             location = lib.mkOption {
               type = with lib.types; nullOr str;
@@ -469,7 +489,16 @@ in
               fi
             '';
           serviceConfig = {
-            ExecStart = "${lib.getExe' pythonEnv "gunicorn"} --bind unix:/run/pretalx/pretalx.sock ${cfg.gunicorn.extraArgs} pretalx.wsgi";
+            ExecStart = pkgs.writeShellScript "pretalx-start" ''
+              ${
+                if cfg.settings.mail.password_file != null then
+                  "export PRETALX_MAIL_PASSWORD=$(cat " + cfg.settings.mail.password_file + ")"
+                else
+                  ""
+              }
+              ${lib.getExe' pythonEnv "gunicorn"} --bind unix:/run/pretalx/pretalx.sock ${cfg.gunicorn.extraArgs} pretalx.wsgi
+            '';
+            # ExecStart = "${lib.getExe' pythonEnv "gunicorn"} --bind unix:/run/pretalx/pretalx.sock ${cfg.gunicorn.extraArgs} pretalx.wsgi";
             RuntimeDirectory = "pretalx";
           };
         };
