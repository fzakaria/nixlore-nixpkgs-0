From: =?utf-8?q?Gabriel_N=C3=BCtzi?= <gabriel.nuetzi@sdsc.ethz.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/28] fix: add VM test for `serivces.gitlab-runner`
Date: Mon, 08 Sep 2025 09:46:46 +0000
Message-ID: <441161.patch.2122a44a7b98@nixpkgs.nixlore.dev>
In-Reply-To: <441161@nixpkgs.nixlore.dev>
References: <441161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441161/commits/2122a44a7b98af67db65353f0f40477aad4a641d
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Put all tests into `gitlab` folder.
- Add test for `gitlab-runner` service:
  - Add runner `shell-executor`.
---
 .../gitlab-runner/example/runner.nix          |   9 +-
 nixos/tests/all-tests.nix                     |   4 +-
 nixos/tests/gitlab.nix                        | 510 ------------------
 nixos/tests/gitlab/default.nix                |   5 +
 nixos/tests/gitlab/gitlab.nix                 | 510 ++++++++++++++++++
 nixos/tests/gitlab/runner.nix                 | 184 +++++++
 6 files changed, 706 insertions(+), 516 deletions(-)
 delete mode 100644 nixos/tests/gitlab.nix
 create mode 100644 nixos/tests/gitlab/default.nix
 create mode 100644 nixos/tests/gitlab/gitlab.nix
 create mode 100644 nixos/tests/gitlab/runner.nix

