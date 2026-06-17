From: "Tim van Herpen" <tim@timvherpen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/17] nixos/tests/turnstone: remove unused mock-llm and verify secret substitution
Date: Wed, 17 Jun 2026 10:04:29 +0000
Message-ID: <532604.patch.95557be3095c@nixpkgs.nixlore.dev>
In-Reply-To: <532604@nixpkgs.nixlore.dev>
References: <532604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532604/commits/95557be3095cde28ff2c6ef8e7eefa24975ad281
X-GitHub-Login: TimvHerpen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/turnstone.nix | 70 +++++----------------------------------
 1 file changed, 8 insertions(+), 62 deletions(-)

diff --git a/nixos/tests/turnstone.nix b/nixos/tests/turnstone.nix
index 8aa7fbd65ecc..9b2d8e4c7bed 100644
--- a/nixos/tests/turnstone.nix
+++ b/nixos/tests/turnstone.nix
@@ -26,72 +26,13 @@
 
   nodes.postgresql =
     { pkgs, ... }:
-    let
-      # A deterministic, lightweight fake LLM backend answering OpenAI chat completion requests
-      mockLlmServer = pkgs.writeScript "mock-llm.py" ''
-        #!${pkgs.python3}/bin/python3
-        import http.server
-        import json
-
-        class Handler(http.server.BaseHTTPRequestHandler):
-            def do_GET(self):
-                if self.path == "/health":
-                    self.send_response(200)
-                    self.end_headers()
-                    self.wfile.write(b'{"status":"ok"}')
-                else:
-                    self.send_response(404)
-                    self.end_headers()
-
-            def do_POST(self):
-                if "/chat/completions" in self.path:
-                    self.send_response(200)
-                    self.send_header("Content-Type", "application/json")
-                    self.end_headers()
-                    response = {
-                        "id": "chatcmpl-mock",
-                        "object": "chat.completion",
-                        "created": 1700000000,
-                        "model": "mock-model",
-                        "choices": [{
-                            "index": 0,
-                            "message": {
-                                "role": "assistant",
-                                "content": "Hello from mock LLM!"
-                            },
-                            "finish_reason": "stop"
-                        }],
-                        "usage": {"prompt_tokens": 5, "completion_tokens": 5, "total_tokens": 10}
-                    }
-                    self.wfile.write(json.dumps(response).encode())
-                else:
-                    self.send_response(200)
-                    self.send_header("Content-Type", "application/json")
-                    self.end_headers()
-                    self.wfile.write(b'{"data":[]}')
-
-            def log_message(self, format, *args):
-                pass
-
-        server = http.server.HTTPServer(("127.0.0.1", 9000), Handler)
-        server.serve_forever()
-      '';
-    in
     {
       virtualisation.cores = 4;
       virtualisation.memorySize = 4096;
 
-      systemd.services.mock-llm = {
-        description = "Mock OpenAI HTTP endpoint for VM testing";
-        wantedBy = [ "multi-user.target" ];
-        serviceConfig = {
-          ExecStart = "${mockLlmServer}";
-          Restart = "always";
-        };
-      };
-
       services.turnstone = {
         jwtSecretFile = "${pkgs.writeText "jwt-secret" "0000000000000000000000000000000000000000000000000000000000000000"}";
+        mcpEncryptionKeyFile = "${pkgs.writeText "mcp-key" "MDEyMzQ1Njc4OWFiY2RlZjAxMjM0NTY3ODlhYmNkZWY="}";
 
         database = {
           backend = "postgresql";
@@ -133,14 +74,19 @@
     # --- PostgreSQL Shared Storage Node ---
 
     with subtest("postgresql: wait for core services"):
-        postgresql.wait_for_unit("mock-llm.service")
-        postgresql.wait_for_open_port(9000)
         postgresql.wait_for_unit("postgresql.service")
         postgresql.wait_for_unit("turnstone-server.service")
         postgresql.wait_for_open_port(8080)
         postgresql.wait_for_unit("turnstone-console.service")
         postgresql.wait_for_open_port(8090)
 
+    with subtest("postgresql: verify config permissions and secret substitution"):
+        postgresql.succeed("stat -c '%a' /var/lib/turnstone/config.toml | grep -q '600'")
+        postgresql.succeed("stat -c '%a' /var/lib/turnstone-console/console-config.toml | grep -q '600'")
+        postgresql.fail("grep -q '@MCP_ENCRYPTION_KEY@' /var/lib/turnstone/config.toml")
+        postgresql.fail("grep -q '@MCP_ENCRYPTION_KEY@' /var/lib/turnstone-console/console-config.toml")
+        postgresql.succeed("grep -q 'mcp_token_encryption_key' /var/lib/turnstone-console/console-config.toml")
+
     with subtest("postgresql: verify endpoints respond"):
         postgresql.succeed("curl -s -o /dev/null -w '%{http_code}' http://127.0.0.1:8080 | grep -E '^(200|401|403|404)$'")
         postgresql.succeed("curl -s -o /dev/null -w '%{http_code}' http://127.0.0.1:8090 | grep -E '^(200|401|403|404)$'")
