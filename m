From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/51] nixos/paperclip: hold crashed Hermes work for operator stop
Date: Sat, 26 Sep 2026 21:00:38 +0000
Message-ID: <567242.patch.be6f1ccfcc58@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242/commits/be6f1ccfcc58aaf1b0ed0fc5f4cc97c80ce61171
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Crash the controller during a live remote run, then require startup recovery to classify it as lost without dispatching another gateway run. The fixture operator stops the still-running worker through its existing authenticated endpoint, proving that a forced restart is not mistaken for an acknowledged cancellation.

Assisted-by: OpenCode (OpenAI gpt-6-sol)
---
 nixos/tests/paperclip.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/nixos/tests/paperclip.nix b/nixos/tests/paperclip.nix
index a58807e99e00..7bd17c8db0c7 100644
--- a/nixos/tests/paperclip.nix
+++ b/nixos/tests/paperclip.nix
@@ -278,6 +278,19 @@ in
     controller.wait_until_succeeds("curl -fsS http://controller:3115/api/health | jq -e '.status == \"ok\"'", timeout=120)
     controller.wait_until_succeeds(f"curl -fsS -b /run/board-cookies {board_url}/api/heartbeat-runs/{restart_id} | jq -e '.status == \"cancelled\" and .resultJson.executionCancellation.state == \"acknowledged\"'", timeout=120)
     worker.succeed("curl -fsS http://localhost:8642/__fixture/status | jq -e '.runs[\"fixture-5\"].status == \"cancelled\" and .runs[\"fixture-5\"].stops == 1'")
+    worker.succeed("install -m 0600 -o hermes-fixture -g hermes-fixture /dev/null /var/lib/hermes-fixture/hold-next")
+    controller.succeed(f"curl -fsS -b /run/board-cookies -H 'Content-Type: application/json' -H 'Origin: {board_url}' --data '{{}}' {board_url}/api/agents/{agent_id}/heartbeat/invoke > /run/crash-active.json")
+    crash_id = json.loads(controller.succeed("cat /run/crash-active.json"))["id"]
+    worker.wait_until_succeeds("curl -fsS http://localhost:8642/__fixture/status | jq -e '.runs[\"fixture-6\"].status == \"running\"'", timeout=120)
+    controller.succeed("systemctl kill -s SIGKILL paperclip-control.service")
+    controller.wait_until_succeeds("systemctl is-failed paperclip-control.service", timeout=30)
+    controller.succeed("systemctl reset-failed paperclip-control.service")
+    controller.succeed("systemctl start paperclip-control.service")
+    controller.wait_until_succeeds("curl -fsS http://controller:3115/api/health | jq -e '.status == \"ok\"'", timeout=120)
+    controller.wait_until_succeeds(f"curl -fsS -b /run/board-cookies {board_url}/api/heartbeat-runs/{crash_id} | jq -e '.status == \"failed\" and .errorCode == \"process_lost\"'", timeout=120)
+    worker.succeed("curl -fsS http://localhost:8642/__fixture/status | jq -e '.runs[\"fixture-6\"].status == \"running\" and (.runs | length) == 6'")
+    worker.succeed("printf 'header = \"Authorization: Bearer %s\"\\n' \"$(cat /var/lib/hermes-fixture/gateway-key)\" | curl -fsS --config - -X POST http://localhost:8642/v1/runs/fixture-6/stop > /dev/null")
+    worker.succeed("curl -fsS http://localhost:8642/__fixture/status | jq -e '.runs[\"fixture-6\"].status == \"cancelled\" and .runs[\"fixture-6\"].stops == 1 and (.runs | length) == 6'")
     controller.succeed("pid=$(systemctl show paperclip-control -p MainPID --value); ! tr '\\0' '\\n' < /proc/$pid/environ | grep -E '^(BETTER_AUTH_SECRET|DATABASE_URL|DATABASE_MIGRATION_URL)='")
   '';
 }
