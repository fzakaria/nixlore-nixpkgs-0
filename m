From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/kavita: optionally symlink default e-mail templates
Date: Wed, 02 Sep 2026 01:00:58 +0000
Message-ID: <558963.patch.c91f091cf5c2@nixpkgs.nixlore.dev>
In-Reply-To: <558963@nixpkgs.nixlore.dev>
References: <558963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558963/commits/c91f091cf5c2e620083f9cf43e756d7e6121519c
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* new installations will automatically symlink upstream default e-mail
  templates, however existing installations that _may_ have custom
  templates will not be replaced/removed
    https://github.com/NixOS/nixpkgs/pull/558963#discussion_r4174243917
    https://github.com/NixOS/nixpkgs/pull/558963#discussion_r4174242079
* verify existing files not overridden in nixos vm tests
    https://github.com/NixOS/nixpkgs/pull/558963#discussion_r4174245726

Related to: #558959
---
 nixos/modules/services/web-apps/kavita.nix |  1 +
 nixos/tests/kavita.nix                     | 47 +++++++++++++++++-----
 2 files changed, 39 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/web-apps/kavita.nix b/nixos/modules/services/web-apps/kavita.nix
index bd42fb0885b3..21f98f47ae21 100644
--- a/nixos/modules/services/web-apps/kavita.nix
+++ b/nixos/modules/services/web-apps/kavita.nix
@@ -103,6 +103,7 @@ in
     systemd.tmpfiles.rules = [
       "d '${cfg.dataDir}'        0750 ${cfg.user} ${cfg.user} - -"
       "d '${cfg.dataDir}/config' 0750 ${cfg.user} ${cfg.user} - -"
+      "L '${cfg.dataDir}/EmailTemplates' - - - - ${cfg.package}/lib/kavita/backend/EmailTemplates/"
     ];
 
     users = {
diff --git a/nixos/tests/kavita.nix b/nixos/tests/kavita.nix
index 6749c98f4d83..bfb2f32a65eb 100644
--- a/nixos/tests/kavita.nix
+++ b/nixos/tests/kavita.nix
@@ -1,32 +1,53 @@
 { pkgs, ... }:
+let
+  emailTemplDir = "/var/lib/kavita/EmailTemplates";
+in
 {
   name = "kavita";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ misterio77 ];
+  meta = with pkgs.kavita; {
+    inherit (meta) maintainers;
   };
 
-  nodes = {
-    kavita =
-      { config, pkgs, ... }:
-      {
+  nodes =
+    let
+      key = "d26ba694b455271a8872415830fb7b5c58f8da98f9ef7f58b2ca4c34bd406512";
+    in
+    {
+      kavita = {
         services.kavita = {
           enable = true;
-          tokenKeyFile = builtins.toFile "kavita.key" "d26ba694b455271a8872415830fb7b5c58f8da98f9ef7f58b2ca4c34bd406512";
+          tokenKeyFile = builtins.toFile "kavita.key" key;
         };
       };
-  };
+      has_template =
+        { config, ... }:
+        let
+          u = config.services.kavita.user;
+        in
+        {
+          services.kavita = {
+            enable = true;
+            tokenKeyFile = builtins.toFile "kavita.key" key;
+          };
+          systemd.tmpfiles.rules = [
+            "d ${emailTemplDir} 0750 ${u} ${u} - -"
+            "f ${emailTemplDir}/EmailTest.html 0750 ${u} ${u} - <tr><p>{{email.email-test.description}}</p></tr>"
+          ];
+        };
+    };
 
   testScript =
     let
       regUrl = "http://kavita:5000/api/Account/register";
       loginUrl = "http://kavita:5000/api/Account/login";
       localeUrl = "http://kavita:5000/api/locale";
+      fileCountCommand = "ls ${emailTemplDir} | wc -l";
     in
     ''
       import json
 
-      kavita.start
       kavita.wait_for_unit("kavita.service")
+      has_template.wait_for_unit("kavita.service")
 
       # Check that static assets are working
       kavita.wait_until_succeeds("curl http://kavita:5000/site.webmanifest | grep Kavita")
@@ -41,5 +62,13 @@
       # Check list of locales
       locales = json.loads(kavita.succeed(f"curl -fX GET ${localeUrl} -H 'Authorization: Bearer {session['token']}'"))
       assert len(locales) > 0, "expected a list of locales"
+
+      with subtest("`${emailTemplDir}` should be prepopulated with upstream email templates"):
+          files = int(kavita.succeed("${fileCountCommand}").strip())
+          t.assertTrue(files > 1, "`${emailTemplDir}` does not contain more than 1 file [actual: %f]" % (files))
+
+      with subtest("server with e-mail templates in `${emailTemplDir}` should not be overwritten"):
+          files = int(has_template.succeed("${fileCountCommand}").strip())
+          t.assertEqual(1, files, "`${emailTemplDir}` does not contain exactly 1 file [actual: %f]" % (files))
     '';
 }
