From: "Casey Link" <14830+Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/davis: warn about missing WebDAV storage configuration
Date: Thu, 05 Nov 2026 09:49:15 +0000
Message-ID: <583543.patch.15082c9919f4@nixpkgs.nixlore.dev>
In-Reply-To: <583543@nixpkgs.nixlore.dev>
References: <583543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583543/commits/15082c9919f44aed36b6a656ab1234709d312a3c
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #567240
Assisted-by: Pi (gpt-6-astra)
---
 nixos/doc/manual/redirects.json           |   3 +
 nixos/modules/services/web-apps/davis.md  |  32 ++++
 nixos/modules/services/web-apps/davis.nix |  30 +++-
 nixos/tests/davis.nix                     | 198 ++++++++++++++++++----
 4 files changed, 225 insertions(+), 38 deletions(-)

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 98828f5ce920..258938e8f94c 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -1170,6 +1170,9 @@
   "module-services-davis-basic-usage": [
     "index.html#module-services-davis-basic-usage"
   ],
+  "module-services-davis-webdav": [
+    "index.html#module-services-davis-webdav"
+  ],
   "module-services-draupnir": [
     "index.html#module-services-draupnir"
   ],
diff --git a/nixos/modules/services/web-apps/davis.md b/nixos/modules/services/web-apps/davis.md
index d654f2fd7f43..aa7d293d7851 100644
--- a/nixos/modules/services/web-apps/davis.md
+++ b/nixos/modules/services/web-apps/davis.md
@@ -31,3 +31,35 @@ After that, `davis` can be deployed like this:
 This deploys Davis using a sqlite database running out of `/var/lib/davis`.
 
 Logs can be found in `/var/lib/davis/var/log/`.
+
+## Configure WebDAV storage {#module-services-davis-webdav}
+
+This module does not create WebDAV storage directories. Set the paths through
+`services.davis.config`, create the directories, and give the service write
+access. This example uses `/srv/webdav`, outside `services.davis.dataDir`:
+
+```nix
+{ config, ... }:
+let
+  cfg = config.services.davis;
+in
+{
+  services.davis.config = {
+    WEBDAV_ENABLED = true;
+    WEBDAV_TMP_DIR = "/srv/webdav/tmp";
+    WEBDAV_PUBLIC_DIR = "/srv/webdav/public";
+  };
+  systemd.tmpfiles.rules = [
+    "d /srv/webdav        0700 ${cfg.user} ${cfg.group} - -"
+    "d /srv/webdav/tmp    0700 ${cfg.user} ${cfg.group} - -"
+    "d /srv/webdav/public 0700 ${cfg.user} ${cfg.group} - -"
+  ];
+  systemd.services.phpfpm-davis.serviceConfig.ReadWritePaths = [ "/srv/webdav" ];
+}
+```
+
+PHP-FPM already has write access to `services.davis.dataDir`. For storage under
+that directory, the extra `ReadWritePaths` entry is not necessary.
+
+See the [Davis documentation](https://github.com/tchapi/davis#configuration)
+for directory settings and file access rules.
diff --git a/nixos/modules/services/web-apps/davis.nix b/nixos/modules/services/web-apps/davis.nix
index 498f5383b3eb..8da8435441bd 100644
--- a/nixos/modules/services/web-apps/davis.nix
+++ b/nixos/modules/services/web-apps/davis.nix
@@ -314,6 +314,34 @@ in
           message = "services.davis.mail.dsn and services.davis.mail.dsnFile cannot both be set.";
         }
       ];
