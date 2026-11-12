From: "ncaq" <ncaq@ncaq.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/github-runners: restrict new token file to the service user
Date: Thu, 12 Nov 2026 08:11:16 +0000
Message-ID: <587062.patch.239857bf93dd@nixpkgs.nixlore.dev>
In-Reply-To: <587062@nixpkgs.nixlore.dev>
References: <587062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587062/commits/239857bf93dd3f52653aed38ddd199df8d6b6771
X-GitHub-Login: ncaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The root part of `ExecStartPre` placed `.new-token` in the state directory with mode 0666,
or wrote it under `umask 000` when using a GitHub App.
Create it with mode 0600 and hand it to the owner of the state directory instead,
so only the service user can read it.

The state directory already has mode 0700,
so this is defense in depth rather than a fix for a reachable leak.

File modes cannot separate runners that share a user.
A job of one runner can still read the token of another runner while the latter registers.
Document this in the description of the `user` option.

Assert the mode and the owner of the file in the NixOS test.

Assisted-by: Claude Code (claude-fable-5-2)
---
 .../continuous-integration/github-runner/options.nix     | 5 +++++
 .../continuous-integration/github-runner/service.nix     | 9 ++++++---
 nixos/tests/github-runner.nix                            | 6 ++++++
 3 files changed, 17 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/github-runner/options.nix b/nixos/modules/services/continuous-integration/github-runner/options.nix
index 47464c318807..d0c2304686a5 100644
--- a/nixos/modules/services/continuous-integration/github-runner/options.nix
+++ b/nixos/modules/services/continuous-integration/github-runner/options.nix
@@ -417,6 +417,11 @@
                 If this option and the `group` option is set to `null`,
                 the service runs as a dynamically allocated user.
 
+                Runners sharing the same user are not isolated from each other.
+                A job can read the state of any other runner running as the same user,
+                including its token while that runner registers.
+                Use a distinct user for each runner if the jobs must not access the tokens of other runners.
+
                 Also see the `group` option for an overview on the effects of the `user` and `group` settings.
               '';
               default = null;
diff --git a/nixos/modules/services/continuous-integration/github-runner/service.nix b/nixos/modules/services/continuous-integration/github-runner/service.nix
index 1b2bed98e23a..99493c6e52e2 100644
--- a/nixos/modules/services/continuous-integration/github-runner/service.nix
+++ b/nixos/modules/services/continuous-integration/github-runner/service.nix
@@ -221,8 +221,9 @@
                 ];
                 unconfigureRunner = writeScript "unconfigure" ''
                   copy_tokens() {
-                    # Copy the configured token file to the state dir and allow the service user to read the file
-                    install --mode=666 ${lib.escapeShellArg cfg.tokenFile} "${newConfigTokenPath}"
+                    # Copy the configured token file to the state dir and allow only the service user to read the file
+                    install --mode=600 ${lib.escapeShellArg cfg.tokenFile} "${newConfigTokenPath}"
+                    chown --reference="$STATE_DIRECTORY" "${newConfigTokenPath}"
                     # Also copy current file to allow for a diff on the next start
                     install --mode=600 ${lib.escapeShellArg cfg.tokenFile} "${currentConfigTokenPath}"
                   }
@@ -270,10 +271,12 @@
 
                   find "$STATE_DIRECTORY/" -mindepth 1 -delete
 
-                  umask 000
+                  umask 077
                   ${lib.getExe' fetchRegistrationToken "github-runner-registration-token"} \
                     | ${pkgs.jq}/bin/jq -r '.token' > "${newConfigTokenPath}"
                   install --mode=600 "${newConfigTokenPath}" "${currentConfigTokenPath}"
+                  # Allow only the service user to read the new token file
+                  chown --reference="$STATE_DIRECTORY" "${newConfigTokenPath}"
 
                   # Always clean workDir
                   find -H "$WORK_DIRECTORY" -mindepth 1 -delete
diff --git a/nixos/tests/github-runner.nix b/nixos/tests/github-runner.nix
index 2748e49f21d1..70d97735aac6 100644
--- a/nixos/tests/github-runner.nix
+++ b/nixos/tests/github-runner.nix
@@ -96,6 +96,12 @@
 
     machine.wait_until_succeeds("test -f /tmp/registration-connect")
 
+    # The token copy handed to the registration is readable by the service user only.
+    state_dir = "/var/lib/private/github-runner/test"
+    token_stat = machine.succeed(f"stat -c '%a %u %g' {state_dir}/.new-token").strip()
+    state_stat = machine.succeed(f"stat -c '%u %g' {state_dir}").strip()
+    assert token_stat == f"600 {state_stat}", f"unexpected mode or owner of the new token file: {token_stat}"
+
     # The GitHub App runner unit is generated and wired to the App auth path.
     machine.succeed("systemctl cat github-runner-test-app.service | grep -F unconfigure-github-app")
 
