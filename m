From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/51] nixosTests.paperclip: hold remote work after controller loss
Date: Sat, 26 Sep 2026 21:00:53 +0000
Message-ID: <567242.patch.8465d62d2f9c@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242/commits/8465d62d2f9c7e3381ed6e5e69032d382ce9cb67
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/paperclip.nix             | 14 ++++++++++----
 pkgs/by-name/pa/paperclip/package.nix |  4 ++--
 2 files changed, 12 insertions(+), 6 deletions(-)

diff --git a/nixos/tests/paperclip.nix b/nixos/tests/paperclip.nix
index c9b538f130ec..4658df5c3734 100644
--- a/nixos/tests/paperclip.nix
+++ b/nixos/tests/paperclip.nix
@@ -305,6 +305,9 @@ in
     controller.succeed(f"curl -fsS -b /run/board-cookies -H 'Content-Type: application/json' -H 'Origin: {board_url}' --data '{{}}' {board_url}/api/agents/{agent_id}/heartbeat/invoke > /run/crash-active.json")
     crash_id = str(UUID(json.loads(controller.succeed("cat /run/crash-active.json"))["id"]))
     worker.wait_until_succeeds("curl -fsS http://localhost:8642/__fixture/status | jq -e '.runs[\"fixture-6\"].status == \"running\"'", timeout=120)
+    controller.succeed(f"curl -fsS -b /run/board-cookies -H 'Content-Type: application/json' -H 'Origin: {board_url}' --data '{{}}' {board_url}/api/agents/{agent_id}/heartbeat/invoke > /run/crash-successor.json")
+    successor_id = str(UUID(json.loads(controller.succeed("cat /run/crash-successor.json"))["id"]))
+    controller.succeed(f"curl -fsS -b /run/board-cookies {board_url}/api/heartbeat-runs/{successor_id} | jq -e '.status == \"queued\"'")
     controller.succeed("systemctl kill -s SIGKILL paperclip-control.service")
     controller.wait_until_succeeds("systemctl is-failed paperclip-control.service", timeout=30)
     worker.succeed("curl -fsS http://localhost:8642/__fixture/status | jq -e '.runs[\"fixture-6\"].status == \"running\" and (.runs | length) == 6'")
@@ -312,8 +315,11 @@ in
     controller.succeed("systemctl reset-failed paperclip-control.service")
     controller.succeed("systemctl start paperclip-control.service")
     controller.wait_until_succeeds("curl -fsS http://controller:3115/api/health | jq -e '.status == \"ok\"'", timeout=120)
-    controller.wait_until_succeeds(f"curl -fsS -b /run/board-cookies {board_url}/api/heartbeat-runs/{crash_id} | jq -e '.status == \"failed\" and .errorCode == \"process_lost\"'", timeout=120)
+    controller.wait_until_succeeds(f"curl -fsS -b /run/board-cookies {board_url}/api/heartbeat-runs/{crash_id} | jq -e '.status == \"running\" and .errorCode == \"remote_owner_unverified\"'", timeout=120)
+    controller.succeed(f"curl -fsS -b /run/board-cookies {board_url}/api/heartbeat-runs/{successor_id} | jq -e '.status == \"queued\"'")
     worker.succeed("curl -fsS http://localhost:8642/__fixture/status | jq -e '.runs[\"fixture-6\"].status == \"running\" and (.runs | length) == 6'")
+    controller.fail(f"curl -fsS -b /run/board-cookies -H 'Content-Type: application/json' -H 'Origin: {board_url}' --data '{{}}' {board_url}/api/heartbeat-runs/{crash_id}/cancel")
+    controller.succeed(f"curl -fsS -b /run/board-cookies {board_url}/api/heartbeat-runs/{crash_id} | jq -e '.status == \"running\"'")
     worker.succeed("printf 'header = \"Authorization: Bearer %s\"\\n' \"$(cat /var/lib/hermes-fixture/gateway-key)\" | curl -fsS --config - -X POST http://localhost:8642/v1/runs/fixture-6/stop > /dev/null")
     worker.succeed("curl -fsS http://localhost:8642/__fixture/status | jq -e '.runs[\"fixture-6\"].status == \"cancelled\" and .runs[\"fixture-6\"].stops == 1 and (.runs | length) == 6'")
     controller.succeed("systemctl stop paperclip-control.service")
@@ -325,9 +331,9 @@ in
     controller.wait_until_succeeds("curl -fsS http://controller:3115/api/health | jq -e '.status == \"ok\"'", timeout=120)
     assert json.loads(controller.succeed("cat /var/lib/paperclip-control/instances/control/deployment-bindings.json"))["bindings"] == bindings
     controller.succeed(f"curl -fsS -b /run/board-cookies {board_url}/api/auth/get-session | jq -e '.user.email == \"operator@example.test\"'")
-    controller.succeed(f"curl -fsS -b /run/board-cookies {board_url}/api/heartbeat-runs/{crash_id} | jq -e '.status == \"failed\" and .errorCode == \"process_lost\"'")
-    invoke()
-    worker.succeed("curl -fsS http://localhost:8642/__fixture/status | jq -e '.runs[\"fixture-7\"].callbackStatus == 401 and (.runs | length) == 7'")
+    controller.succeed(f"curl -fsS -b /run/board-cookies {board_url}/api/heartbeat-runs/{crash_id} | jq -e '.status == \"running\" and .errorCode == \"remote_owner_unverified\"'")
+    controller.succeed(f"curl -fsS -b /run/board-cookies {board_url}/api/heartbeat-runs/{successor_id} | jq -e '.status == \"queued\"'")
+    worker.succeed("curl -fsS http://localhost:8642/__fixture/status | jq -e '(.runs | length) == 6'")
     controller.succeed("pid=$(systemctl show paperclip-control -p MainPID --value); ! tr '\\0' '\\n' < /proc/$pid/environ | grep -E '^(BETTER_AUTH_SECRET|DATABASE_URL|DATABASE_MIGRATION_URL)='")
   '';
 }
diff --git a/pkgs/by-name/pa/paperclip/package.nix b/pkgs/by-name/pa/paperclip/package.nix
index bb02d14ef477..4361a77c8186 100644
--- a/pkgs/by-name/pa/paperclip/package.nix
+++ b/pkgs/by-name/pa/paperclip/package.nix
@@ -33,8 +33,8 @@ let
   src = fetchFromGitHub {
     owner = "caniko";
     repo = "paperclip";
-    rev = "666abd0ea9525e664baa6dfe7e988827143a9fa2";
-    hash = "sha256-S8u/GK/KF+fUmGSgsor6oxtFBS0TXF5wPeRQ0ocfB4k=";
+    rev = "001a8caa1a7e549a8a331b908050f4d12ec3fbfa";
+    hash = "sha256-4Y4iD4gYNUkkL+YwKFdhHc2TV9M0yLyt0NmeZztidus=";
   };
   runtimePath = lib.makeBinPath [
     coreutils
