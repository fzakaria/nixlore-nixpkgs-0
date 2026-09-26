From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/51] nixos/paperclip: rehearse split-controller database restore
Date: Sat, 26 Sep 2026 21:00:39 +0000
Message-ID: <567242.patch.1103fb8548f3@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242/commits/1103fb8548f377463d731489cb2c677836cc40a5
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Snapshot the stopped controller database as a PostgreSQL custom dump, recreate it under the migration role, and restore the snapshot. Keep service credentials and worker state, then assert session validity, stable bindings, crash history, and another remote dispatch with the revoked callback still denied.

Assisted-by: OpenCode (OpenAI gpt-6-sol)
---
 nixos/tests/paperclip.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/paperclip.nix b/nixos/tests/paperclip.nix
index 7bd17c8db0c7..d855bc249235 100644
--- a/nixos/tests/paperclip.nix
+++ b/nixos/tests/paperclip.nix
@@ -144,7 +144,7 @@ in
         pkgs.jq
       ];
     };
-    controller = { lib, ... }: {
+    controller = { lib, config, ... }: {
       virtualisation = {
         memorySize = 8192;
         cores = 4;
@@ -212,9 +212,11 @@ in
       };
       environment.systemPackages = [
         package
+        config.services.postgresql.package
         pkgs.curl
         pkgs.jq
         pkgs.python3
+        pkgs.util-linux
       ];
     };
   };
@@ -291,6 +293,18 @@ in
     worker.succeed("curl -fsS http://localhost:8642/__fixture/status | jq -e '.runs[\"fixture-6\"].status == \"running\" and (.runs | length) == 6'")
     worker.succeed("printf 'header = \"Authorization: Bearer %s\"\\n' \"$(cat /var/lib/hermes-fixture/gateway-key)\" | curl -fsS --config - -X POST http://localhost:8642/v1/runs/fixture-6/stop > /dev/null")
     worker.succeed("curl -fsS http://localhost:8642/__fixture/status | jq -e '.runs[\"fixture-6\"].status == \"cancelled\" and .runs[\"fixture-6\"].stops == 1 and (.runs | length) == 6'")
+    controller.succeed("systemctl stop paperclip-control.service")
+    controller.succeed("runuser -u postgres -- pg_dump -Fc -f /var/lib/postgresql/paperclip-control.dump paperclip_control")
+    controller.succeed("runuser -u postgres -- dropdb --force paperclip_control")
+    controller.succeed("runuser -u postgres -- createdb -O paperclip-control-migration paperclip_control")
+    controller.succeed("runuser -u postgres -- pg_restore --no-owner --role=paperclip-control-migration -d paperclip_control /var/lib/postgresql/paperclip-control.dump")
+    controller.succeed("systemctl start paperclip-control.service")
+    controller.wait_until_succeeds("curl -fsS http://controller:3115/api/health | jq -e '.status == \"ok\"'", timeout=120)
+    assert json.loads(controller.succeed("cat /var/lib/paperclip-control/instances/control/deployment-bindings.json"))["bindings"] == bindings
+    controller.succeed(f"curl -fsS -b /run/board-cookies {board_url}/api/auth/get-session | jq -e '.user.email == \"operator@example.test\"'")
+    controller.succeed(f"curl -fsS -b /run/board-cookies {board_url}/api/heartbeat-runs/{crash_id} | jq -e '.status == \"failed\" and .errorCode == \"process_lost\"'")
+    invoke()
+    worker.succeed("curl -fsS http://localhost:8642/__fixture/status | jq -e '.runs[\"fixture-7\"].callbackStatus == 401 and (.runs | length) == 7'")
     controller.succeed("pid=$(systemctl show paperclip-control -p MainPID --value); ! tr '\\0' '\\n' < /proc/$pid/environ | grep -E '^(BETTER_AUTH_SECRET|DATABASE_URL|DATABASE_MIGRATION_URL)='")
   '';
 }
