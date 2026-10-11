From: "Onni Hakala" <onni@flaky.build>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/github-runners: optionally reuse a GitHub App runner's registration
Date: Sun, 11 Oct 2026 14:43:09 +0000
Message-ID: <572837.patch.a7b7a89c2cc1@nixpkgs.nixlore.dev>
In-Reply-To: <572837@nixpkgs.nixlore.dev>
References: <572837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572837/commits/a7b7a89c2cc1bff4d6929317ca39e4b8b0a30573
X-GitHub-Login: onnimonni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A githubApp runner de-registers on every stop and registers again on every
start, ~4s of API calls and Runner.Listener configure per start. The new
opt-in githubApp.reuseRegistration keeps the registration like a tokenFile
runner does: with credentials present and an unchanged config, a start only
cleans the work directory; a failed run drops the credentials so the next
start registers again.
---
 .../github-runner/options.nix                 | 19 ++++++
 .../github-runner/service.nix                 | 64 ++++++++++++++-----
 nixos/tests/github-runner.nix                 | 38 +++++++++++
 3 files changed, 105 insertions(+), 16 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/github-runner/options.nix b/nixos/modules/services/continuous-integration/github-runner/options.nix
index 47464c318807..0e2198dca064 100644
--- a/nixos/modules/services/continuous-integration/github-runner/options.nix
+++ b/nixos/modules/services/continuous-integration/github-runner/options.nix
@@ -195,6 +195,25 @@
                       '';
                       example = "/run/secrets/github-app.pem";
                     };
+
+                    reuseRegistration = lib.mkOption {
+                      type = lib.types.bool;
+                      default = false;
+                      description = ''
+                        Keep the runner's registration across restarts instead of
+                        de-registering on stop and registering again on start, as a
+                        `tokenFile` runner already does. A start with credentials
+                        from a previous registration and an unchanged configuration
+                        then skips the GitHub API calls and the registration, and
+                        only cleans the work directory; a start without them
+                        registers as usual. After a failed run the credentials are
+                        dropped, so the next start registers again.
+
+                        Persist the runner's state directory across reboots to also
+                        keep the registration over a reboot. Has no effect on
+                        `ephemeral` runners, which register for every job.
+                      '';
+                    };
                   };
                 }
               );
diff --git a/nixos/modules/services/continuous-integration/github-runner/service.nix b/nixos/modules/services/continuous-integration/github-runner/service.nix
index 1b2bed98e23a..1c4ad9c0b22e 100644
--- a/nixos/modules/services/continuous-integration/github-runner/service.nix
+++ b/nixos/modules/services/continuous-integration/github-runner/service.nix
@@ -86,6 +86,8 @@
       name: cfg:
       let
         svcName = "github-runner-${name}";
+        # Ephemeral runners register for every job, so there is nothing to reuse.
+        reuseAppRegistration = cfg.githubApp != null && cfg.githubApp.reuseRegistration && !cfg.ephemeral;
         systemdDir = "github-runner/${name}";
 
         # %t: Runtime directory root (usually /run); see systemd.unit(5)
@@ -201,16 +203,22 @@
             # - Set up the directory structure by creating the necessary symlinks.
             ExecStartPre =
               let
-                runnerRegistrationConfig = lib.getAttrs [
-                  "ephemeral"
-                  "extraLabels"
-                  "name"
-                  "noDefaultLabels"
-                  "runnerGroup"
-                  "tokenFile"
-                  "url"
-                  "workDir"
-                ] cfg;
+                runnerRegistrationConfig =
+                  lib.getAttrs [
+                    "ephemeral"
+                    "extraLabels"
+                    "name"
+                    "noDefaultLabels"
+                    "runnerGroup"
+                    "tokenFile"
+                    "url"
+                    "workDir"
+                  ] cfg
+                  # Only App runners that reuse their registration compare it, so
+                  # other runners keep their current registration on upgrade.
+                  // lib.optionalAttrs reuseAppRegistration {
+                    githubApp = { inherit (cfg.githubApp) id login; };
+                  };
                 newConfigPath = builtins.toFile "${svcName}-config.json" (builtins.toJSON runnerRegistrationConfig);
                 currentConfigPath = "$STATE_DIRECTORY/.nixos-current-config.json";
 
@@ -262,6 +270,20 @@
                   find -H "$WORK_DIRECTORY" -mindepth 1 -delete
                 '';
                 unconfigureRunnerGitHubApp = writeScript "unconfigure-github-app" ''
+                  ${lib.optionalString reuseAppRegistration ''
+                    # Reuse the previous registration when its credentials and the
+                    # module configuration are unchanged.
+                    reusable=1
+                    for f in ${lib.concatStringsSep " " runnerCredFiles}; do
+                      [[ -s "$STATE_DIRECTORY/$f" ]] || reusable=0
+                    done
+                    ${pkgs.diffutils}/bin/diff -q '${newConfigPath}' "${currentConfigPath}" >/dev/null 2>&1 || reusable=0
+                    if [[ "$reusable" -eq 1 ]]; then
+                      echo "Reusing the existing runner registration."
+                      find -H "$WORK_DIRECTORY" -mindepth 1 -delete
+                      exit 0
+                    fi
+                  ''}
                   ${appEnv}
                   ACCESS_TOKEN="$(${lib.getExe' fetchAccessToken "github-app-access-token"})"
                   export ACCESS_TOKEN
@@ -365,12 +387,22 @@
 
             ExecStopPost = lib.optionals (cfg.githubApp != null) (
               let
-                unregister = writeScript "unregister-github-app" ''
-                  ${appEnv}
-                  ACCESS_TOKEN="$(${lib.getExe' fetchAccessToken "github-app-access-token"})"
-                  export ACCESS_TOKEN
-                  ${lib.getExe' removeRunner "github-runner-remove"} || true
-                '';
+                unregister =
+                  if reuseAppRegistration then
+                    # Keep the registration for the next start, unless this run
+                    # failed: then the next start registers again.
+                    writeScript "drop-failed-registration" ''
+                      if [[ "$SERVICE_RESULT" != success ]]; then
+                        rm -f "$1"/{.credentials,.credentials_rsaparams,.runner}
+                      fi
+                    ''
+                  else
+                    writeScript "unregister-github-app" ''
+                      ${appEnv}
+                      ACCESS_TOKEN="$(${lib.getExe' fetchAccessToken "github-app-access-token"})"
+                      export ACCESS_TOKEN
+                      ${lib.getExe' removeRunner "github-runner-remove"} || true
+                    '';
               in
               map (
                 x:
diff --git a/nixos/tests/github-runner.nix b/nixos/tests/github-runner.nix
index 2748e49f21d1..b8431ba90e8e 100644
--- a/nixos/tests/github-runner.nix
+++ b/nixos/tests/github-runner.nix
@@ -38,6 +38,20 @@
         };
       };
 
+      # A GitHub App runner that keeps its registration across restarts. Not
+      # started at boot: the test seeds its state directory first.
+      services.github-runners.test-app-reuse = {
+        enable = true;
+        url = "https://github.com/yaxitech";
+        githubApp = {
+          id = 123456;
+          login = "yaxitech";
+          privateKeyFile = appPrivateKey;
+          reuseRegistration = true;
+        };
+      };
+      systemd.services.github-runner-test-app-reuse.wantedBy = pkgs.lib.mkForce [ ];
+
       # A single org/repo entry with `count > 1` fans out into one systemd
       # service per replica, named `github-runner-<name>-<n>`.
       services.github-runners.test-replicas = {
@@ -82,6 +96,8 @@
     };
 
   testScript = ''
+    import re
+
     start_all()
 
     machine.wait_for_unit("dummy-github-com")
@@ -99,6 +115,28 @@
     # The GitHub App runner unit is generated and wired to the App auth path.
     machine.succeed("systemctl cat github-runner-test-app.service | grep -F unconfigure-github-app")
 
+    # A reused App registration skips the API and the registration, and a failed
+    # run drops its credentials so the next start registers again.
+    unit = machine.succeed("systemctl cat github-runner-test-app-reuse.service")
+    assert "drop-failed-registration" in unit, "reusing runner must not de-register on stop"
+    assert "unregister-github-app" not in unit, "reusing runner must not de-register on stop"
+    match = re.search(r"/nix/store/\S+-configure(?:\.sh)?", unit)
+    assert match is not None, "configure script not found in the unit"
+    configure = match.group(0)
+    config = machine.succeed(f"grep -o \"ln -s '[^']*'\" {configure} | cut -d\\' -f2").strip()
+    state = "/var/lib/github-runner/test-app-reuse"
+    machine.succeed(
+      f"mkdir -p {state}",
+      f"for f in .credentials .credentials_rsaparams .runner; do echo '{{}}' > {state}/$f; done",
+      f"ln -sfn {config} {state}/.nixos-current-config.json",
+      f"touch {state}/.current-token",
+    )
+    machine.succeed("systemctl start github-runner-test-app-reuse.service || true")
+    machine.wait_until_succeeds(
+      "journalctl -u github-runner-test-app-reuse | grep -F 'Reusing the existing runner registration.'"
+    )
+    machine.wait_until_succeeds(f"! test -e {state}/.runner")
+
     # `count > 1` on a single entry fans out into one unit per replica with a
     # `-<n>` suffix; there is no bare unit.
     machine.succeed("systemctl cat github-runner-test-replicas-1.service")
