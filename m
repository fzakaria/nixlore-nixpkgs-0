From: =?utf-8?q?Gabriel_N=C3=BCtzi?= <gabriel.nuetzi@sdsc.ethz.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.gitlab.runner: disable `podman` runner on `aarch` properly
Date: Fri, 26 Dec 2025 14:20:37 +0000
Message-ID: <474345.patch.14963ac6abee@nixpkgs.nixlore.dev>
In-Reply-To: <474345@nixpkgs.nixlore.dev>
References: <474345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474345/commits/14963ac6abee37687ed92eb62300aa2d3bb8ecb0
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- The current tests did not correctly
  disable for the `podman` runner which only
  runs on `x86_64` due to the images pulled.

fix: add issue number for todo
---
 nixos/modules/services/misc/gitlab.md |  2 +-
 nixos/release-combined.nix            |  2 +-
 nixos/tests/gitlab/runner.nix         | 36 +++++++++++++++++----------
 nixos/tests/gitlab/runner_test.py     |  3 +++
 4 files changed, 28 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/services/misc/gitlab.md b/nixos/modules/services/misc/gitlab.md
index b583836e2ff7..f37feb9df6fe 100644
--- a/nixos/modules/services/misc/gitlab.md
+++ b/nixos/modules/services/misc/gitlab.md
@@ -143,7 +143,7 @@ configure a Gitlab Runner with caching and reasonably good security practices.
 
 ::: {#ex-gitlab-runner-podman .example}
 
-## Example: Gitlab Runner with `podman` and Nix Store Caching
+## Gitlab Runner with `podman` and Nix Store Caching
 
 The [VM tested `podman-runner`](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/gitlab/runner/podman-runner/default.nix)
 (a NixOS module for reuse) configures an advanced Gitlab runner with the following features:
diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index 6df53cfe509e..6730a9faa4d8 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -99,7 +99,7 @@ rec {
         (onFullSupported "nixos.tests.firewall")
         (onFullSupported "nixos.tests.fontconfig-default-fonts")
         (onFullSupported "nixos.tests.gitlab.gitlab")
-        (onSystems [ "x86_64-linux" ] "nixos.tests.gitlab.runner")
+        (onFullSupported "nixos.tests.gitlab.runner")
         (onFullSupported "nixos.tests.gnome")
         (onSystems [ "x86_64-linux" ] "nixos.tests.hibernate")
         (onFullSupported "nixos.tests.i3wm")
diff --git a/nixos/tests/gitlab/runner.nix b/nixos/tests/gitlab/runner.nix
index 8a97bea4b596..37e42dfa8850 100644
--- a/nixos/tests/gitlab/runner.nix
+++ b/nixos/tests/gitlab/runner.nix
@@ -25,8 +25,10 @@ let
     # The Gitlab runner where each job runs
     # on the host (not containerized and very insecure).
     shell = {
+      enabled = true; # Works on all systems.
       desc = "Shell runner (host NixOS shell, host Nix store)";
       name = "shell";
+      path = ./runner/shell-runner.nix;
       tokenFile = "${runnerTokenDir}/token-shell.env";
     };
 
@@ -36,8 +38,12 @@ let
     #  - All jobs run in an unprivileged container, e.g. with image
     #    (`local/nix`, `local/alpine`, `local/ubuntu`)
     podman = {
+      # Only enabled on x86_64-linux: due to container images.
+      # TODO: See https://github.com/NixOS/nixpkgs/issues/474409
+      enabled = pkgs.stdenv.buildPlatform.isx86_64;
       desc = "Podman runner (containers, shared containerized Nix store)";
       name = "podman";
+      path = ./runner/podman-runner;
       tokenFile = "${runnerTokenDir}/token-podman.env";
     };
   };
@@ -54,17 +60,14 @@ in
       {
         imports = [
           ../common/user-account.nix
-          (import ./runner/shell-runner.nix {
-            runnerConfig = runnerConfigs.shell;
-          })
         ]
-        # Only enable the podman runner on x86_64
-        # cause of built images.
-        ++ (lib.optional pkgs.stdenv.buildPlatform.isx86_64 (
-          import ./runner/podman-runner {
-            runnerConfig = runnerConfigs.podman;
+        # Include all runners which are enabled.
+        ++ (lib.mapAttrsToList (
+          k: runnerConfig:
+          import runnerConfig.path {
+            inherit runnerConfig;
           }
-        ));
+        ) (lib.filterAttrs (k: runnerCfg: runnerCfg.enabled) runnerConfigs));
 
         virtualisation = {
           diskSize = 10000;
@@ -169,10 +172,17 @@ in
 
       # Run all tests.
       test_connection()
-      test_register_runner(name="shell", tokenFile="${runnerConfigs.shell.tokenFile}")
-      test_register_runner(name="podman", tokenFile="${runnerConfigs.podman.tokenFile}")
+
+      # Register all runners which are enabled.
+      for name, tokenFile, enabled in [
+          ("shell", "${runnerConfigs.shell.tokenFile}", "${lib.boolToString runnerConfigs.shell.enabled}"),
+          ("podman", "${runnerConfigs.podman.tokenFile}", "${lib.boolToString runnerConfigs.podman.enabled}")]:
+        if enabled == "true":
+          test_register_runner(name=name, tokenFile=tokenFile)
+
       restart_gitlab_runner_service(runnerConfigs)
-      test_runner_registered(runnerConfigs["shell"])
-      test_runner_registered(runnerConfigs["podman"])
+
+      for config in runnerConfigs.values():
+        test_runner_registered(config)
     '';
 }
diff --git a/nixos/tests/gitlab/runner_test.py b/nixos/tests/gitlab/runner_test.py
index adc98e363915..4d0b7e80eeb8 100644
--- a/nixos/tests/gitlab/runner_test.py
+++ b/nixos/tests/gitlab/runner_test.py
@@ -116,6 +116,9 @@ def test_register_runner(name: str, tokenFile: str):
 def restart_gitlab_runner_service(runnerConfigs):
     print("==> Restart Gitlab Runner")
 
+    if len(runnerConfigs) == 0:
+        raise Exception("You must have at least one runner registered!")
+
     if any([n == "podman" for n in runnerConfigs.keys()]):
         vms.gitlab_runner.wait_for_unit("podman-nix-daemon-container.service")
         vms.gitlab_runner.wait_for_unit("podman-podman-daemon-container.service")
