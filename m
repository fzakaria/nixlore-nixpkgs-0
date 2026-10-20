From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.loops-server: fix build
Date: Tue, 20 Oct 2026 11:11:58 +0000
Message-ID: <576345.patch.a477bbd7260c@nixpkgs.nixlore.dev>
In-Reply-To: <576345@nixpkgs.nixlore.dev>
References: <576345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576345/commits/a477bbd7260c053522d101b886b6ce59d85ee385
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`curl` with `libpsl` drops file-loaded cookies for single-label domains
like 'server' which are treated as PSL domains, but it allows
'localhost'.

Assisted-by: Antigravity (Gemini 3.8 Flash high)
---
 nixos/tests/loops-server.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/nixos/tests/loops-server.nix b/nixos/tests/loops-server.nix
index 9315fd4c2f86..0f17e5ef526d 100644
--- a/nixos/tests/loops-server.nix
+++ b/nixos/tests/loops-server.nix
@@ -15,6 +15,7 @@
     server = {
 
       virtualisation.memorySize = 4096;
+      virtualisation.cores = 4;
 
       environment.systemPackages = [ pkgs.jq ];
 
@@ -34,7 +35,7 @@
           FORCE_HTTPS_URLS = false;
           FORCE_HTTPS = false;
           AWS_DRIVER = "local";
-          APP_URL = "http://server";
+          APP_URL = "http://localhost";
         };
       };
     };
@@ -51,7 +52,7 @@
     server.wait_for_unit("loops-horizon.service")
     server.wait_for_open_port(80)
     server.wait_for_file("/run/phpfpm/loops-server.sock")
-    server.succeed("curl -sSfL http://server/login | grep '<title>Loops</title>'")
+    server.succeed("curl -sSfL http://localhost/login | grep '<title>Loops</title>'")
 
     server.succeed(
         "loops-manage create-admin-account "
@@ -62,7 +63,7 @@
     # grab session + CSRF cookies
     server.succeed(
         "curl -sSf -c /tmp/cookies.txt "
-        "http://server/sanctum/csrf-cookie -o /dev/null"
+        "http://localhost/sanctum/csrf-cookie -o /dev/null"
     )
 
     # Extract XSRF-TOKEN from the cookie jar
@@ -83,7 +84,7 @@
     login_result = server.succeed(
         "curl -sSf "
         "-c /tmp/cookies.txt -b /tmp/cookies.txt "
-        "-X POST http://server/login "
+        "-X POST http://localhost/login "
         "-H 'Content-Type: application/json' "
         "-H 'Accept: application/json' "
         "-H 'X-Requested-With: XMLHttpRequest' "
@@ -98,14 +99,14 @@
         "loops-manage db:seed --class=AdminSettingsSeeder --force"
     )
     server.succeed(
-        "loops-manage tinker --execute=\"App\Models\AdminSetting::where('key', 'federation.enableFederation')->update(['value' => true]);\""
+        "loops-manage tinker --execute=\"App\\Models\\AdminSetting::where('key', 'federation.enableFederation')->update(['value' => true]);\""
     )
     server.succeed(
         "loops-manage optimize:clear"
     )
 
     # Test federation
-    server.wait_until_succeeds("curl -sS -f http://server/nodeinfo/2.0 | jq '.usage.users.total' | grep -q '^1$'")
+    server.wait_until_succeeds("curl -sS -f http://localhost/nodeinfo/2.0 | jq '.usage.users.total' | grep -q '^1$'")
   '';
 
 }
