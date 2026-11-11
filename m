From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] nixos/icosa-gallery: add management wrapper and enhance integration test
Date: Wed, 11 Nov 2026 18:15:42 +0000
Message-ID: <586836.patch.38ed3819edfd@nixpkgs.nixlore.dev>
In-Reply-To: <586836@nixpkgs.nixlore.dev>
References: <586836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586836/commits/38ed3819edfd2a5ead93f46cd904cfbafcc3e2b2
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-apps/icosa-gallery.nix       | 20 ++++++-
 nixos/tests/web-apps/icosa-gallery.nix        | 53 +++++++++++++++++--
 2 files changed, 68 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/web-apps/icosa-gallery.nix b/nixos/modules/services/web-apps/icosa-gallery.nix
index 8b9cea6e915f..9acc8cc5e15a 100644
--- a/nixos/modules/services/web-apps/icosa-gallery.nix
+++ b/nixos/modules/services/web-apps/icosa-gallery.nix
@@ -68,7 +68,17 @@ in
   config = lib.mkIf cfg.enable (
     lib.mkMerge [
       {
-        environment.systemPackages = [ cfg.package ];
+        environment.systemPackages = [
+          cfg.package
+          (pkgs.writeShellScriptBin "icosa-gallery-manage" ''
+            ${lib.concatStringsSep "\n" (
+              lib.mapAttrsToList (
+                k: v: "export ${k}=${lib.escapeShellArg v}"
+              ) config.systemd.services.icosa-gallery.environment
+            )}
+            exec ${lib.getExe cfg.package} "$@"
+          '')
+        ];
 
         networking.firewall.allowedTCPPorts = lib.optional cfg.openFirewall cfg.port;
 
@@ -123,6 +133,14 @@ in
               ensureDBOwnership = true;
             }
           ];
+          identMap = ''
+            icosa-users root ${cfg.database.user}
+            icosa-users ${cfg.database.user} ${cfg.database.user}
+            icosa-users postgres ${cfg.database.user}
+          '';
+          authentication = ''
+            local all ${cfg.database.user} peer map=icosa-users
+          '';
         };
       })
     ]
diff --git a/nixos/tests/web-apps/icosa-gallery.nix b/nixos/tests/web-apps/icosa-gallery.nix
index d900afb61947..ee3507836450 100644
--- a/nixos/tests/web-apps/icosa-gallery.nix
+++ b/nixos/tests/web-apps/icosa-gallery.nix
@@ -37,10 +37,55 @@
       port = toString nodes.machine.services.icosa-gallery.port;
     in
     ''
-      machine.start()
-      machine.wait_for_unit("icosa-gallery.service")
-      machine.wait_for_open_port(${port})
-      machine.succeed("curl -v http://localhost:${port} >&2")
+      endpoint = "http://localhost:${port}"
+
+      with subtest("Start system and wait for service"):
+          machine.wait_for_unit("icosa-gallery.service")
+          machine.wait_for_open_port(${port})
+
+      with subtest("Verify health check endpoint"):
+          machine.succeed(f"curl -fsS {endpoint}/health")
+
+      with subtest("Verify homepage and public pages"):
+          machine.succeed(f"curl -fsS {endpoint}/ | grep -q 'Icosa Gallery'")
+          machine.succeed(f"curl -fsS {endpoint}/explore/food")
+
+      with subtest("Verify API OpenAPI docs and assets endpoint"):
+          machine.succeed(f"curl -fsS {endpoint}/api/v1/docs | grep -q 'Icosa Gallery API'")
+          response = machine.succeed(f"curl -fsS {endpoint}/api/v1/assets/")
+          import json
+          data = json.loads(response)
+          assert "assets" in data
+
+      with subtest("Test login gate and enable via constance"):
+          # By default LOGIN_OPEN is False, so /login raises 404
+          machine.fail(f"curl -fsS {endpoint}/login")
+          # Open logins using icosa-gallery-manage CLI
+          machine.succeed("icosa-gallery-manage constance set LOGIN_OPEN True")
+          machine.succeed(f"curl -fsS {endpoint}/login | grep -qi 'login'")
+
+      with subtest("Create superuser and verify admin authentication"):
+          machine.succeed(
+              "DJANGO_SUPERUSER_PASSWORD=admin "
+              "icosa-gallery-manage createsuperuser --noinput --username admin --email admin@example.com"
+          )
+          # Admin login page renders
+          machine.succeed(f"curl -fsS {endpoint}/admin/login/ | grep -qi 'Django administration'")
+
+          # Authenticate to Django admin with superuser credentials
+          cookie_jar = "/tmp/admin_cookies.txt"
+          machine.succeed(f"""
+              csrf_token=$(curl -c {cookie_jar} -s {endpoint}/admin/login/ | grep -oP 'name="csrfmiddlewaretoken" value="\\K[^"]+')
+              curl -fsS -b {cookie_jar} -c {cookie_jar} \
+                  -H "Referer: {endpoint}/admin/login/" \
+                  -d "csrfmiddlewaretoken=$csrf_token" \
+                  -d "username=admin" \
+                  -d "password=admin" \
+                  -d "next=/admin/" \
+                  -X POST {endpoint}/admin/login/
+          """)
+          # Verify admin dashboard is accessible after login
+          machine.succeed(f"curl -fsS -b {cookie_jar} {endpoint}/admin/ | grep -qi 'Site administration'")
     '';
 
   # Debug interactively with:
