From: =?utf-8?q?Gabriel_N=C3=BCtzi?= <gnuetzi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/28] fix: wait for nix/podman daemon containers
Date: Mon, 08 Sep 2025 09:46:55 +0000
Message-ID: <441161.patch.323a14cda41b@nixpkgs.nixlore.dev>
In-Reply-To: <441161@nixpkgs.nixlore.dev>
References: <441161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441161/commits/323a14cda41b6b0f8e809523fa0f3ee57edfd060
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/gitlab/runner_test.py | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/gitlab/runner_test.py b/nixos/tests/gitlab/runner_test.py
index 2f74e12b57ac..2eff8cb63648 100644
--- a/nixos/tests/gitlab/runner_test.py
+++ b/nixos/tests/gitlab/runner_test.py
@@ -101,6 +101,7 @@ def test_register_runner(name: str, tokenFile: str):
     obj = json.loads(resp)
     r.id = obj["id"]
     r.token = obj["token"]
+    print("==> Registered runner '{r.id}' with token '{r.token}'.")
 
     # Push the token to the runner machine.
     print("==> Push runner token to machine.")
@@ -112,8 +113,13 @@ def test_register_runner(name: str, tokenFile: str):
     vms.gitlab_runner.copy_from_host(str(tokenF), r.tokenFile)
 
 
-def restart_gitlab_runner_service():
+def restart_gitlab_runner_service(runnerConfigs):
     print("==> Restart Gitlab Runner")
+
+    if any([r.name == "podman" for r in runnerConfigs]):
+        vms.gitlab_runner.wait_for_unit("podman-nix-daemon-container.service")
+        vms.gitlab_runner.wait_for_unit("podman-podman-daemon-container.service")
+
     vms.gitlab_runner.systemctl("restart gitlab-runner.service")
     vms.gitlab_runner.wait_for_unit("gitlab-runner.service")
 
