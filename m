From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/forgejo: simplify actions test flow
Date: Fri, 16 Oct 2026 17:26:24 +0000
Message-ID: <574853.rc4297391710@nixpkgs.nixlore.dev>
In-Reply-To: <574853.patch.5b9a7ee68b95@nixpkgs.nixlore.dev>
References: <574853@nixpkgs.nixlore.dev> <574853.patch.5b9a7ee68b95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574853#discussion_r4297391710
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/forgejo.nix b/nixos/tests/forgejo.nix

```diff
diff --git a/nixos/tests/forgejo.nix b/nixos/tests/forgejo.nix
index 4f1040daaa41..7c39fac06e47 100644
--- a/nixos/tests/forgejo.nix
+++ b/nixos/tests/forgejo.nix
@@ -240,10 +240,10 @@ let
               server.fail("curl --fail http://localhost:3000/metrics")
               server.succeed('curl --fail http://localhost:3000/metrics -H "Authorization: Bearer ${metricSecret}"')
 
-          def poll_workflow_action_status(id: int = 0) -> bool:
+          def poll_workflow_action_status(_) -> bool:
               try:
                   response = server.succeed("curl --fail http://localhost:3000/api/v1/repos/test/repo/actions/tasks")
-                  status = json.loads(response).get("workflow_runs")[id].get("status")
+                  status = json.loads(response).get("workflow_runs")[0].get("status")
 
               except IndexError:
                   status = "???"
@@ -271,14 +271,6 @@ let
               client.succeed("git -C /tmp/repo commit -m 'Add dummy workflow'")
               client.succeed("git -C /tmp/repo push origin main")
 
-              # enable actions feature for this repository, defaults to disabled
-              server.succeed(
-                  "curl --fail -X PATCH http://localhost:3000/api/v1/repos/test/repo "
-                  + "-H 'Accept: application/json' -H 'Content-Type: application/json' "
-                  + f"-H 'Authorization: token {api_token}'"
-                  + ' -d \'{"has_actions":true}\'''
-              )
-
               runner_registration_response = server.succeed(
                   "curl --fail http://localhost:3000/api/v1/admin/actions/runners "
                   + f"-H 'Authorization: token {api_token}' "
@@ -294,7 +286,7 @@ let
               server.succeed("journalctl -o cat -u forgejo-runner-test.service | grep -q 'declared successfully'")
 
               with server.nested("Waiting for the workflow run to be successful"):
-                  retry(poll_workflow_action_status)
+                  retry(poll_workflow_action_status, 180)
 
           with subtest("Testing backup service"):
               server.succeed("${serverSystem}/specialisation/dump/bin/switch-to-configuration test")

```
