From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/51] nixosTests.paperclip: serialize heartbeat policy request
Date: Sat, 26 Sep 2026 21:00:55 +0000
Message-ID: <567242.patch.57c742003ddd@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242/commits/57c742003ddd361e90c29f0e1368898414faba52
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/paperclip.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/paperclip.nix b/nixos/tests/paperclip.nix
index c8a0b4dd4d6a..b9ea103c66cd 100644
--- a/nixos/tests/paperclip.nix
+++ b/nixos/tests/paperclip.nix
@@ -303,7 +303,8 @@ in
     worker.succeed("curl -fsS http://localhost:8642/__fixture/status | jq -e '.runs[\"fixture-5\"].status == \"cancelled\" and .runs[\"fixture-5\"].stops == 1'")
     # The default permits concurrent runs; bound this agent to one slot so a
     # second board invoke is a genuine queued successor before the crash.
-    controller.succeed(f"curl -fsS -X PATCH -b /run/board-cookies -H 'Content-Type: application/json' -H 'Origin: {board_url}' --data '{{\"runtimeConfig\":{{\"heartbeat\":{{\"wakeOnDemand\":true,\"maxConcurrentRuns\":1}}}}' {board_url}/api/agents/{agent_id} > /run/serial-agent.json")
+    serial_policy = json.dumps({"runtimeConfig": {"heartbeat": {"wakeOnDemand": True, "maxConcurrentRuns": 1}}})
+    controller.succeed(f"curl -fsS -X PATCH -b /run/board-cookies -H 'Content-Type: application/json' -H 'Origin: {board_url}' --data '{serial_policy}' {board_url}/api/agents/{agent_id} > /run/serial-agent.json")
     controller.succeed("jq -e '.runtimeConfig.heartbeat.maxConcurrentRuns == 1' /run/serial-agent.json")
     worker.succeed("install -m 0600 -o hermes-fixture -g hermes-fixture /dev/null /var/lib/hermes-fixture/hold-next")
     controller.succeed(f"curl -fsS -b /run/board-cookies -H 'Content-Type: application/json' -H 'Origin: {board_url}' --data '{{}}' {board_url}/api/agents/{agent_id}/heartbeat/invoke > /run/crash-active.json")
