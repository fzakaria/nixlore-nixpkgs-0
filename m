From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixosTests.n8n: rename machine to machine_configured, tiny refactor
Date: Wed, 25 Feb 2026 19:26:14 +0000
Message-ID: <494127.patch.6bda2431f4dc@nixpkgs.nixlore.dev>
In-Reply-To: <494127@nixpkgs.nixlore.dev>
References: <494127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494127/commits/6bda2431f4dc280995e3e7393e9cf412534c3a65
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/n8n.nix | 58 ++++++++++++++++++++++-----------------------
 1 file changed, 29 insertions(+), 29 deletions(-)

diff --git a/nixos/tests/n8n.nix b/nixos/tests/n8n.nix
index 270f63648904..77d488bf56e9 100644
--- a/nixos/tests/n8n.nix
+++ b/nixos/tests/n8n.nix
@@ -16,9 +16,8 @@ in
 
   node.pkgsReadOnly = false;
 
-  nodes.machine =
-    { ... }:
-    {
+  nodes = {
+    machine_configured = {
       services.n8n = {
         enable = true;
         customNodes = [ pkgs.n8n-nodes-carbonejs ];
@@ -49,52 +48,53 @@ in
         };
       };
     };
+  };
 
   testScript = ''
-    machine.wait_for_unit("n8n.service")
-    machine.wait_for_console_text("Editor is now accessible via")
+    machine_configured.wait_for_unit("n8n.service")
+    machine_configured.wait_for_console_text("Editor is now accessible via")
 
     # Test regular environment variables
-    machine.succeed("curl --fail -vvv http://localhost:${toString port}/")
-    machine.succeed("grep -qF ${webhookUrl} /etc/systemd/system/n8n.service")
-    machine.succeed("grep -qF 'HOME=/var/lib/n8n' /etc/systemd/system/n8n.service")
-    machine.fail("grep -qF 'GENERIC_TIMEZONE=' /etc/systemd/system/n8n.service")
-    machine.succeed("grep -qF 'N8N_DIAGNOSTICS_ENABLED=false' /etc/systemd/system/n8n.service")
-    machine.succeed("grep -qF 'N8N_TEMPLATES_ENABLED=false' /etc/systemd/system/n8n.service")
-    machine.succeed("grep -qF 'DB_PING_INTERVAL_SECONDS=2' /etc/systemd/system/n8n.service")
+    machine_configured.succeed("curl --fail -vvv http://localhost:${toString port}/")
+    machine_configured.succeed("grep -qF ${webhookUrl} /etc/systemd/system/n8n.service")
+    machine_configured.succeed("grep -qF 'HOME=/var/lib/n8n' /etc/systemd/system/n8n.service")
+    machine_configured.fail("grep -qF 'GENERIC_TIMEZONE=' /etc/systemd/system/n8n.service")
+    machine_configured.succeed("grep -qF 'N8N_DIAGNOSTICS_ENABLED=false' /etc/systemd/system/n8n.service")
+    machine_configured.succeed("grep -qF 'N8N_TEMPLATES_ENABLED=false' /etc/systemd/system/n8n.service")
+    machine_configured.succeed("grep -qF 'DB_PING_INTERVAL_SECONDS=2' /etc/systemd/system/n8n.service")
 
     # Test _FILE environment variables
-    machine.succeed("grep -qF 'LoadCredential=n8n_encryption_key_file:${secretFile}' /etc/systemd/system/n8n.service")
-    machine.succeed("grep -qF 'N8N_ENCRYPTION_KEY_FILE=%d/n8n_encryption_key_file' /etc/systemd/system/n8n.service")
+    machine_configured.succeed("grep -qF 'LoadCredential=n8n_encryption_key_file:${secretFile}' /etc/systemd/system/n8n.service")
+    machine_configured.succeed("grep -qF 'N8N_ENCRYPTION_KEY_FILE=%d/n8n_encryption_key_file' /etc/systemd/system/n8n.service")
 
     # Test custom nodes
