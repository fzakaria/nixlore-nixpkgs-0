From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests/gocron: fix flakiness
Date: Mon, 07 Sep 2026 20:22:18 +0000
Message-ID: <561014.patch.5b050367f681@nixpkgs.nixlore.dev>
In-Reply-To: <561014@nixpkgs.nixlore.dev>
References: <561014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561014/commits/5b050367f681b55b29e3aa1f54ef2d6fb6e2c51b
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test would earlier be flaky because it expected the cronjob to have
finished inbetween the curl call that started it and the one inspecting
the response. The fix is to poll the endpoint until it stops reporting
the pending status.

In addition, the code has been refactored to use the builtin python json
mechanism, which cleaned up a bit of the string juggling.
---
 nixos/tests/gocron.nix | 59 ++++++++++++++++++++++++++----------------
 1 file changed, 36 insertions(+), 23 deletions(-)

diff --git a/nixos/tests/gocron.nix b/nixos/tests/gocron.nix
index 67ba07456494..705cfb84ec6f 100644
--- a/nixos/tests/gocron.nix
+++ b/nixos/tests/gocron.nix
@@ -4,43 +4,53 @@
   name = "gocron";
   meta.maintainers = with pkgs.lib.maintainers; [ juliusfreudenberger ];
 
-  nodes.machine =
-    { pkgs, ... }:
-    {
-      environment.systemPackages = [ pkgs.jq ];
-      services.gocron = {
-        enable = true;
-        settings = {
-          jobs = [
-            {
-              name = "Test job";
-              disabled_cron = true;
-              commands = [
-                "echo 'Job runs successfully'"
-              ];
-            }
-          ];
-        };
+  nodes.machine = {
+    services.gocron = {
+      enable = true;
+      settings = {
+        jobs = [
+          {
+            name = "Test job";
+            disabled_cron = true;
+            commands = [
+              "echo 'Job runs successfully'"
+            ];
+          }
+        ];
       };
     };
+  };
 
   testScript = ''
+    import json
+
+    STATUS_RUNNING = 1
+    STATUS_SUCCESSFUL = 3
+
     def gocron_is_up(_) -> bool:
       status, _ = machine.execute("curl --fail http://localhost:8156")
       return status == 0
 
     def job_is_available() -> bool:
-      status, output = machine.execute("curl http://localhost:8156/api/jobs | jq '. | length'")
-      return status == 0 and int(output) == 1
+      output = machine.succeed("curl -s http://localhost:8156/api/jobs")
+      return len(json.loads(output)) == 1
 
     def start_job():
       machine.succeed("curl -X POST http://localhost:8156/api/jobs/test-job")
 
+    def get_last_run():
+      output = machine.succeed("curl -s http://localhost:8156/api/runs/test-job")
+      runs = json.loads(output)
+      return runs[0] if runs else None
+
+    def job_has_finished(_) -> bool:
+      run = get_last_run()
+      return run is not None and run["status_id"] != STATUS_RUNNING
+
     def job_ran_successfully() -> bool:
-      output = machine.succeed("curl http://localhost:8156/api/runs/test-job | jq '.[0].status_id, .[0].logs.[2].message'")
-      split_output = output.split('\n')
-      ran_successfully = int(split_output[0]) == 3
-      log_message_as_expected = "Job runs not successfully" in split_output[1]
+      run = get_last_run()
+      ran_successfully = run["status_id"] == STATUS_SUCCESSFUL
+      log_message_as_expected = "Job runs successfully" in run["logs"][2]["message"]
       return ran_successfully and log_message_as_expected
 
     machine.wait_for_unit("gocron.service")
@@ -50,9 +60,12 @@
 
     with machine.nested("Test job"):
       if not job_is_available():
+        print("Cron job is not available")
         exit(1)
       start_job()
+      retry(job_has_finished)
       if not job_ran_successfully():
+        print("Cron job did not run successfully")
         exit(1)
   '';
 }
