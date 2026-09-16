From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/rundeck: fix module for rundeck 6.x
Date: Wed, 16 Sep 2026 08:59:00 +0000
Message-ID: <563823.patch.b063b8f9b2a6@nixpkgs.nixlore.dev>
In-Reply-To: <563823@nixpkgs.nixlore.dev>
References: <563823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563823/commits/b063b8f9b2a655f72cec13f1877522c3e4066ac2
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/rundeck.nix | 53 ++++++++++++++++++---
 nixos/tests/rundeck.nix                     | 46 +++++++++++-------
 2 files changed, 75 insertions(+), 24 deletions(-)

diff --git a/nixos/modules/services/web-apps/rundeck.nix b/nixos/modules/services/web-apps/rundeck.nix
index 71526d651a82..385315381df5 100644
--- a/nixos/modules/services/web-apps/rundeck.nix
+++ b/nixos/modules/services/web-apps/rundeck.nix
@@ -12,6 +12,13 @@ let
   scheme = if cfg.ssl.enable then "https" else "http";
 
   configFile = settingsFormat.generate "rundeck-config.properties" cfg.settings;
+
+  jaasLoginModuleClass =
+    if lib.versionAtLeast cfg.package.version "6" then
+      "org.rundeck.jaas.PropertyFileLoginModule"
+    else
+      "org.eclipse.jetty.jaas.spi.PropertyFileLoginModule";
+
   frameworkFile = settingsFormat.generate "framework.properties" cfg.frameworkSettings;
 
   realmFile = pkgs.writeText "realm.properties" ''
@@ -133,7 +140,43 @@ in
 
       aclPolicies = lib.mkOption {
         type = lib.types.attrsOf lib.types.str;
-        default = { };
+        default = {
+          "admin.aclpolicy" = ''
+            description: Admin, all access.
+            context:
+              project: '.*'
+            for:
+              resource:
+                - allow: '*'
+              adhoc:
+                - allow: '*'
+              job:
+                - allow: '*'
+              node:
+                - allow: '*'
+              runner:
+                - allow: '*'
+            by:
+              group: admin
+
+            ---
+
+            description: Admin, all access.
+            context:
+              application: 'rundeck'
+            for:
+              resource:
+                - allow: '*'
+              project:
+                - allow: '*'
+              project_acl:
+                - allow: '*'
+              storage:
+                - allow: '*'
+            by:
+              group: admin
+          '';
+        };
         description = "ACL policies for Rundeck, where the attribute name is the filename and the value is the policy content";
         example = lib.literalExpression ''
           {
@@ -493,9 +536,9 @@ in
       group = cfg.group;
       text = ''
         RDpropertyfilelogin {
-          org.eclipse.jetty.jaas.spi.PropertyFileLoginModule required
+          ${jaasLoginModuleClass} required
           debug="true"
-          file="/etc/rundeck/realm.properties";
+          file="${cfg.configDir}/realm.properties";
         };
       '';
     };
@@ -631,9 +674,7 @@ in
           replaceSecret "@SERVER_UUID@" "${cfg.dataDir}/.uuid" "${cfg.configDir}/framework.properties"
         )}
 
-        if [ -f ${cfg.dataDir}/etc/framework.properties ]; then
-          install -m 0640 ${cfg.configDir}/framework.properties ${cfg.dataDir}/etc/framework.properties
-        fi
+        install -C -m 0640 ${cfg.configDir}/framework.properties ${cfg.dataDir}/etc/framework.properties
 
         ${lib.concatStringsSep "\n" (
           lib.mapAttrsToList (
diff --git a/nixos/tests/rundeck.nix b/nixos/tests/rundeck.nix
index 8bfd209816f3..2d5af3db0377 100644
--- a/nixos/tests/rundeck.nix
+++ b/nixos/tests/rundeck.nix
@@ -12,6 +12,13 @@
           group = "rundeck";
         };
 
+        environment.etc."rundeck-tokens.properties" = {
+          text = "testadmin: nixostesttoken,admin";
+          mode = "0400";
+          user = "rundeck";
+          group = "rundeck";
+        };
+
         services.rundeck = {
           enable = true;
           serverHostname = "rundeck";
@@ -20,6 +27,7 @@
           serverPort = 4441;
           database.type = "h2";
           openFirewall = true;
+          frameworkSettings."rundeck.tokens.file" = "/etc/rundeck-tokens.properties";
         };
 
         environment.systemPackages = with pkgs; [
@@ -32,17 +40,8 @@
   testScript = ''
     start_all()
 
-    def login_and_verify_api(machine, host, port, user, password, timeout=300):
-        """Authenticate via Rundeck form login and verify API access."""
-        machine.wait_until_succeeds(
-            f"curl -s -c /tmp/cookies -L"
-            f" -d 'j_username={user}&j_password={password}'"
-            f" http://{host}:{port}/j_security_check -o /dev/null"
-            f" && curl -s -b /tmp/cookies -H 'Accept: application/json'"
-            f" http://{host}:{port}/api/26/system/info"
-            f" | jq -e '.system.rundeck.version'",
-            timeout=timeout,
-        )
+    api = "http://rundeck:4441/api/26"
+    token = "-H 'X-Rundeck-Auth-Token: nixostesttoken' -H 'Accept: application/json'"
 
     def properties(machine, path):
         return machine.succeed(f"cat {path}").replace("\\", "").replace(" = ", "=")
@@ -90,21 +89,32 @@
             "[ \"$(stat -c %U /etc/rundeck/realm.properties)\" = rundeck ]"
         )
 
-    with subtest("API authentication via form login"):
-        login_and_verify_api(rundeck, "rundeck", 4441, "testadmin", "testpassword")
+    with subtest("Form login accepts realm credentials"):
+        rundeck.wait_until_succeeds(
+            "curl -s -o /dev/null -w '%{url_effective}' -c /tmp/login-cookies -L"
+            " -d 'j_username=testadmin&j_password=testpassword'"
+            " http://rundeck:4441/j_security_check"
+            " | grep -qvE 'error|login'",
+            timeout=300,
+        )
+
+    with subtest("API authentication via static token"):
+        rundeck.wait_until_succeeds(
+            f"curl -s {token} {api}/system/info"
+            " | jq -e '.system.rundeck.version'",
+            timeout=300,
+        )
 
         rundeck.succeed(
-            "curl -s -b /tmp/cookies -X POST"
-            " -H 'Accept: application/json'"
+            f"curl -s {token} -X POST"
             " -H 'Content-Type: application/json'"
             " -d '{\"name\":\"test-project\",\"config\":{}}'"
-            " http://rundeck:4441/api/26/projects"
+            f" {api}/projects"
             " | jq -e '.name == \"test-project\"'"
         )
 
         rundeck.succeed(
-            "curl -s -b /tmp/cookies -H 'Accept: application/json'"
-            " http://rundeck:4441/api/26/projects"
+            f"curl -s {token} {api}/projects"
             " | jq -e 'any(.[]; .name == \"test-project\")'"
         )
   '';