-    machine.succeed("grep -qF 'N8N_CUSTOM_EXTENSIONS=' /etc/systemd/system/n8n.service")
-    custom_extensions_dir = machine.succeed("grep -oP 'N8N_CUSTOM_EXTENSIONS=\\K[^\"]+' /etc/systemd/system/n8n.service").strip()
-    machine.succeed(f"test -L {custom_extensions_dir}/n8n-nodes-carbonejs")
-    machine.succeed(f"test -f {custom_extensions_dir}/n8n-nodes-carbonejs/package.json")
+    machine_configured.succeed("grep -qF 'N8N_CUSTOM_EXTENSIONS=' /etc/systemd/system/n8n.service")
+    custom_extensions_dir = machine_configured.succeed("grep -oP 'N8N_CUSTOM_EXTENSIONS=\\K[^\"]+' /etc/systemd/system/n8n.service").strip()
+    machine_configured.succeed(f"test -L {custom_extensions_dir}/n8n-nodes-carbonejs")
+    machine_configured.succeed(f"test -f {custom_extensions_dir}/n8n-nodes-carbonejs/package.json")
 
     # Test task runner integration on n8n service
-    machine.succeed("grep -qF 'N8N_RUNNERS_MODE=external' /etc/systemd/system/n8n.service")
-    machine.succeed("grep -qF 'N8N_RUNNERS_BROKER_PORT=${toString brokerPort}' /etc/systemd/system/n8n.service")
-    machine.succeed("grep -qF 'LoadCredential=n8n_runners_auth_token_file:${authTokenFile}' /etc/systemd/system/n8n.service")
+    machine_configured.succeed("grep -qF 'N8N_RUNNERS_MODE=external' /etc/systemd/system/n8n.service")
+    machine_configured.succeed("grep -qF 'N8N_RUNNERS_BROKER_PORT=${toString brokerPort}' /etc/systemd/system/n8n.service")
+    machine_configured.succeed("grep -qF 'LoadCredential=n8n_runners_auth_token_file:${authTokenFile}' /etc/systemd/system/n8n.service")
 
     # Test task runner service
-    machine.wait_for_unit("n8n-task-runner.service")
-    machine.succeed("systemctl is-active n8n-task-runner.service")
+    machine_configured.wait_for_unit("n8n-task-runner.service")
+    machine_configured.succeed("systemctl is-active n8n-task-runner.service")
 
     # Test that both runner types are enabled
-    machine.succeed("grep -qF 'javascript python' /etc/systemd/system/n8n-task-runner.service")
+    machine_configured.succeed("grep -qF 'javascript python' /etc/systemd/system/n8n-task-runner.service")
 
     # Test common environment variables are passed to launcher
-    machine.succeed("grep -qF 'N8N_RUNNERS_MAX_CONCURRENCY=10' /etc/systemd/system/n8n-task-runner.service")
-    machine.succeed("grep -qF 'N8N_RUNNERS_TASK_BROKER_URI=http://127.0.0.1:${toString brokerPort}' /etc/systemd/system/n8n-task-runner.service")
+    machine_configured.succeed("grep -qF 'N8N_RUNNERS_MAX_CONCURRENCY=10' /etc/systemd/system/n8n-task-runner.service")
+    machine_configured.succeed("grep -qF 'N8N_RUNNERS_TASK_BROKER_URI=http://127.0.0.1:${toString brokerPort}' /etc/systemd/system/n8n-task-runner.service")
 
     # Test auth token is loaded via credentials
-    machine.succeed("grep -qF 'LoadCredential=n8n_runners_auth_token_file:${authTokenFile}' /etc/systemd/system/n8n-task-runner.service")
+    machine_configured.succeed("grep -qF 'LoadCredential=n8n_runners_auth_token_file:${authTokenFile}' /etc/systemd/system/n8n-task-runner.service")
 
     # Test launcher config file
-    config_path = machine.succeed("grep -oP 'N8N_RUNNERS_CONFIG_PATH=\\K[^[:space:]\"]+' /etc/systemd/system/n8n-task-runner.service").strip()
-    config = machine.succeed(f"cat {config_path}")
+    config_path = machine_configured.succeed("grep -oP 'N8N_RUNNERS_CONFIG_PATH=\\K[^[:space:]\"]+' /etc/systemd/system/n8n-task-runner.service").strip()
+    config = machine_configured.succeed(f"cat {config_path}")
     assert "NODE_FUNCTION_ALLOW_BUILTIN" in config, "JavaScript env-override not in config"
     assert "N8N_RUNNERS_STDLIB_ALLOW" in config, "Python env-override not in config"
     assert "N8N_RUNNERS_MAX_CONCURRENCY" in config, "Common allowed-env not in config"
