From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/51] nixos/paperclip: verify in-flight gateway stop across restart
Date: Sat, 26 Sep 2026 21:00:36 +0000
Message-ID: <567242.patch.841d91c4abe1@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242/commits/841d91c4abe1cdbd424eb51ff7c04b7627757388
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep a Hermes fixture run active while systemd restarts the controller. Require the gateway stop exactly once and the persisted run to carry acknowledged cancellation after startup, in addition to the existing idle restart and API Stop coverage.

Assisted-by: OpenCode (OpenAI gpt-6-sol)
---
 nixos/tests/paperclip.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/tests/paperclip.nix b/nixos/tests/paperclip.nix
index fabbc0eaa702..170e1458b1cf 100644
--- a/nixos/tests/paperclip.nix
+++ b/nixos/tests/paperclip.nix
@@ -268,6 +268,14 @@ in
     controller.succeed(f"curl -fsS -b /run/board-cookies -H 'Content-Type: application/json' -H 'Origin: http://controller:3115' --data '{{}}' http://controller:3115/api/heartbeat-runs/{active_id}/cancel > /run/cancelled.json")
     controller.wait_until_succeeds(f"curl -fsS -b /run/board-cookies http://controller:3115/api/heartbeat-runs/{active_id} | jq -e '.status == \"cancelled\" and .resultJson.executionCancellation.state == \"acknowledged\"'", timeout=120)
     worker.succeed("curl -fsS http://localhost:8642/__fixture/status | jq -e '.runs[\"fixture-4\"].status == \"cancelled\" and .runs[\"fixture-4\"].stops == 1'")
+    worker.succeed("install -m 0600 -o hermes-fixture -g hermes-fixture /dev/null /var/lib/hermes-fixture/hold-next")
+    controller.succeed(f"curl -fsS -b /run/board-cookies -H 'Content-Type: application/json' -H 'Origin: http://controller:3115' --data '{{}}' http://controller:3115/api/agents/{agent_id}/heartbeat/invoke > /run/restart-active.json")
+    restart_id = json.loads(controller.succeed("cat /run/restart-active.json"))["id"]
+    worker.wait_until_succeeds("curl -fsS http://localhost:8642/__fixture/status | jq -e '.runs[\"fixture-5\"].status == \"running\"'", timeout=120)
+    controller.succeed("systemctl restart paperclip-control.service")
+    controller.wait_until_succeeds("curl -fsS http://controller:3115/api/health | jq -e '.status == \"ok\"'", timeout=120)
+    controller.wait_until_succeeds(f"curl -fsS -b /run/board-cookies http://controller:3115/api/heartbeat-runs/{restart_id} | jq -e '.status == \"cancelled\" and .resultJson.executionCancellation.state == \"acknowledged\"'", timeout=120)
+    worker.succeed("curl -fsS http://localhost:8642/__fixture/status | jq -e '.runs[\"fixture-5\"].status == \"cancelled\" and .runs[\"fixture-5\"].stops == 1'")
     controller.succeed("pid=$(systemctl show paperclip-control -p MainPID --value); ! tr '\\0' '\\n' < /proc/$pid/environ | grep -E '^(BETTER_AUTH_SECRET|DATABASE_URL|DATABASE_MIGRATION_URL)='")
   '';
 }