diff --git a/nixos/modules/services/continuous-integration/gitlab-runner/example/runner.nix b/nixos/modules/services/continuous-integration/gitlab-runner/example/runner.nix
index 8cc57c6acbbb..476a13701031 100644
--- a/nixos/modules/services/continuous-integration/gitlab-runner/example/runner.nix
+++ b/nixos/modules/services/continuous-integration/gitlab-runner/example/runner.nix
@@ -267,11 +267,10 @@ in
   # Common OCI container which should run.
   virtualisation.oci-containers = {
     backend = "podman";
-    containers =
-      {
-        nix-daemon-container = nixDaemonContainer;
-      }
-      //
+    containers = {
+      nix-daemon-container = nixDaemonContainer;
+    }
+    //
       # Workaround to add the job images to the registry.
       lib.concatMapAttrs (name: image: {
         "${name}-container" = {
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 943b72ec614f..17c749cc45be 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -642,7 +642,9 @@ in
   gitdaemon = runTest ./gitdaemon.nix;
   gitea = handleTest ./gitea.nix { giteaPackage = pkgs.gitea; };
   github-runner = runTest ./github-runner.nix;
-  gitlab = runTest ./gitlab.nix;
+  gitlab = import ./gitlab/default.nix {
+    inherit runTest;
+  };
   gitolite = runTest ./gitolite.nix;
   gitolite-fcgiwrap = runTest ./gitolite-fcgiwrap.nix;
   glance = runTest ./glance.nix;
diff --git a/nixos/tests/gitlab.nix b/nixos/tests/gitlab.nix
deleted file mode 100644
index ce2edac32386..000000000000
--- a/nixos/tests/gitlab.nix
+++ /dev/null
@@ -1,510 +0,0 @@
-# This test runs gitlab and performs the following tests:
-# - Creating users
-# - Pushing commits
-#   - over the API
-#   - over SSH
-# - Creating Merge Requests and merging them
-# - Opening and closing issues.
-# - Downloading repository archives as tar.gz and tar.bz2
-# Run with
-# [nixpkgs]$ nix-build -A nixosTests.gitlab
-
-{ pkgs, lib, ... }:
-
-let
-  inherit (import ./ssh-keys.nix pkgs) snakeOilPrivateKey snakeOilPublicKey;
-  initialRootPassword = "notproduction";
-  rootProjectId = "2";
-
-  aliceUsername = "alice";
-  aliceUserId = "2";
-  alicePassword = "R5twyCgU0uXC71wT9BBTCqLs6HFZ7h3L";
-  aliceProjectId = "1";
-  aliceProjectName = "test-alice";
-
-  bobUsername = "bob";
-  bobUserId = "3";
-  bobPassword = "XwkkBbl2SiIwabQzgcoaTbhsotijEEtF";
-  bobProjectId = "2";
-in
-{
-  name = "gitlab";
-  meta.maintainers = with lib.maintainers; [
-    globin
-    yayayayaka
-  ];
-
-  nodes = {
-    gitlab =
-      { ... }:
-      {
-        imports = [ common/user-account.nix ];
-
-        environment.systemPackages = with pkgs; [ git ];
-
-        networking.hosts."127.0.0.1" = [
-          "registry.localhost"
-          "pages.localhost"
-        ];
-        virtualisation.memorySize = 6144;
-        virtualisation.cores = 4;
-        virtualisation.useNixStoreImage = true;
-        virtualisation.writableStore = false;
-
-        systemd.services.gitlab.serviceConfig.Restart = lib.mkForce "no";
-        systemd.services.gitlab-workhorse.serviceConfig.Restart = lib.mkForce "no";
-        systemd.services.gitaly.serviceConfig.Restart = lib.mkForce "no";
-        systemd.services.gitlab-sidekiq.serviceConfig.Restart = lib.mkForce "no";
-
-        services.nginx = {
-          enable = true;
-          recommendedProxySettings = true;
-          virtualHosts = {
-            localhost = {
-              locations."/".proxyPass = "http://unix:/run/gitlab/gitlab-workhorse.socket";
-            };
-            "pages.localhost" = {
-              locations."/".proxyPass = "http://localhost:8090";
-            };
-            "registry.localhost" = {
-              locations."/".proxyPass = "http://localhost:4567";
-            };
-          };
-        };
-
-        services.openssh.enable = true;
-
-        services.dovecot2 = {
-          enable = true;
-          enableImap = true;
-        };
-
-        systemd.services.gitlab-backup.environment.BACKUP = "dump";
-
-        services.gitlab = {
-          enable = true;
-          databasePasswordFile = pkgs.writeText "dbPassword" "xo0daiF4";
-          initialRootPasswordFile = pkgs.writeText "rootPassword" initialRootPassword;
-          smtp.enable = true;
-          pages = {
-            enable = true;
-            settings.pages-domain = "pages.localhost";
-          };
-          extraConfig = {
-            incoming_email = {
-              enabled = true;
-              mailbox = "inbox";
-              address = "alice@localhost";
-              user = "alice";
-              password = "foobar";
-              host = "localhost";
-              port = 143;
-            };
-          };
-          secrets = {
-            secretFile = pkgs.writeText "secret" "Aig5zaic";
-            otpFile = pkgs.writeText "otpsecret" "Riew9mue";
-            dbFile = pkgs.writeText "dbsecret" "we2quaeZ";
-            jwsFile = pkgs.runCommand "oidcKeyBase" { } "${pkgs.openssl}/bin/openssl genrsa 2048 > $out";
-            activeRecordPrimaryKeyFile = pkgs.writeText "arprimary" "vsaYPZjTRxcbG7W6gNr95AwBmzFUd4Eu";
-            activeRecordDeterministicKeyFile = pkgs.writeText "ardeterministic" "kQarv9wb2JVP7XzLTh5f6DFcMHms4nEC";
-            activeRecordSaltFile = pkgs.writeText "arsalt" "QkgR9CfFU3MXEWGqa7LbP24AntK5ZeYw";
-          };
-
-          registry = {
-            enable = true;
-            certFile = "/var/lib/gitlab/registry_auth_cert";
-            keyFile = "/var/lib/gitlab/registry_auth_key";
-            externalAddress = "registry.localhost";
-            externalPort = 443;
-          };
-
-          # reduce memory usage
-          sidekiq.concurrency = 1;
-          puma.workers = 2;
-        };
-      };
-  };
-
-  testScript =
-    { nodes, ... }:
-    let
-      auth = pkgs.writeText "auth.json" (
-        builtins.toJSON {
-          grant_type = "password";
-          username = "root";
-          password = initialRootPassword;
-        }
-      );
-
-      createUserAlice = pkgs.writeText "create-user-alice.json" (
-        builtins.toJSON rec {
-          username = aliceUsername;
-          name = username;
-          email = "alice@localhost";
-          password = alicePassword;
-          skip_confirmation = true;
-        }
-      );
-
-      createUserBob = pkgs.writeText "create-user-bob.json" (
-        builtins.toJSON rec {
-          username = bobUsername;
-          name = username;
-          email = "bob@localhost";
-          password = bobPassword;
-          skip_confirmation = true;
-        }
-      );
-
-      aliceAuth = pkgs.writeText "alice-auth.json" (
-        builtins.toJSON {
-          grant_type = "password";
-          username = aliceUsername;
-          password = alicePassword;
-        }
-      );
-
-      bobAuth = pkgs.writeText "bob-auth.json" (
-        builtins.toJSON {
-          grant_type = "password";
-          username = bobUsername;
-          password = bobPassword;
-        }
-      );
-
-      aliceAddSSHKey = pkgs.writeText "alice-add-ssh-key.json" (
-        builtins.toJSON {
-          id = aliceUserId;
-          title = "snakeoil@nixos";
-          key = snakeOilPublicKey;
-        }
-      );
-
-      createProjectAlice = pkgs.writeText "create-project-alice.json" (
-        builtins.toJSON {
-          name = aliceProjectName;
-          visibility = "public";
-        }
-      );
-
-      putFile = pkgs.writeText "put-file.json" (
-        builtins.toJSON {
-          branch = "master";
-          author_email = "author@example.com";
-          author_name = "Firstname Lastname";
-          content = "some content";
-          commit_message = "create a new file";
-        }
-      );
-
-      mergeRequest = pkgs.writeText "merge-request.json" (
-        builtins.toJSON {
-          id = bobProjectId;
-          target_project_id = aliceProjectId;
-          source_branch = "master";
-          target_branch = "master";
-          title = "Add some other file";
-        }
-      );
-
-      newIssue = pkgs.writeText "new-issue.json" (
-        builtins.toJSON {
-          title = "useful issue title";
-        }
-      );
-
-      closeIssue = pkgs.writeText "close-issue.json" (
-        builtins.toJSON {
-          issue_iid = 1;
-          state_event = "close";
-        }
-      );
-
-      # Wait for all GitLab services to be fully started.
-      waitForServices = ''
-        gitlab.wait_for_unit("gitaly.service")
-        gitlab.wait_for_unit("gitlab-workhorse.service")
-        gitlab.wait_for_unit("gitlab-mailroom.service")
-        gitlab.wait_for_unit("gitlab.service")
-        gitlab.wait_for_unit("gitlab-pages.service")
-        gitlab.wait_for_unit("gitlab-sidekiq.service")
-        gitlab.wait_for_file("${nodes.gitlab.services.gitlab.statePath}/tmp/sockets/gitlab.socket")
-        gitlab.wait_until_succeeds("curl -sSf http://gitlab/users/sign_in")
-        gitlab.wait_for_unit("docker-registry.service")
-      '';
-
-      # The actual test of GitLab. Only push data to GitLab if
-      # `doSetup` is is true.
-      test =
-        doSetup:
-        ''
-          GIT_SSH_COMMAND = "ssh -o StrictHostKeyChecking=accept-new -o UserKnownHostsFile=/dev/null"
-
-          gitlab.succeed(
-              "curl -isSf http://gitlab | grep -i location | grep http://gitlab/users/sign_in"
-          )
-          gitlab.succeed(
-              "${pkgs.sudo}/bin/sudo -u gitlab -H gitlab-rake gitlab:check 1>&2"
-          )
-          gitlab.succeed(
-              "echo \"Authorization: Bearer $(curl -X POST -H 'Content-Type: application/json' -d @${auth} http://gitlab/oauth/token | ${pkgs.jq}/bin/jq -r '.access_token')\" >/tmp/headers"
-          )
-        ''
-        + lib.optionalString doSetup ''
-          with subtest("Create user Alice"):
-              gitlab.succeed(
-                  """[ "$(curl -o /dev/null -w '%{http_code}' -X POST -H 'Content-Type: application/json' -H @/tmp/headers -d @${createUserAlice} http://gitlab/api/v4/users)" = "201" ]"""
-              )
-              gitlab.succeed(
-                  "echo \"Authorization: Bearer $(curl -X POST -H 'Content-Type: application/json' -d @${aliceAuth} http://gitlab/oauth/token | ${pkgs.jq}/bin/jq -r '.access_token')\" >/tmp/headers-alice"
-              )
-
-          with subtest("Create user Bob"):
-              gitlab.succeed(
-                  """ [ "$(curl -o /dev/null -w '%{http_code}' -X POST -H 'Content-Type: application/json' -H @/tmp/headers -d @${createUserBob} http://gitlab/api/v4/users)" = "201" ]"""
-              )
-              gitlab.succeed(
-                  "echo \"Authorization: Bearer $(curl -X POST -H 'Content-Type: application/json' -d @${bobAuth} http://gitlab/oauth/token | ${pkgs.jq}/bin/jq -r '.access_token')\" >/tmp/headers-bob"
-              )
-
-          with subtest("Setup Git and SSH for Alice"):
-              gitlab.succeed("git config --global user.name Alice")
-              gitlab.succeed("git config --global user.email alice@nixos.invalid")
-              gitlab.succeed("mkdir -p -m 700 /root/.ssh")
-              gitlab.succeed("cat ${snakeOilPrivateKey} > /root/.ssh/id_ecdsa")
-              gitlab.succeed("chmod 600 /root/.ssh/id_ecdsa")
-              gitlab.succeed(
-                  """
-                  [ "$(curl \
-                      -o /dev/null \
-                      -w '%{http_code}' \
-                      -X POST \
-                      -H 'Content-Type: application/json' \
-                      -H @/tmp/headers-alice -d @${aliceAddSSHKey} \
-                      http://gitlab/api/v4/user/keys)" = "201" ]
-                  """
-              )
-
-          with subtest("Create a new repository"):
-              # Alice creates a new repository
-              gitlab.succeed(
-                  """
-                  [ "$(curl \
-                      -o /dev/null \
-                      -w '%{http_code}' \
-                      -X POST \
-                      -H 'Content-Type: application/json' \
-                      -H @/tmp/headers-alice \
-                      -d @${createProjectAlice} \
-                      http://gitlab/api/v4/projects)" = "201" ]
-                  """
-              )
-
-              # Alice commits an initial commit
-              gitlab.succeed(
-                  """
-                  [ "$(curl \
-                      -o /dev/null \
-                      -w '%{http_code}' \
-                      -X POST \
-                      -H 'Content-Type: application/json' \
-                      -H @/tmp/headers-alice \
-                      -d @${putFile} \
-                      http://gitlab/api/v4/projects/${aliceProjectId}/repository/files/some-file.txt)" = "201" ]"""
-              )
-
-          with subtest("git clone over HTTP"):
-              gitlab.succeed(
-                  """git clone http://gitlab/alice/${aliceProjectName}.git clone-via-http""",
-                  timeout=15
-              )
-
-          with subtest("Push a commit via SSH"):
-              gitlab.succeed(
-                  f"""GIT_SSH_COMMAND="{GIT_SSH_COMMAND}" git clone gitlab@gitlab:alice/${aliceProjectName}.git""",
-                  timeout=15
-              )
-              gitlab.succeed(
-                  """echo "a commit sent over ssh" > ${aliceProjectName}/ssh.txt"""
-              )
-              gitlab.succeed(
-                  """
-                  cd ${aliceProjectName} || exit 1
-                  git add .
-                  """
-              )
-              gitlab.succeed(
-                  """
-                  cd ${aliceProjectName} || exit 1
-                  git commit -m "Add a commit to be sent over ssh"
-                  """
-              )
-              gitlab.succeed(
-                  f"""
-                  cd ${aliceProjectName} || exit 1
-                  GIT_SSH_COMMAND="{GIT_SSH_COMMAND}" git push --set-upstream origin master
-                  """,
-                  timeout=15
-              )
-
-          with subtest("Fork a project"):
-              # Bob forks Alice's project
-              gitlab.succeed(
-                  """
-                  [ "$(curl \
-                      -o /dev/null \
-                      -w '%{http_code}' \
-                      -X POST \
-                      -H 'Content-Type: application/json' \
-                      -H @/tmp/headers-bob \
-                      http://gitlab/api/v4/projects/${aliceProjectId}/fork)" = "201" ]
-                  """
-              )
-
-              # Bob creates a commit
-              gitlab.wait_until_succeeds(
-                  """
-                  [ "$(curl \
-                      -o /dev/null \
-                      -w '%{http_code}' \
-                      -X POST \
-                      -H 'Content-Type: application/json' \
-                      -H @/tmp/headers-bob \
-                      -d @${putFile} \
-                      http://gitlab/api/v4/projects/${bobProjectId}/repository/files/some-other-file.txt)" = "201" ]
-                  """
-              )
-
-          with subtest("Create a Merge Request"):
-              # Bob opens a merge request against Alice's repository
-              gitlab.wait_until_succeeds(
-                  """
-                  [ "$(curl \
-                      -o /dev/null \
-                      -w '%{http_code}' \
-                      -X POST \
-                      -H 'Content-Type: application/json' \
-                      -H @/tmp/headers-bob \
-                      -d @${mergeRequest} \
-                      http://gitlab/api/v4/projects/${bobProjectId}/merge_requests)" = "201" ]
-                  """
-              )
-
-              # Alice merges the MR
-              gitlab.wait_until_succeeds(
-                  """
-                  [ "$(curl \
-                      -o /dev/null \
-                      -w '%{http_code}' \
-                      -X PUT \
-                      -H 'Content-Type: application/json' \
-                      -H @/tmp/headers-alice \
-                      -d @${mergeRequest} \
-                      http://gitlab/api/v4/projects/${aliceProjectId}/merge_requests/1/merge)" = "200" ]
-                  """
-              )
-
-          with subtest("Create an Issue"):
-              # Bob opens an issue on Alice's repository
-              gitlab.succeed(
-                  """[ "$(curl \
-                      -o /dev/null \
-                      -w '%{http_code}' \
-                      -X POST \
-                      -H 'Content-Type: application/json' \
-                      -H @/tmp/headers-bob \
-                      -d @${newIssue} \
-                      http://gitlab/api/v4/projects/${aliceProjectId}/issues)" = "201" ]
-                  """
-              )
-
-              # Alice closes the issue
-              gitlab.wait_until_succeeds(
-                  """
-                  [ "$(curl \
-                      -o /dev/null \
-                      -w '%{http_code}' \
-                      -X PUT \
-                      -H 'Content-Type: application/json' \
-                      -H @/tmp/headers-alice -d @${closeIssue} http://gitlab/api/v4/projects/${aliceProjectId}/issues/1)" = "200" ]
-                  """
-              )
-        ''
-        + ''
-          with subtest("Download archive.tar.gz"):
-              gitlab.succeed(
-                  """
-                  [ "$(curl \
-                      -o /dev/null \
-                      -w '%{http_code}' \
-                      -H @/tmp/headers-alice \
-                      http://gitlab/api/v4/projects/${aliceProjectId}/repository/archive.tar.gz)" = "200" ]
-                  """
-              )
-              gitlab.succeed(
-                  """
-                  curl \
-                      -H @/tmp/headers-alice \
-                      http://gitlab/api/v4/projects/${aliceProjectId}/repository/archive.tar.gz > /tmp/archive.tar.gz
-                  """
-              )
-              gitlab.succeed("test -s /tmp/archive.tar.gz")
-
-          with subtest("Download archive.tar.bz2"):
-              gitlab.succeed(
-                  """
-                  [ "$(curl \
-                      -o /dev/null \
-                      -w '%{http_code}' \
-                      -H @/tmp/headers-alice \
-                      http://gitlab/api/v4/projects/${aliceProjectId}/repository/archive.tar.bz2)" = "200" ]
-                  """
-              )
-              gitlab.succeed(
-                  """
-                  curl \
-                      -H @/tmp/headers-alice \
-                      http://gitlab/api/v4/projects/${aliceProjectId}/repository/archive.tar.bz2 > /tmp/archive.tar.bz2
-                  """
-              )
-              gitlab.succeed("test -s /tmp/archive.tar.bz2")
-        ''
-        + ''
-          with subtest("Test docker registry http is available"):
-              gitlab.succeed("curl -sSf http://registry.localhost")
-        '';
-
-    in
-    ''
-      gitlab.start()
-    ''
-    + waitForServices
-    + ''
-      gitlab.succeed("cp /var/gitlab/state/config/secrets.yml /root/gitlab-secrets.yml")
-    ''
-    + test true
-    + ''
-      gitlab.systemctl("start gitlab-backup.service")
-      gitlab.wait_for_unit("gitlab-backup.service")
-      gitlab.wait_for_file("${nodes.gitlab.services.gitlab.statePath}/backup/dump_gitlab_backup.tar")
-      gitlab.systemctl("stop postgresql gitlab-config.service gitlab.target")
-      gitlab.succeed(
-          "find ${nodes.gitlab.services.gitlab.statePath} -mindepth 1 -maxdepth 1 -not -name backup -execdir rm -r {} +"
-      )
-      gitlab.succeed("systemd-tmpfiles --create")
-      gitlab.succeed("rm -rf ${nodes.gitlab.services.postgresql.dataDir}")
-      gitlab.systemctl("start gitlab-config.service gitaly.service gitlab-postgresql.service")
-      gitlab.wait_for_file("${nodes.gitlab.services.gitlab.statePath}/tmp/sockets/gitaly.socket")
-      gitlab.succeed(
-          "sudo -u gitlab -H gitlab-rake gitlab:backup:restore RAILS_ENV=production BACKUP=dump force=yes"
-      )
-      gitlab.systemctl("start gitlab.target")
-    ''
-    + waitForServices
-    + ''
-      with subtest("Check that no secrets were auto-generated as these would be non-persistent"):
-          gitlab.succeed("diff -u /root/gitlab-secrets.yml /var/gitlab/state/config/secrets.yml")
-    ''
-    + test false;
-}
diff --git a/nixos/tests/gitlab/default.nix b/nixos/tests/gitlab/default.nix
new file mode 100644
index 000000000000..0e8841e95187
--- /dev/null
+++ b/nixos/tests/gitlab/default.nix
@@ -0,0 +1,5 @@
+{ runTest }:
+{
+  gitlab = runTest ./gitlab.nix;
+  runner = runTest ./runner.nix;
+}
diff --git a/nixos/tests/gitlab/gitlab.nix b/nixos/tests/gitlab/gitlab.nix
new file mode 100644
index 000000000000..ce2edac32386
--- /dev/null
+++ b/nixos/tests/gitlab/gitlab.nix
@@ -0,0 +1,510 @@
+# This test runs gitlab and performs the following tests:
+# - Creating users
+# - Pushing commits
+#   - over the API
+#   - over SSH
+# - Creating Merge Requests and merging them
+# - Opening and closing issues.
+# - Downloading repository archives as tar.gz and tar.bz2
+# Run with
+# [nixpkgs]$ nix-build -A nixosTests.gitlab
+
+{ pkgs, lib, ... }:
+
+let
+  inherit (import ./ssh-keys.nix pkgs) snakeOilPrivateKey snakeOilPublicKey;
+  initialRootPassword = "notproduction";
+  rootProjectId = "2";
+
+  aliceUsername = "alice";
+  aliceUserId = "2";
+  alicePassword = "R5twyCgU0uXC71wT9BBTCqLs6HFZ7h3L";
+  aliceProjectId = "1";
+  aliceProjectName = "test-alice";
+
+  bobUsername = "bob";
+  bobUserId = "3";
+  bobPassword = "XwkkBbl2SiIwabQzgcoaTbhsotijEEtF";
+  bobProjectId = "2";
+in
+{
+  name = "gitlab";
+  meta.maintainers = with lib.maintainers; [
+    globin
+    yayayayaka
+  ];
+
+  nodes = {
+    gitlab =
+      { ... }:
+      {
+        imports = [ common/user-account.nix ];
+
+        environment.systemPackages = with pkgs; [ git ];
+
+        networking.hosts."127.0.0.1" = [
+          "registry.localhost"
+          "pages.localhost"
+        ];
+        virtualisation.memorySize = 6144;
+        virtualisation.cores = 4;
+        virtualisation.useNixStoreImage = true;
+        virtualisation.writableStore = false;
+
+        systemd.services.gitlab.serviceConfig.Restart = lib.mkForce "no";
+        systemd.services.gitlab-workhorse.serviceConfig.Restart = lib.mkForce "no";
+        systemd.services.gitaly.serviceConfig.Restart = lib.mkForce "no";
+        systemd.services.gitlab-sidekiq.serviceConfig.Restart = lib.mkForce "no";
+
+        services.nginx = {
+          enable = true;
+          recommendedProxySettings = true;
+          virtualHosts = {
+            localhost = {
+              locations."/".proxyPass = "http://unix:/run/gitlab/gitlab-workhorse.socket";
+            };
+            "pages.localhost" = {
+              locations."/".proxyPass = "http://localhost:8090";
+            };
+            "registry.localhost" = {
+              locations."/".proxyPass = "http://localhost:4567";
+            };
+          };
+        };
+
+        services.openssh.enable = true;
+
+        services.dovecot2 = {
+          enable = true;
+          enableImap = true;
+        };
+
+        systemd.services.gitlab-backup.environment.BACKUP = "dump";
+
+        services.gitlab = {
+          enable = true;
+          databasePasswordFile = pkgs.writeText "dbPassword" "xo0daiF4";
+          initialRootPasswordFile = pkgs.writeText "rootPassword" initialRootPassword;
+          smtp.enable = true;
+          pages = {
+            enable = true;
+            settings.pages-domain = "pages.localhost";
+          };
+          extraConfig = {
+            incoming_email = {
+              enabled = true;
+              mailbox = "inbox";
+              address = "alice@localhost";
+              user = "alice";
+              password = "foobar";
+              host = "localhost";
+              port = 143;
+            };
+          };
+          secrets = {
+            secretFile = pkgs.writeText "secret" "Aig5zaic";
+            otpFile = pkgs.writeText "otpsecret" "Riew9mue";
+            dbFile = pkgs.writeText "dbsecret" "we2quaeZ";
+            jwsFile = pkgs.runCommand "oidcKeyBase" { } "${pkgs.openssl}/bin/openssl genrsa 2048 > $out";
+            activeRecordPrimaryKeyFile = pkgs.writeText "arprimary" "vsaYPZjTRxcbG7W6gNr95AwBmzFUd4Eu";
+            activeRecordDeterministicKeyFile = pkgs.writeText "ardeterministic" "kQarv9wb2JVP7XzLTh5f6DFcMHms4nEC";
+            activeRecordSaltFile = pkgs.writeText "arsalt" "QkgR9CfFU3MXEWGqa7LbP24AntK5ZeYw";
+          };
+
+          registry = {
+            enable = true;
+            certFile = "/var/lib/gitlab/registry_auth_cert";
+            keyFile = "/var/lib/gitlab/registry_auth_key";
+            externalAddress = "registry.localhost";
+            externalPort = 443;
+          };
+
+          # reduce memory usage
+          sidekiq.concurrency = 1;
+          puma.workers = 2;
+        };
+      };
+  };
+
+  testScript =
+    { nodes, ... }:
+    let
+      auth = pkgs.writeText "auth.json" (
+        builtins.toJSON {
+          grant_type = "password";
+          username = "root";
+          password = initialRootPassword;
+        }
+      );
+
+      createUserAlice = pkgs.writeText "create-user-alice.json" (
+        builtins.toJSON rec {
+          username = aliceUsername;
+          name = username;
+          email = "alice@localhost";
+          password = alicePassword;
+          skip_confirmation = true;
+        }
+      );
+
+      createUserBob = pkgs.writeText "create-user-bob.json" (
+        builtins.toJSON rec {
+          username = bobUsername;
+          name = username;
+          email = "bob@localhost";
+          password = bobPassword;
+          skip_confirmation = true;
+        }
+      );
+
+      aliceAuth = pkgs.writeText "alice-auth.json" (
+        builtins.toJSON {
+          grant_type = "password";
+          username = aliceUsername;
+          password = alicePassword;
+        }
+      );
+
+      bobAuth = pkgs.writeText "bob-auth.json" (
+        builtins.toJSON {
+          grant_type = "password";
+          username = bobUsername;
+          password = bobPassword;
+        }
+      );
+
+      aliceAddSSHKey = pkgs.writeText "alice-add-ssh-key.json" (
+        builtins.toJSON {
+          id = aliceUserId;
+          title = "snakeoil@nixos";
+          key = snakeOilPublicKey;
+        }
+      );
+
+      createProjectAlice = pkgs.writeText "create-project-alice.json" (
+        builtins.toJSON {
+          name = aliceProjectName;
+          visibility = "public";
+        }
+      );
+
+      putFile = pkgs.writeText "put-file.json" (
+        builtins.toJSON {
+          branch = "master";
+          author_email = "author@example.com";
+          author_name = "Firstname Lastname";
+          content = "some content";
+          commit_message = "create a new file";
+        }
+      );
+
+      mergeRequest = pkgs.writeText "merge-request.json" (
+        builtins.toJSON {
+          id = bobProjectId;
+          target_project_id = aliceProjectId;
+          source_branch = "master";
+          target_branch = "master";
+          title = "Add some other file";
+        }
+      );
+
+      newIssue = pkgs.writeText "new-issue.json" (
+        builtins.toJSON {
+          title = "useful issue title";
+        }
+      );
+
+      closeIssue = pkgs.writeText "close-issue.json" (
+        builtins.toJSON {
+          issue_iid = 1;
+          state_event = "close";
+        }
+      );
+
+      # Wait for all GitLab services to be fully started.
+      waitForServices = ''
+        gitlab.wait_for_unit("gitaly.service")
+        gitlab.wait_for_unit("gitlab-workhorse.service")
+        gitlab.wait_for_unit("gitlab-mailroom.service")
+        gitlab.wait_for_unit("gitlab.service")
+        gitlab.wait_for_unit("gitlab-pages.service")
+        gitlab.wait_for_unit("gitlab-sidekiq.service")
+        gitlab.wait_for_file("${nodes.gitlab.services.gitlab.statePath}/tmp/sockets/gitlab.socket")
+        gitlab.wait_until_succeeds("curl -sSf http://gitlab/users/sign_in")
+        gitlab.wait_for_unit("docker-registry.service")
+      '';
+
+      # The actual test of GitLab. Only push data to GitLab if
+      # `doSetup` is is true.
+      test =
+        doSetup:
+        ''
+          GIT_SSH_COMMAND = "ssh -o StrictHostKeyChecking=accept-new -o UserKnownHostsFile=/dev/null"
+
+          gitlab.succeed(
+              "curl -isSf http://gitlab | grep -i location | grep http://gitlab/users/sign_in"
+          )
+          gitlab.succeed(
+              "${pkgs.sudo}/bin/sudo -u gitlab -H gitlab-rake gitlab:check 1>&2"
+          )
+          gitlab.succeed(
+              "echo \"Authorization: Bearer $(curl -X POST -H 'Content-Type: application/json' -d @${auth} http://gitlab/oauth/token | ${pkgs.jq}/bin/jq -r '.access_token')\" >/tmp/headers"
+          )
+        ''
+        + lib.optionalString doSetup ''
+          with subtest("Create user Alice"):
+              gitlab.succeed(
+                  """[ "$(curl -o /dev/null -w '%{http_code}' -X POST -H 'Content-Type: application/json' -H @/tmp/headers -d @${createUserAlice} http://gitlab/api/v4/users)" = "201" ]"""
+              )
+              gitlab.succeed(
+                  "echo \"Authorization: Bearer $(curl -X POST -H 'Content-Type: application/json' -d @${aliceAuth} http://gitlab/oauth/token | ${pkgs.jq}/bin/jq -r '.access_token')\" >/tmp/headers-alice"
+              )
+
+          with subtest("Create user Bob"):
+              gitlab.succeed(
+                  """ [ "$(curl -o /dev/null -w '%{http_code}' -X POST -H 'Content-Type: application/json' -H @/tmp/headers -d @${createUserBob} http://gitlab/api/v4/users)" = "201" ]"""
+              )
+              gitlab.succeed(
+                  "echo \"Authorization: Bearer $(curl -X POST -H 'Content-Type: application/json' -d @${bobAuth} http://gitlab/oauth/token | ${pkgs.jq}/bin/jq -r '.access_token')\" >/tmp/headers-bob"
+              )
+
+          with subtest("Setup Git and SSH for Alice"):
+              gitlab.succeed("git config --global user.name Alice")
+              gitlab.succeed("git config --global user.email alice@nixos.invalid")
+              gitlab.succeed("mkdir -p -m 700 /root/.ssh")
+              gitlab.succeed("cat ${snakeOilPrivateKey} > /root/.ssh/id_ecdsa")
+              gitlab.succeed("chmod 600 /root/.ssh/id_ecdsa")
+              gitlab.succeed(
+                  """
+                  [ "$(curl \
+                      -o /dev/null \
+                      -w '%{http_code}' \
+                      -X POST \
+                      -H 'Content-Type: application/json' \
+                      -H @/tmp/headers-alice -d @${aliceAddSSHKey} \
+                      http://gitlab/api/v4/user/keys)" = "201" ]
+                  """
+              )
+
+          with subtest("Create a new repository"):
+              # Alice creates a new repository
+              gitlab.succeed(
+                  """
+                  [ "$(curl \
+                      -o /dev/null \
+                      -w '%{http_code}' \
+                      -X POST \
+                      -H 'Content-Type: application/json' \
+                      -H @/tmp/headers-alice \
+                      -d @${createProjectAlice} \
+                      http://gitlab/api/v4/projects)" = "201" ]
+                  """
+              )
+
+              # Alice commits an initial commit
+              gitlab.succeed(
+                  """
+                  [ "$(curl \
+                      -o /dev/null \
+                      -w '%{http_code}' \
+                      -X POST \
+                      -H 'Content-Type: application/json' \
+                      -H @/tmp/headers-alice \
+                      -d @${putFile} \
+                      http://gitlab/api/v4/projects/${aliceProjectId}/repository/files/some-file.txt)" = "201" ]"""
+              )
+
+          with subtest("git clone over HTTP"):
+              gitlab.succeed(
+                  """git clone http://gitlab/alice/${aliceProjectName}.git clone-via-http""",
+                  timeout=15
+              )
+
+          with subtest("Push a commit via SSH"):
+              gitlab.succeed(
+                  f"""GIT_SSH_COMMAND="{GIT_SSH_COMMAND}" git clone gitlab@gitlab:alice/${aliceProjectName}.git""",
+                  timeout=15
+              )
+              gitlab.succeed(
+                  """echo "a commit sent over ssh" > ${aliceProjectName}/ssh.txt"""
+              )
+              gitlab.succeed(
+                  """
+                  cd ${aliceProjectName} || exit 1
+                  git add .
+                  """
+              )
+              gitlab.succeed(
+                  """
+                  cd ${aliceProjectName} || exit 1
+                  git commit -m "Add a commit to be sent over ssh"
+                  """
+              )
+              gitlab.succeed(
+                  f"""
+                  cd ${aliceProjectName} || exit 1
+                  GIT_SSH_COMMAND="{GIT_SSH_COMMAND}" git push --set-upstream origin master
+                  """,
+                  timeout=15
+              )
+
+          with subtest("Fork a project"):
+              # Bob forks Alice's project
+              gitlab.succeed(
+                  """
+                  [ "$(curl \
+                      -o /dev/null \
+                      -w '%{http_code}' \
+                      -X POST \
+                      -H 'Content-Type: application/json' \
+                      -H @/tmp/headers-bob \
+                      http://gitlab/api/v4/projects/${aliceProjectId}/fork)" = "201" ]
+                  """
+              )
+
+              # Bob creates a commit
+              gitlab.wait_until_succeeds(
+                  """
+                  [ "$(curl \
+                      -o /dev/null \
+                      -w '%{http_code}' \
+                      -X POST \
+                      -H 'Content-Type: application/json' \
+                      -H @/tmp/headers-bob \
+                      -d @${putFile} \
+                      http://gitlab/api/v4/projects/${bobProjectId}/repository/files/some-other-file.txt)" = "201" ]
+                  """
+              )
+
+          with subtest("Create a Merge Request"):
+              # Bob opens a merge request against Alice's repository
+              gitlab.wait_until_succeeds(
+                  """
+                  [ "$(curl \
+                      -o /dev/null \
+                      -w '%{http_code}' \
+                      -X POST \
+                      -H 'Content-Type: application/json' \
+                      -H @/tmp/headers-bob \
+                      -d @${mergeRequest} \
+                      http://gitlab/api/v4/projects/${bobProjectId}/merge_requests)" = "201" ]
+                  """
+              )
+
+              # Alice merges the MR
+              gitlab.wait_until_succeeds(
+                  """
+                  [ "$(curl \
+                      -o /dev/null \
+                      -w '%{http_code}' \
+                      -X PUT \
+                      -H 'Content-Type: application/json' \
+                      -H @/tmp/headers-alice \
+                      -d @${mergeRequest} \
+                      http://gitlab/api/v4/projects/${aliceProjectId}/merge_requests/1/merge)" = "200" ]
+                  """
+              )
+
+          with subtest("Create an Issue"):
+              # Bob opens an issue on Alice's repository
+              gitlab.succeed(
+                  """[ "$(curl \
+                      -o /dev/null \
+                      -w '%{http_code}' \
+                      -X POST \
+                      -H 'Content-Type: application/json' \
+                      -H @/tmp/headers-bob \
+                      -d @${newIssue} \
+                      http://gitlab/api/v4/projects/${aliceProjectId}/issues)" = "201" ]
+                  """
+              )
+
+              # Alice closes the issue
+              gitlab.wait_until_succeeds(
+                  """
+                  [ "$(curl \
+                      -o /dev/null \
+                      -w '%{http_code}' \
+                      -X PUT \
+                      -H 'Content-Type: application/json' \
+                      -H @/tmp/headers-alice -d @${closeIssue} http://gitlab/api/v4/projects/${aliceProjectId}/issues/1)" = "200" ]
+                  """
+              )
+        ''
+        + ''
+          with subtest("Download archive.tar.gz"):
+              gitlab.succeed(
+                  """
+                  [ "$(curl \
+                      -o /dev/null \
+                      -w '%{http_code}' \
+                      -H @/tmp/headers-alice \
+                      http://gitlab/api/v4/projects/${aliceProjectId}/repository/archive.tar.gz)" = "200" ]
+                  """
+              )
+              gitlab.succeed(
+                  """
+                  curl \
+                      -H @/tmp/headers-alice \
+                      http://gitlab/api/v4/projects/${aliceProjectId}/repository/archive.tar.gz > /tmp/archive.tar.gz
+                  """
+              )
+              gitlab.succeed("test -s /tmp/archive.tar.gz")
+
+          with subtest("Download archive.tar.bz2"):
+              gitlab.succeed(
+                  """
+                  [ "$(curl \
+                      -o /dev/null \
+                      -w '%{http_code}' \
+                      -H @/tmp/headers-alice \
+                      http://gitlab/api/v4/projects/${aliceProjectId}/repository/archive.tar.bz2)" = "200" ]
+                  """
+              )
+              gitlab.succeed(
+                  """
+                  curl \
+                      -H @/tmp/headers-alice \
+                      http://gitlab/api/v4/projects/${aliceProjectId}/repository/archive.tar.bz2 > /tmp/archive.tar.bz2
+                  """
+              )
+              gitlab.succeed("test -s /tmp/archive.tar.bz2")
+        ''
+        + ''
+          with subtest("Test docker registry http is available"):
+              gitlab.succeed("curl -sSf http://registry.localhost")
+        '';
+
+    in
+    ''
+      gitlab.start()
+    ''
+    + waitForServices
+    + ''
+      gitlab.succeed("cp /var/gitlab/state/config/secrets.yml /root/gitlab-secrets.yml")
+    ''
+    + test true
+    + ''
+      gitlab.systemctl("start gitlab-backup.service")
+      gitlab.wait_for_unit("gitlab-backup.service")
+      gitlab.wait_for_file("${nodes.gitlab.services.gitlab.statePath}/backup/dump_gitlab_backup.tar")
+      gitlab.systemctl("stop postgresql gitlab-config.service gitlab.target")
+      gitlab.succeed(
+          "find ${nodes.gitlab.services.gitlab.statePath} -mindepth 1 -maxdepth 1 -not -name backup -execdir rm -r {} +"
+      )
+      gitlab.succeed("systemd-tmpfiles --create")
+      gitlab.succeed("rm -rf ${nodes.gitlab.services.postgresql.dataDir}")
+      gitlab.systemctl("start gitlab-config.service gitaly.service gitlab-postgresql.service")
+      gitlab.wait_for_file("${nodes.gitlab.services.gitlab.statePath}/tmp/sockets/gitaly.socket")
+      gitlab.succeed(
+          "sudo -u gitlab -H gitlab-rake gitlab:backup:restore RAILS_ENV=production BACKUP=dump force=yes"
+      )
+      gitlab.systemctl("start gitlab.target")
+    ''
+    + waitForServices
+    + ''
+      with subtest("Check that no secrets were auto-generated as these would be non-persistent"):
+          gitlab.succeed("diff -u /root/gitlab-secrets.yml /var/gitlab/state/config/secrets.yml")
+    ''
+    + test false;
+}
diff --git a/nixos/tests/gitlab/runner.nix b/nixos/tests/gitlab/runner.nix
new file mode 100644
index 000000000000..2d59853321c7
--- /dev/null
+++ b/nixos/tests/gitlab/runner.nix
@@ -0,0 +1,184 @@
+{
+  pkgs,
+  lib,
+  ...
+}:
+
+let
+  initialRootPassword = "notproduction";
+  runnerTokenFile = "/run/secrets/gitlab-runner/token.env";
+in
+{
+  name = "gitlab-runner";
+  meta.maintainers = with lib.maintainers; [
+    gabyx
+  ];
+
+  nodes = {
+    gitlab-runner =
+      { ... }:
+      {
+        # Define the Gitlab Runner.
+        services.gitlab-runner = {
+          enable = true;
+
+          services.nix-runner = {
+            description = "NixOS Shell Executor";
+            authenticationTokenConfigFile = runnerTokenFile;
+            executor = "shell";
+          };
+
+          settings = {
+            log_level = "info";
+          };
+
+          gracefulTermination = false;
+        };
+      };
+    gitlab =
+      { config, ... }:
+      {
+
+        imports = [ ../common/user-account.nix ];
+
+        networking.firewall.allowedTCPPorts = [
+          config.services.nginx.defaultHTTPListenPort
+        ];
+
+        environment.systemPackages = with pkgs; [ git ];
+
+        virtualisation.memorySize = 6144;
+        virtualisation.cores = 4;
+        # virtualisation.useNixStoreImage = true;
+
+        systemd.services.gitlab.serviceConfig.Restart = lib.mkForce "no";
+        systemd.services.gitlab-workhorse.serviceConfig.Restart = lib.mkForce "no";
+        systemd.services.gitaly.serviceConfig.Restart = lib.mkForce "no";
+        systemd.services.gitlab-sidekiq.serviceConfig.Restart = lib.mkForce "no";
+
+        services.nginx = {
+          enable = true;
+          recommendedProxySettings = true;
+          virtualHosts = {
+            localhost = {
+              locations."/".proxyPass = "http://unix:/run/gitlab/gitlab-workhorse.socket";
+            };
+          };
+        };
+
+        services.gitlab = {
+          enable = true;
+          databasePasswordFile = pkgs.writeText "dbPassword" "xo0daiF4";
+          initialRootPasswordFile = pkgs.writeText "rootPassword" initialRootPassword;
+          secrets = {
+            secretFile = pkgs.writeText "secret" "Aig5zaic";
+            otpFile = pkgs.writeText "otpsecret" "Riew9mue";
+            dbFile = pkgs.writeText "dbsecret" "we2quaeZ";
+            jwsFile = pkgs.runCommand "oidcKeyBase" { } "${pkgs.openssl}/bin/openssl genrsa 2048 > $out";
+            activeRecordPrimaryKeyFile = pkgs.writeText "arprimary" "vsaYPZjTRxcbG7W6gNr95AwBmzFUd4Eu";
+            activeRecordDeterministicKeyFile = pkgs.writeText "ardeterministic" "kQarv9wb2JVP7XzLTh5f6DFcMHms4nEC";
+            activeRecordSaltFile = pkgs.writeText "arsalt" "QkgR9CfFU3MXEWGqa7LbP24AntK5ZeYw";
+          };
+
+          # reduce memory usage
+          sidekiq.concurrency = 1;
+          puma.workers = 2;
+        };
+      };
+  };
+
+  testScript =
+    { nodes, ... }:
+    let
+      auth = pkgs.writeText "auth.json" (
+        builtins.toJSON {
+          grant_type = "password";
+          username = "root";
+          password = initialRootPassword;
+        }
+      );
+
+      runnerTokenTmpl = pkgs.writeText "runner-token.env" ''
+        CI_SERVER_URL=http://gitlab
+        CI_SERVER_TOKEN=$token
+      '';
+
+      createRunner = pkgs.writeText "create-runner.json" (
+        builtins.toJSON {
+          runner_type = "instance_type";
+        }
+      );
+
+      # Wait for all GitLab services to be fully started.
+      waitForServices = ''
+        gitlab.wait_for_unit("gitaly.service")
+        gitlab.wait_for_unit("gitlab-workhorse.service")
+        gitlab.wait_for_unit("gitlab.service")
+        gitlab.wait_for_unit("gitlab-sidekiq.service")
+        gitlab.wait_for_file("${nodes.gitlab.services.gitlab.statePath}/tmp/sockets/gitlab.socket")
+        gitlab.wait_until_succeeds("curl -sSf http://gitlab/users/sign_in")
+      '';
+    in
+    # python
+    ''
+      start_all()
+    ''
+    + waitForServices
+    +
+      # python
+      ''
+        import os
+        import json
+        from pathlib import Path
+        from string import Template
+
+        gitlab.succeed("cp /var/gitlab/state/config/secrets.yml /root/gitlab-secrets.yml")
+
+        gitlab.succeed(
+            "echo \"Authorization: Bearer $(curl -X POST -H 'Content-Type: application/json' -d @${auth} http://gitlab/oauth/token | ${pkgs.jq}/bin/jq -r '.access_token')\" >/tmp/headers"
+        )
+
+        gitlab.copy_from_vm("/tmp/headers")
+        out_dir = os.environ.get("out", os.getcwd())
+        gitlab_runner.copy_from_host(str(Path(out_dir, "headers")), "/tmp/headers")
+
+        # Test connection.
+        gitlab_runner.succeed("curl -v -H @/tmp/headers http://gitlab/api/v4/version")
+
+        # Create runner.
+        resp = gitlab.execute("""
+          curl -s -X POST \
+            -H 'Content-Type: application/json' \
+            -H @/tmp/headers \
+            -d @${createRunner} \
+            http://gitlab/api/v4/user/runners
+        """)[1]
+        runnerObj = json.loads(resp)
+        runnerID = runnerObj["id"]
+        token = runnerObj["token"]
+
+        # Push the token to the runner machine.
+        tokenF = Path(out_dir, "token.env")
+        with open("${runnerTokenTmpl}", "r") as f:
+            tokenData = Template(f.read()).substitute({"token": token})
+        with open(tokenF, "w") as w:
+            w.write(tokenData)
+
+        gitlab_runner.copy_from_host(str(tokenF), "${runnerTokenFile}")
+
+        # Restart the runner to pick up the token.
+        gitlab_runner.systemctl("restart gitlab-runner.service")
+        gitlab_runner.wait_for_unit("gitlab-runner.service")
+
+        resp = gitlab.execute(f"""
+          curl -s -X GET \
+            -H 'Content-Type: application/json' \
+            -H @/tmp/headers \
+            http://gitlab/api/v4/runners/{runnerID}
+        """)[1]
+        runnerStatus = json.loads(resp)
+
+        if not runnerStatus["active"]:
+            raise Exception(f"Runner status is not active: {resp}")
+      '';
+}
