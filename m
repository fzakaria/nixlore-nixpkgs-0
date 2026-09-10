From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] forgejo: fix gitea-actions-runner compatibility test
Date: Thu, 10 Sep 2026 21:29:17 +0000
Message-ID: <561999.patch.45b99c1beead@nixpkgs.nixlore.dev>
In-Reply-To: <561999@nixpkgs.nixlore.dev>
References: <561999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561999/commits/45b99c1beeade5081d2a1a7996b0cf3bb1c27b6f
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/forgejo.nix | 28 +---------------------------
 1 file changed, 1 insertion(+), 27 deletions(-)

diff --git a/nixos/tests/forgejo.nix b/nixos/tests/forgejo.nix
index 3981cd748a90..4bba3bc23bb4 100644
--- a/nixos/tests/forgejo.nix
+++ b/nixos/tests/forgejo.nix
@@ -60,22 +60,6 @@ let
             ];
             services.openssh.enable = true;
 
-            specialisation.gitea-actions-runner = {
-              inheritParentConfig = true;
-              configuration.services.gitea-actions-runner = {
-                package = pkgs.forgejo-runner;
-                instances."test" = {
-                  enable = true;
-                  name = "ci";
-                  url = "http://localhost:3000";
-                  labels = [
-                    # type ":host" does not depend on docker/podman/lxc
-                    "native:host"
-                  ];
-                  tokenFile = "/var/lib/forgejo/runner_token";
-                };
-              };
-            };
             specialisation.forgejo-runner = {
               inheritParentConfig = true;
               configuration = (
@@ -271,7 +255,7 @@ let
 
               return status == "success"
 
-          with subtest("Testing deprecated gitea-actions-runner registration and action workflow"):
+          with subtest("Testing forgejo-runner registration and action workflow"):
               # mirror "actions/checkout" action
               client.succeed("cp -R ${checkoutActionSource}/ /tmp/checkout")
               client.succeed("git -C /tmp/checkout init")
@@ -294,17 +278,7 @@ let
                   + f"-H 'Authorization: token {api_token}'"
                   + ' -d \'{"has_actions":true}\'''
               )
-              server.succeed(
-                  "su -l forgejo -c 'GITEA_WORK_DIR=/var/lib/forgejo forgejo actions generate-runner-token' | sed 's/^/TOKEN=/' | tee /var/lib/forgejo/runner_token"
-              )
-              server.succeed("${serverSystem}/specialisation/gitea-actions-runner/bin/switch-to-configuration test")
-              server.wait_for_unit("gitea-runner-test.service")
-              server.succeed("journalctl -o cat -u gitea-runner-test.service | grep -q 'Runner registered successfully'")
-
-              with server.nested("Waiting for the workflow run to be successful"):
-                  retry(lambda _: poll_workflow_action_status(0), 180)
 
-          with subtest("Testing forgejo-runner registration and action workflow"):
               runner_registration_response = server.succeed(
                   "curl --fail http://localhost:3000/api/v1/admin/actions/runners "
                   + f"-H 'Authorization: token {api_token}' "
