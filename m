From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/51] nixosTests.paperclip: serialize crash successor fixture
Date: Sat, 26 Sep 2026 21:00:54 +0000
Message-ID: <567242.patch.51e448fc7e4b@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242/commits/51e448fc7e4b10f5f0aff4fe639fdbab51a71dbc
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/paperclip.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/tests/paperclip.nix b/nixos/tests/paperclip.nix
index 4658df5c3734..c8a0b4dd4d6a 100644
--- a/nixos/tests/paperclip.nix
+++ b/nixos/tests/paperclip.nix
@@ -301,6 +301,10 @@ in
     controller.wait_until_succeeds("curl -fsS http://controller:3115/api/health | jq -e '.status == \"ok\"'", timeout=120)
     controller.wait_until_succeeds(f"curl -fsS -b /run/board-cookies {board_url}/api/heartbeat-runs/{restart_id} | jq -e '.status == \"cancelled\" and .resultJson.executionCancellation.state == \"acknowledged\"'", timeout=120)
     worker.succeed("curl -fsS http://localhost:8642/__fixture/status | jq -e '.runs[\"fixture-5\"].status == \"cancelled\" and .runs[\"fixture-5\"].stops == 1'")
+    # The default permits concurrent runs; bound this agent to one slot so a
+    # second board invoke is a genuine queued successor before the crash.
+    controller.succeed(f"curl -fsS -X PATCH -b /run/board-cookies -H 'Content-Type: application/json' -H 'Origin: {board_url}' --data '{{\"runtimeConfig\":{{\"heartbeat\":{{\"wakeOnDemand\":true,\"maxConcurrentRuns\":1}}}}' {board_url}/api/agents/{agent_id} > /run/serial-agent.json")
+    controller.succeed("jq -e '.runtimeConfig.heartbeat.maxConcurrentRuns == 1' /run/serial-agent.json")
     worker.succeed("install -m 0600 -o hermes-fixture -g hermes-fixture /dev/null /var/lib/hermes-fixture/hold-next")
     controller.succeed(f"curl -fsS -b /run/board-cookies -H 'Content-Type: application/json' -H 'Origin: {board_url}' --data '{{}}' {board_url}/api/agents/{agent_id}/heartbeat/invoke > /run/crash-active.json")
     crash_id = str(UUID(json.loads(controller.succeed("cat /run/crash-active.json"))["id"]))
