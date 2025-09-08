From: =?utf-8?q?Gabriel_N=C3=BCtzi?= <gabriel.nuetzi@sdsc.ethz.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/28] fix: refactor for more runner tests
Date: Mon, 08 Sep 2025 09:46:48 +0000
Message-ID: <441161.patch.57665ba763e7@nixpkgs.nixlore.dev>
In-Reply-To: <441161@nixpkgs.nixlore.dev>
References: <441161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441161/commits/57665ba763e759404fb75394f2aaeade4e1e1b47
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/gitlab/runner.nix                | 182 +++++++++++++------
 nixos/tests/gitlab/runner/shell-executor.nix |  10 +-
 2 files changed, 128 insertions(+), 64 deletions(-)

diff --git a/nixos/tests/gitlab/runner.nix b/nixos/tests/gitlab/runner.nix
index 9f4d5588c4f6..27eb42b44c9d 100644
--- a/nixos/tests/gitlab/runner.nix
+++ b/nixos/tests/gitlab/runner.nix
@@ -18,7 +18,29 @@
 
 let
   initialRootPassword = "notproduction";
-  runnerTokenFile = "/run/secrets/gitlab-runner/token.env";
+
+  runnerTokenDir = "/run/secrets/gitlab-runner";
+
+  runnerConfigs = {
+    # The Gitlab runner where each job runs
+    # on the host (not containerized and very insecure).
+    "shell" = {
+      desc = "Shell Executor (host NixOS shell, host Nix store)";
+      name = "shell";
+      tokenFile = "${runnerTokenDir}/token-shell.env";
+    };
+
+    # The Gitlab runner which uses the Docker executor (we use podman).
+    # Features:
+    #  - Daemonizes the Nix store into a container.
+    #  - All jobs run in an unprivileged container, e.g. with image
+    #    (`local/nix`, `local/alpine`, `local/ubuntu`)
+    "podman" = {
+      desc = "Podman Executor (containers, shared containerized Nix store)";
+      name = "podman";
+      tokenFile = "${runnerTokenDir}/token-podman.env";
+    };
+  };
 in
 {
   name = "gitlab-runner";
@@ -35,7 +57,7 @@ in
           enable = true;
 
           services.shell-executor = import ./runner/shell-executor.nix {
-            inherit config lib runnerTokenFile;
+            runnerConfig = runnerConfigs.shell;
           };
 
           # TODO: Add here the container executor (podman, nixDaemon etc)
@@ -132,67 +154,109 @@ in
         gitlab.wait_for_file("${nodes.gitlab.services.gitlab.statePath}/tmp/sockets/gitlab.socket")
         gitlab.wait_until_succeeds("curl -sSf http://gitlab/users/sign_in")
       '';
+
+      testSetup =
+        # python
+        ''
+          import os
+          import json
+          from pathlib import Path
+          from string import Template
+          from dataclasses import dataclass
+
+          print("==> Getting secrets and headers.")
+          gitlab.succeed("cp /var/gitlab/state/config/secrets.yml /root/gitlab-secrets.yml")
+
+          gitlab.succeed(
+              "echo \"Authorization: Bearer $(curl -X POST -H 'Content-Type: application/json' -d @${auth} http://gitlab/oauth/token | ${pkgs.jq}/bin/jq -r '.access_token')\" >/tmp/headers"
+          )
+
+          gitlab.copy_from_vm("/tmp/headers")
+          out_dir = os.environ.get("out", os.getcwd())
+          gitlab_runner.copy_from_host(str(Path(out_dir, "headers")), "/tmp/headers")
+
+          print("==> Testing connection.")
+          gitlab_runner.succeed("curl -v -H @/tmp/headers http://gitlab/api/v4/version")
+
+          # Runner config data.
+          @dataclass
+          class Runner:
+              name: str
+              desc: str
+              tokenFile: str
+
+              id: str
+              token: str
+
+          runnerConfigs: dict[str, Runner] = {}
+        '';
+
+      testRegisterRunner =
+        runnerConfig:
+        # python
+        ''
+          r = Runner(name="${runnerConfig.name}",
+                     desc="${runnerConfig.desc}",
+                     tokenFile="${runnerConfig.tokenFile}",
+                     token="",
+                     id="")
+          runnerConfigs[r.name] = r
+
+          print(f"==> Create Runner '{r.name}'")
+          resp = gitlab.execute("""
+            curl -s -X POST \
+              -H 'Content-Type: application/json' \
+              -H @/tmp/headers \
+              -d @${createRunner} \
+              http://gitlab/api/v4/user/runners
+          """)[1]
+          obj = json.loads(resp)
+          r.id = obj["id"]
+          r.token = obj["token"]
+
+          # Push the token to the runner machine.
+          print("==> Push runner token to machine.")
+          tokenF = Path(out_dir, f"token-{r.name}.env")
+          with open("${runnerTokenTmpl}", "r") as f:
+              tokenData = Template(f.read()).substitute({"token": token})
+          with open(tokenF, "w") as w:
+              w.write(tokenData)
+          gitlab_runner.copy_from_host(str(tokenF), r.tokenFile)
+        '';
+
+      restartRunnerService =
+        # python
+        ''
+          print("==> Restart Gitlab Runner")
+          gitlab_runner.systemctl("restart gitlab-runner.service")
+          gitlab_runner.wait_for_unit("gitlab-runner.service")
+        '';
+
+      testRunnerConnected =
+        runnerConfig:
+        # python
+        ''
+          r = runnerConfigs["${runnerConfig.name}"]
+
+          resp = gitlab.execute(f"""
+            curl -s -X GET \
+              -H 'Content-Type: application/json' \
+              -H @/tmp/headers \
+              http://gitlab/api/v4/runners/{r.id}
+          """)[1]
+          runnerStatus = json.loads(resp)
+
+          if not runnerStatus["active"]:
+              raise Exception(f"Runner '{r.name}' [id: '{r.id}'] status is not active: {resp}")
+        '';
     in
     # python
     ''
       start_all()
     ''
     + waitForServices
-    +
-      # python
-      ''
-        import os
-        import json
-        from pathlib import Path
-        from string import Template
-
-        gitlab.succeed("cp /var/gitlab/state/config/secrets.yml /root/gitlab-secrets.yml")
-
-        gitlab.succeed(
-            "echo \"Authorization: Bearer $(curl -X POST -H 'Content-Type: application/json' -d @${auth} http://gitlab/oauth/token | ${pkgs.jq}/bin/jq -r '.access_token')\" >/tmp/headers"
-        )
-
-        gitlab.copy_from_vm("/tmp/headers")
-        out_dir = os.environ.get("out", os.getcwd())
-        gitlab_runner.copy_from_host(str(Path(out_dir, "headers")), "/tmp/headers")
-
-        # Test connection.
-        gitlab_runner.succeed("curl -v -H @/tmp/headers http://gitlab/api/v4/version")
-
-        # Create runner.
-        resp = gitlab.execute("""
-          curl -s -X POST \
-            -H 'Content-Type: application/json' \
-            -H @/tmp/headers \
-            -d @${createRunner} \
-            http://gitlab/api/v4/user/runners
-        """)[1]
-        runnerObj = json.loads(resp)
-        runnerID = runnerObj["id"]
-        token = runnerObj["token"]
-
-        # Push the token to the runner machine.
-        tokenF = Path(out_dir, "token.env")
-        with open("${runnerTokenTmpl}", "r") as f:
-            tokenData = Template(f.read()).substitute({"token": token})
-        with open(tokenF, "w") as w:
-            w.write(tokenData)
-
-        gitlab_runner.copy_from_host(str(tokenF), "${runnerTokenFile}")
-
-        # Restart the runner to pick up the token.
-        gitlab_runner.systemctl("restart gitlab-runner.service")
-        gitlab_runner.wait_for_unit("gitlab-runner.service")
-
-        resp = gitlab.execute(f"""
-          curl -s -X GET \
-            -H 'Content-Type: application/json' \
-            -H @/tmp/headers \
-            http://gitlab/api/v4/runners/{runnerID}
-        """)[1]
-        runnerStatus = json.loads(resp)
-
-        if not runnerStatus["active"]:
-            raise Exception(f"Runner status is not active: {resp}")
-      '';
+    + testSetup
+    + (testRegisterRunner runnerConfigs.shell)
+    + restartRunnerService
+    + (testRunnerConnected runnerConfigs.shell);
 }
diff --git a/nixos/tests/gitlab/runner/shell-executor.nix b/nixos/tests/gitlab/runner/shell-executor.nix
index 1379e0d9f8e3..b68975a12896 100644
--- a/nixos/tests/gitlab/runner/shell-executor.nix
+++ b/nixos/tests/gitlab/runner/shell-executor.nix
@@ -1,10 +1,10 @@
 {
-  config,
-  lib,
-  runnerTokenFile,
+  runnerConfig,
 }:
+# This is the runner config for the `nixosConfiguration.services.gitlab-runner.services.X`
 {
-  description = "NixOS Shell Executor";
-  authenticationTokenConfigFile = runnerTokenFile;
+  description = runnerConfig.desc;
+  authenticationTokenConfigFile = runnerConfig.tokenFile;
+
   executor = "shell";
 }
