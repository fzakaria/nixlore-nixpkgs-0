From: "Onni Hakala" <onni@flaky.build>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/github-runners: keep a reused registration when ExecCondition skips a start
Date: Sun, 11 Oct 2026 14:43:10 +0000
Message-ID: <572837.patch.4661fc0b7529@nixpkgs.nixlore.dev>
In-Reply-To: <572837@nixpkgs.nixlore.dev>
References: <572837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572837/commits/4661fc0b7529f92cc6a7edee1f9fea25823d1075
X-GitHub-Login: onnimonni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd runs ExecStopPost with SERVICE_RESULT=exec-condition for a start an
ExecCondition= skipped (e.g. a drain); that is not a failed run.
---
 .../github-runner/service.nix                      | 10 ++++++----
 nixos/tests/github-runner.nix                      | 14 ++++++++++++++
 2 files changed, 20 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/github-runner/service.nix b/nixos/modules/services/continuous-integration/github-runner/service.nix
index 1c4ad9c0b22e..96d9b98ac7a7 100644
--- a/nixos/modules/services/continuous-integration/github-runner/service.nix
+++ b/nixos/modules/services/continuous-integration/github-runner/service.nix
@@ -390,11 +390,13 @@
                 unregister =
                   if reuseAppRegistration then
                     # Keep the registration for the next start, unless this run
-                    # failed: then the next start registers again.
+                    # failed: then the next start registers again. A start an
+                    # `ExecCondition=` skipped did not run, so it is no failure.
                     writeScript "drop-failed-registration" ''
-                      if [[ "$SERVICE_RESULT" != success ]]; then
-                        rm -f "$1"/{.credentials,.credentials_rsaparams,.runner}
-                      fi
+                      case "$SERVICE_RESULT" in
+                        success | exec-condition) ;;
+                        *) rm -f "$1"/{.credentials,.credentials_rsaparams,.runner} ;;
+                      esac
                     ''
                   else
                     writeScript "unregister-github-app" ''
diff --git a/nixos/tests/github-runner.nix b/nixos/tests/github-runner.nix
index b8431ba90e8e..92f3ffa49280 100644
--- a/nixos/tests/github-runner.nix
+++ b/nixos/tests/github-runner.nix
@@ -137,6 +137,20 @@
     )
     machine.wait_until_succeeds(f"! test -e {state}/.runner")
 
+    # A start an ExecCondition= skips (e.g. a deliberate drain) keeps the
+    # registration.
+    machine.succeed(
+      f"for f in .credentials .credentials_rsaparams .runner; do echo '{{}}' > {state}/$f; done",
+      "mkdir -p /run/systemd/system/github-runner-test-app-reuse.service.d",
+      "printf '[Service]\\nExecCondition=+/run/current-system/sw/bin/false\\n' > /run/systemd/system/github-runner-test-app-reuse.service.d/skip.conf",
+      "systemctl daemon-reload",
+    )
+    machine.succeed("systemctl start github-runner-test-app-reuse.service || true")
+    machine.wait_until_succeeds(
+      "journalctl -u github-runner-test-app-reuse | grep -F \"Skipped due to 'exec-condition'\""
+    )
+    machine.succeed(f"test -e {state}/.runner")
+
     # `count > 1` on a single entry fans out into one unit per replica with a
     # `-<n>` suffix; there is no bare unit.
     machine.succeed("systemctl cat github-runner-test-replicas-1.service")
