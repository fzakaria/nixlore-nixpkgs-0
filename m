From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/51] nixosTests.paperclip: report the stuck state when a run times out
Date: Sat, 26 Sep 2026 21:01:14 +0000
Message-ID: <567242.patch.e76230dd1635@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242/commits/e76230dd1635d9df5ae191dcfdedf6d7fc79d2aa
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Print the heartbeat run, the agent lifecycle state and the fake
gateway's run log before re-raising. The timeout then names its cause
instead of only the elapsed time.
---
 nixos/tests/paperclip.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/paperclip.nix b/nixos/tests/paperclip.nix
index 6a943da49735..195c21a8c6bd 100644
--- a/nixos/tests/paperclip.nix
+++ b/nixos/tests/paperclip.nix
@@ -339,7 +339,14 @@ in
     def invoke():
         controller.succeed(f"curl -fsS -b /run/board-cookies -H 'Content-Type: application/json' -H 'Origin: {board_url}' --data '{{}}' {board_url}/api/agents/{agent_id}/heartbeat/invoke > /run/invoked.json")
         run_id = json.loads(controller.succeed("cat /run/invoked.json"))["id"]
-        controller.wait_until_succeeds(f"curl -fsS -b /run/board-cookies {board_url}/api/heartbeat-runs/{run_id} | jq -e '.status == \"succeeded\"'", timeout=120)
+        try:
+            controller.wait_until_succeeds(f"curl -fsS -b /run/board-cookies {board_url}/api/heartbeat-runs/{run_id} | jq -e '.status == \"succeeded\"'", timeout=120)
+        except Exception:
+            # Name the stuck state rather than only the timeout.
+            print(controller.execute(f"curl -sS -b /run/board-cookies {board_url}/api/heartbeat-runs/{run_id} | jq '{{status, error, errorCode, failureCode, invocationSource}}'")[1])
+            print(controller.execute(f"curl -sS -b /run/board-cookies {board_url}/api/agents/{agent_id} | jq '{{status, lifecycleState, lifecycleHolds, pauseReason}}'")[1])
+            print(worker.execute("curl -sS http://localhost:8642/__fixture/status")[1])
+            raise
         return run_id
 
     invoke()