+      warnings =
+        lib.optional
+          (
+            lib.elem cfg.config.WEBDAV_ENABLED [
+              true
+              "true"
+            ]
+            &&
+              lib.any
+                (
+                  name:
+                  lib.elem (filteredConfig.${name} or null) [
+                    null
+                    ""
+                  ]
+                )
+                [
+                  "WEBDAV_TMP_DIR"
+                  "WEBDAV_PUBLIC_DIR"
+                ]
+          )
+          ''
+            services.davis: WebDAV is enabled without explicit storage paths.
+            Set services.davis.config.WEBDAV_TMP_DIR and services.davis.config.WEBDAV_PUBLIC_DIR.
+            Create those directories and give the Davis service user write access.
+            For paths outside services.davis.dataDir, also set
+            systemd.services.phpfpm-davis.serviceConfig.ReadWritePaths.
+          '';
       services.davis.config = {
         APP_ENV = "prod";
         APP_CACHE_DIR = "${cfg.dataDir}/var/cache";
@@ -325,7 +353,7 @@ in
         ADMIN_LOGIN = cfg.adminLogin;
         ADMIN_PASSWORD._secret = cfg.adminPasswordFile;
         APP_TIMEZONE = config.time.timeZone;
-        WEBDAV_ENABLED = false;
+        WEBDAV_ENABLED = lib.mkDefault false;
         CALDAV_ENABLED = true;
         CARDDAV_ENABLED = true;
       }
diff --git a/nixos/tests/davis.nix b/nixos/tests/davis.nix
index 4aa666dede95..958de6baf56e 100644
--- a/nixos/tests/davis.nix
+++ b/nixos/tests/davis.nix
@@ -1,15 +1,38 @@
 {
   pkgs,
   config,
+  lib,
   ...
 }:
+let
+  warns =
+    settings:
+    lib.any (lib.hasInfix "services.davis: WebDAV") (
+      (import ../lib/eval-config.nix {
+        inherit pkgs;
+        system = pkgs.stdenv.hostPlatform.system;
+        modules = [
+          {
+            system.stateVersion = "26.11";
+            services.davis = {
+              enable = true;
+              hostname = "davis.example.com";
+              appSecretFile = "/test-secret";
+              adminPasswordFile = "/test-password";
+              config = settings;
+            };
+          }
+        ];
+      }).config.warnings
+    );
+in
 {
   name = "davis";
 
   meta.maintainers = pkgs.davis.meta.maintainers;
 
   nodes.machine1 =
-    { config, ... }:
+    { ... }:
     {
       virtualisation = {
         memorySize = 512;
@@ -18,6 +41,11 @@
       services.davis = {
         enable = true;
         hostname = "davis.example.com";
+        config = {
+          WEBDAV_ENABLED = true;
+          WEBDAV_TMP_DIR = "/var/lib/davis/webdav/tmp";
+          WEBDAV_PUBLIC_DIR = "/var/lib/davis/webdav/public";
+        };
         database = {
           driver = "postgresql";
         };
@@ -29,6 +57,11 @@
         appSecretFile = "${pkgs.writeText "davisAppSecret" "52882ef142066e09ab99ce816ba72522e789505caba224"}";
         adminPasswordFile = "${pkgs.writeText "davisAdminPass" "nixos"}";
       };
+      systemd.tmpfiles.rules = [
+        "d /var/lib/davis/webdav        0700 davis davis - -"
+        "d /var/lib/davis/webdav/tmp    0700 davis davis - -"
+        "d /var/lib/davis/webdav/public 0700 davis davis - -"
+      ];
     };
   nodes.machine2 =
     { nodes, config, ... }:
@@ -52,43 +85,134 @@
       };
     };
 
-  testScript = ''
-    start_all()
+  testScript =
+    assert lib.all
+      (settings: lib.assertMsg (warns settings) "Missing Davis warning for ${builtins.toJSON settings}")
+      [
+        { WEBDAV_ENABLED = true; }
+        { WEBDAV_ENABLED = "true"; }
+        {
+          WEBDAV_ENABLED = true;
+          WEBDAV_TMP_DIR = "/srv/webdav/tmp";
+        }
+        {
+          WEBDAV_ENABLED = true;
+          WEBDAV_PUBLIC_DIR = "/srv/webdav/public";
+        }
+        {
+          WEBDAV_ENABLED = true;
+          WEBDAV_TMP_DIR = null;
+          WEBDAV_PUBLIC_DIR = "";
+        }
+      ];
+    assert lib.all
+      (
+        settings: lib.assertMsg (!warns settings) "Unexpected Davis warning for ${builtins.toJSON settings}"
+      )
+      [
+        { }
+        { WEBDAV_ENABLED = false; }
+        { WEBDAV_ENABLED = "false"; }
+        {
+          WEBDAV_ENABLED = true;
+          WEBDAV_TMP_DIR = "/srv/webdav/tmp";
+          WEBDAV_PUBLIC_DIR = "/srv/webdav/public";
+        }
+      ];
+    ''
+      import html
+      import re
+      import shlex
 
