From: "Tim van Herpen" <tim@timvherpen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/17] nixos/tests/turnstone: update integration test for 1.9.4
Date: Wed, 17 Jun 2026 10:04:25 +0000
Message-ID: <532604.patch.47090e682573@nixpkgs.nixlore.dev>
In-Reply-To: <532604@nixpkgs.nixlore.dev>
References: <532604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532604/commits/47090e682573404c60c731ee24e08deb75360d51
X-GitHub-Login: TimvHerpen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/turnstone.nix | 235 +++++++++++++++++++++++++-------------
 1 file changed, 157 insertions(+), 78 deletions(-)

diff --git a/nixos/tests/turnstone.nix b/nixos/tests/turnstone.nix
index 750dd9f45e91..8aa7fbd65ecc 100644
--- a/nixos/tests/turnstone.nix
+++ b/nixos/tests/turnstone.nix
@@ -1,90 +1,169 @@
 { pkgs, lib, ... }:
 {
   name = "turnstone";
-    # meta.maintainers = with lib.maintainers; [ timvherpen ];
-
-    nodes.sqlite =
-      { pkgs, ... }:
-      {
-        virtualisation.cores = 4;
-        virtualisation.memorySize = 4096;
-
-        services.turnstone = {
-          # This intentionally places the secret in the Nix store, which is
-          # world-readable. That is acceptable for VM-based integration tests.
-          jwtSecretFile = "${pkgs.writeText "jwt-secret" "0000000000000000000000000000000000000000000000000000000000000000"}";
-
-          server = {
-            enable = true;
-            port = 8080;
-            settings.database.backend = "sqlite";
-          };
-
-          console = {
-            enable = true;
-            port = 8090;
-            settings.database.backend = "sqlite";
-          };
-        };
-      };
-
-    nodes.postgresql =
-      { pkgs, ... }:
-      {
-        virtualisation.cores = 4;
-        virtualisation.memorySize = 4096;
-
-        services.turnstone = {
-          # This intentionally places the secret in the Nix store, which is
-          # world-readable. That is acceptable for VM-based integration tests.
-          jwtSecretFile = "${pkgs.writeText "jwt-secret" "0000000000000000000000000000000000000000000000000000000000000000"}";
-
-          server = {
-            enable = true;
-            port = 8080;
-            settings.database.backend = "postgresql";
-          };
-        };
-      };
-
-    testScript = ''
-      start_all()
-
-      # --- SQLite node ---
-
-      with subtest("sqlite: wait for services to start"):
-          sqlite.wait_for_unit("turnstone-server.service")
-          sqlite.wait_for_open_port(8080)
-
-          sqlite.wait_for_unit("turnstone-console.service")
-          sqlite.wait_for_open_port(8090)
-
-      with subtest("sqlite: check if server is responding"):
-          sqlite.succeed("curl -s -o /dev/null -w '%{http_code}' http://127.0.0.1:8080 | grep -E '^(200|401|403|404)$'")
+  meta.maintainers = with lib.maintainers; [ timvherpen ];
 
-      with subtest("sqlite: check if console is responding"):
-          sqlite.succeed("curl -s -o /dev/null -w '%{http_code}' http://127.0.0.1:8090 | grep -E '^(200|401|403|404)$'")
+  nodes.sqlite =
+    { pkgs, ... }:
+    {
+      virtualisation.cores = 2;
+      virtualisation.memorySize = 2048;
 
-      with subtest("sqlite: service user exists"):
-          sqlite.succeed("id turnstone")
+      services.turnstone = {
+        jwtSecretFile = "${pkgs.writeText "jwt-secret" "0000000000000000000000000000000000000000000000000000000000000000"}";
 
-      with subtest("sqlite: config file permissions"):
-          sqlite.succeed("stat -c '%a' /var/lib/turnstone/config.toml | grep -q '600'")
+        database = {
+          backend = "sqlite";
+          path = "/var/lib/turnstone/turnstone.db";
+        };
 
-      with subtest("sqlite: state directory ownership"):
-          sqlite.succeed("stat -c '%U:%G' /var/lib/turnstone | grep -q 'turnstone:turnstone'")
+        server = {
+          enable = true;
+          port = 8080;
+        };
+      };
+    };
+
+  nodes.postgresql =
+    { pkgs, ... }:
+    let
+      # A deterministic, lightweight fake LLM backend answering OpenAI chat completion requests
+      mockLlmServer = pkgs.writeScript "mock-llm.py" ''
+        #!${pkgs.python3}/bin/python3
+        import http.server
+        import json
+
+        class Handler(http.server.BaseHTTPRequestHandler):
+            def do_GET(self):
+                if self.path == "/health":
+                    self.send_response(200)
+                    self.end_headers()
+                    self.wfile.write(b'{"status":"ok"}')
+                else:
+                    self.send_response(404)
+                    self.end_headers()
+
+            def do_POST(self):
+                if "/chat/completions" in self.path:
+                    self.send_response(200)
+                    self.send_header("Content-Type", "application/json")
+                    self.end_headers()
+                    response = {
+                        "id": "chatcmpl-mock",
+                        "object": "chat.completion",
+                        "created": 1700000000,
+                        "model": "mock-model",
+                        "choices": [{
+                            "index": 0,
+                            "message": {
+                                "role": "assistant",
+                                "content": "Hello from mock LLM!"
+                            },
+                            "finish_reason": "stop"
+                        }],
+                        "usage": {"prompt_tokens": 5, "completion_tokens": 5, "total_tokens": 10}
+                    }
+                    self.wfile.write(json.dumps(response).encode())
+                else:
+                    self.send_response(200)
+                    self.send_header("Content-Type", "application/json")
+                    self.end_headers()
+                    self.wfile.write(b'{"data":[]}')
+
+            def log_message(self, format, *args):
+                pass
+
+        server = http.server.HTTPServer(("127.0.0.1", 9000), Handler)
+        server.serve_forever()
+      '';
+    in
+    {
+      virtualisation.cores = 4;
+      virtualisation.memorySize = 4096;
+
+      systemd.services.mock-llm = {
+        description = "Mock OpenAI HTTP endpoint for VM testing";
+        wantedBy = [ "multi-user.target" ];
+        serviceConfig = {
+          ExecStart = "${mockLlmServer}";
+          Restart = "always";
+        };
+      };
 
-      # --- PostgreSQL node ---
+      services.turnstone = {
+        jwtSecretFile = "${pkgs.writeText "jwt-secret" "0000000000000000000000000000000000000000000000000000000000000000"}";
 
-      with subtest("postgresql: wait for services to start"):
-          postgresql.wait_for_unit("postgresql.service")
-          postgresql.wait_for_unit("turnstone-server.service")
-          postgresql.wait_for_open_port(8080)
+        database = {
+          backend = "postgresql";
+          createLocally = true;
+          name = "turnstone";
+          user = "turnstone";
+        };
 
-      with subtest("postgresql: check if server is responding"):
-          postgresql.succeed("curl -s -o /dev/null -w '%{http_code}' http://127.0.0.1:8080 | grep -E '^(200|401|403|404)$'")
+        server = {
+          enable = true;
+          port = 8080;
+        };
 
-      with subtest("postgresql: database exists"):
-          postgresql.succeed("sudo -u postgres psql -lqt | grep -q turnstone")
-    '';
+        console = {
+          enable = true;
+          port = 8090;
+        };
+      };
+    };
+
+  testScript = ''
+    start_all()
+
+    # --- SQLite Standalone Node ---
+
+    with subtest("sqlite: wait for server startup"):
+        sqlite.wait_for_unit("turnstone-server.service")
+        sqlite.wait_for_open_port(8080)
+
+    with subtest("sqlite: verify server endpoint responds"):
+        sqlite.succeed("curl -s -o /dev/null -w '%{http_code}' http://127.0.0.1:8080 | grep -E '^(200|401|403|404)$'")
+
+    with subtest("sqlite: verify process user and permissions"):
+        sqlite.succeed("id turnstone")
+        sqlite.succeed("stat -c '%a' /var/lib/turnstone/config.toml | grep -q '600'")
+        sqlite.succeed("stat -c '%U:%G' /var/lib/turnstone | grep -q 'turnstone:turnstone'")
+        sqlite.succeed("test -f /var/lib/turnstone/turnstone.db")
+
+    # --- PostgreSQL Shared Storage Node ---
+
+    with subtest("postgresql: wait for core services"):
+        postgresql.wait_for_unit("mock-llm.service")
+        postgresql.wait_for_open_port(9000)
+        postgresql.wait_for_unit("postgresql.service")
+        postgresql.wait_for_unit("turnstone-server.service")
+        postgresql.wait_for_open_port(8080)
+        postgresql.wait_for_unit("turnstone-console.service")
+        postgresql.wait_for_open_port(8090)
+
+    with subtest("postgresql: verify endpoints respond"):
+        postgresql.succeed("curl -s -o /dev/null -w '%{http_code}' http://127.0.0.1:8080 | grep -E '^(200|401|403|404)$'")
+        postgresql.succeed("curl -s -o /dev/null -w '%{http_code}' http://127.0.0.1:8090 | grep -E '^(200|401|403|404)$'")
+
+    with subtest("postgresql: verify database schema and tables exist"):
+        postgresql.succeed("sudo -u postgres psql -lqt | grep -q turnstone")
+        # Ensure Alembic migrations executed successfully
+        postgresql.succeed("sudo -u postgres psql -d turnstone -c '\\dt' | grep -q alembic_version")
+
+    with subtest("postgresql: verify turnstone-admin CLI"):
+        # Test creating and listing users via the admin CLI against PostgreSQL
+        postgresql.succeed(
+            "sudo -u turnstone turnstone-admin --config /var/lib/turnstone/config.toml create-user --username admin --name 'Administrator' --password 'insecure-test-pass'"
+        )
+        postgresql.succeed(
+            "sudo -u turnstone turnstone-admin --config /var/lib/turnstone/config.toml list-users | grep -q admin"
+        )
+
+    with subtest("postgresql: verify restart idempotency"):
+        # Restarting services should not corrupt or re-run destructive schema operations
+        postgresql.systemctl("restart turnstone-server.service")
+        postgresql.wait_for_unit("turnstone-server.service")
+        postgresql.wait_for_open_port(8080)
+        postgresql.succeed("curl -s -o /dev/null -w '%{http_code}' http://127.0.0.1:8080 | grep -E '^(200|401|403|404)$'")
+  '';
 }