-    machine1.wait_for_unit("postgresql.target")
-    machine1.wait_for_unit("davis-env-setup.service")
-    machine1.wait_for_unit("davis-db-migrate.service")
-    machine1.wait_for_unit("phpfpm-davis.service")
+      def request(machine, path, options="", expected="200"):
+          result = machine.succeed(
+              "curl -sS --resolve davis.example.com:80:127.0.0.1 "
+              + options + " -w '\\n%{http_code}' " + shlex.quote("http://davis.example.com" + path)
+          )
+          body, code = result.rsplit("\n", 1)
+          assert code.strip() == expected, (path, code, body)
+          return body
 
-    with subtest("welcome screen loads"):
-        machine1.succeed(
-            "curl -sSfL --resolve davis.example.com:80:127.0.0.1 http://davis.example.com/ | grep '<title>Davis</title>'"
-        )
+      def create_user(machine, username, admin=False):
+          body = request(machine, "/users/new", "-b /tmp/cookies -c /tmp/cookies")
+          token = re.search(r'name="user\[_token\]"[^>]*value="([^"]+)"', body)
+          assert token is not None, body
+          fields = {
+              "user[username]": username,
+              "user[displayName]": username,
+              "user[email]": username + "@example.com",
+              "user[password][first]": "password",
+              "user[password][second]": "password",
+              "user[_token]": html.unescape(token[1]),
+              "user[save]": "",
+          }
+          if admin:
+              fields["user[isAdmin]"] = "1"
+          request(machine, "/users/new", "-b /tmp/cookies -X POST " + " ".join(
+              "--data-urlencode " + shlex.quote(k + "=" + v) for k, v in fields.items()
+          ), "302")
 
-    with subtest("login works"):
-        csrf_token = machine1.succeed(
-            "curl -c /tmp/cookies -sSfL --resolve davis.example.com:80:127.0.0.1 http://davis.example.com/login | grep '_csrf_token' | sed -E 's,.*value=\"(.*)\".*,\\1,g'"
-        )
-        r = machine1.succeed(
-            f"curl -b /tmp/cookies --resolve davis.example.com:80:127.0.0.1 http://davis.example.com/login -X POST -F _username=admin -F _password=nixos -F _csrf_token={csrf_token.strip()} -D headers"
-        )
-        print(r)
-        machine1.succeed(
-          "[[ $(grep -i 'location: ' headers | cut -d: -f2- | xargs echo) == /dashboard* ]]"
-        )
-    machine2.wait_for_unit("davis-env-setup.service")
-    machine2.wait_for_unit("davis-db-migrate.service")
-    machine2.wait_for_unit("phpfpm-davis.service")
-    r = machine2.succeed(
-        "find /var/lib/davis/var/log"
-    )
-    print(r)
-    env = (
-      "SCRIPT_NAME=/index.php",
-      "SCRIPT_FILENAME=${config.nodes.machine2.services.davis.package}/public/index.php",
-      "REMOTE_ADDR=127.0.0.1",
-      "REQUEST_METHOD=GET",
-    );
-    page = machine2.succeed(f"{' '.join(env)} ${pkgs.fcgi}/bin/cgi-fcgi -bind -connect ${config.nodes.machine2.services.phpfpm.pools.davis.socket}")
-  '';
+      start_all()
+
+      machine1.wait_for_unit("postgresql.target")
+      machine1.wait_for_unit("davis-env-setup.service")
+      machine1.wait_for_unit("davis-db-migrate.service")
+      machine1.wait_for_unit("phpfpm-davis.service")
+
+      with subtest("enabling WebDAV does not break DAV requests"):
+          status = machine1.succeed(
+              "curl -sS -o /dev/null -w '%{http_code}' --resolve davis.example.com:80:127.0.0.1 http://davis.example.com/dav/"
+          )
+          assert status == "401", status
+
+      with subtest("welcome screen loads"):
+          machine1.succeed(
+              "curl -sSfL --resolve davis.example.com:80:127.0.0.1 http://davis.example.com/ | grep '<title>Davis</title>'"
+          )
+
+      with subtest("login works"):
+          csrf_token = machine1.succeed(
+              "curl -c /tmp/cookies -sSfL --resolve davis.example.com:80:127.0.0.1 http://davis.example.com/login | grep '_csrf_token' | sed -E 's,.*value=\"(.*)\".*,\\1,g'"
+          )
+          r = machine1.succeed(
+              f"curl -b /tmp/cookies -c /tmp/cookies --resolve davis.example.com:80:127.0.0.1 http://davis.example.com/login -X POST -F _username=admin -F _password=nixos -F _csrf_token={csrf_token.strip()} -D headers"
+          )
+          print(r)
+          machine1.succeed(
+            "[[ $(grep -i 'location: ' headers | cut -d: -f2- | xargs echo) == /dashboard* ]]"
+          )
+      with subtest("WebDAV shared storage and access control"):
+          create_user(machine1, "alice", admin=True)
+          create_user(machine1, "bob")
+          request(machine1, "/dav/public/", "-u alice:password -X PROPFIND -H 'Depth: 0'", "207")
+          request(machine1, "/dav/public/test.txt", "-u alice:password -X PUT --data-binary 'WebDAV content'", "201")
+          assert request(machine1, "/dav/public/test.txt", "-u bob:password") == "WebDAV content"
+          request(machine1, "/dav/public/test.txt", expected="401")
+          request(machine1, "/dav/public/forbidden.txt", "-u bob:password -X PUT --data-binary denied", "403")
+          request(machine1, "/dav/public/test.txt", "-u bob:password -X DELETE", "403")
+          request(machine1, "/dav/public/.DS_Store", "-X PUT --data-binary denied", "401")
+          request(machine1, "/dav/public/.DS_Store", "-u alice:password -X PUT --data-binary temporary", "201")
+          assert request(machine1, "/dav/public/.DS_Store", "-u alice:password") == "temporary"
+          request(machine1, "/dav/public/.DS_Store", "-u alice:password -X DELETE", "204")
+          # Enabling WebDAV must leave the other DAV collections usable.
+          request(machine1, "/dav/calendars/bob/", "-u bob:password -X PROPFIND -H 'Depth: 1'", "207")
+          request(machine1, "/dav/addressbooks/bob/", "-u bob:password -X PROPFIND -H 'Depth: 1'", "207")
+          machine1.succeed("test $(stat -c '%U:%G:%a' /var/lib/davis/webdav/public) = davis:davis:700")
+          request(machine1, "/dav/public/test.txt", "-u alice:password -X DELETE", "204")
+
+      machine2.wait_for_unit("davis-env-setup.service")
+      machine2.wait_for_unit("davis-db-migrate.service")
+      machine2.wait_for_unit("phpfpm-davis.service")
+      r = machine2.succeed(
+          "find /var/lib/davis/var/log"
+      )
+      print(r)
+      env = (
+        "SCRIPT_NAME=/index.php",
+        "SCRIPT_FILENAME=${config.nodes.machine2.services.davis.package}/public/index.php",
+        "REMOTE_ADDR=127.0.0.1",
+        "REQUEST_METHOD=GET",
+      );
+      page = machine2.succeed(f"{' '.join(env)} ${pkgs.fcgi}/bin/cgi-fcgi -bind -connect ${config.nodes.machine2.services.phpfpm.pools.davis.socket}")
+    '';
 }
