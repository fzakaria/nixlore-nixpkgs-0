From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/gitea-actions-runner: wait for container manager socket
Date: Wed, 02 Sep 2026 05:57:35 +0000
Message-ID: <559010.patch.65d1e654d9cf@nixpkgs.nixlore.dev>
In-Reply-To: <559010@nixpkgs.nixlore.dev>
References: <559010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559010/commits/65d1e654d9cf745d79e77c117556458ab0a71df2
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would earlier wait for the entire container manager service to be
running before starting up, but both docker and podman are socket
activated these days. As long as the socket is present, it should be
possible to start these services in parallel.
---
 .../continuous-integration/gitea-actions-runner.nix       | 4 ++--
 nixos/tests/gitea-actions-runner.nix                      | 8 +++++++-
 2 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
index 28c500f63608..3e2c61af9e41 100644
--- a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
+++ b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
@@ -200,10 +200,10 @@ in
               "network-online.target"
             ]
             ++ optionals wantsDocker [
-              "docker.service"
+              "docker.socket"
             ]
             ++ optionals wantsPodman [
-              "podman.service"
+              "podman.socket"
             ];
             wantedBy = [
               "multi-user.target"
diff --git a/nixos/tests/gitea-actions-runner.nix b/nixos/tests/gitea-actions-runner.nix
index f83c63e6f5c2..db21b521b541 100644
--- a/nixos/tests/gitea-actions-runner.nix
+++ b/nixos/tests/gitea-actions-runner.nix
@@ -1,4 +1,4 @@
-{ pkgs, ... }:
+{ pkgs, lib, ... }:
 {
   name = "gitea-actions-runner";
   meta = {
@@ -43,6 +43,10 @@
         };
       };
 
+      # started manually once the runner token is available
+      systemd.services.gitea-runner-host.wantedBy = lib.mkForce [ ];
+      systemd.services.gitea-runner-podman.wantedBy = lib.mkForce [ ];
+
       virtualisation.podman.enable = true;
 
       environment.systemPackages = [
@@ -112,10 +116,12 @@
           token = gitea_admin("actions generate-runner-token").strip()
           machine.succeed(f"echo TOKEN={token} > /var/lib/gitea/runner_token")
 
+          machine.systemctl("start gitea-runner-host.service")
           machine.wait_for_unit("gitea-runner-host.service")
           machine.wait_until_succeeds("curl --fail http://localhost:9101/readyz")
           machine.wait_until_succeeds("journalctl -u gitea-runner-host.service --grep 'Runner registered successfully'")
 
+          machine.systemctl("start gitea-runner-podman.service")
           machine.wait_for_unit("gitea-runner-podman.service")
           machine.wait_until_succeeds("curl --fail http://localhost:9102/readyz")
           machine.wait_until_succeeds("journalctl -u gitea-runner-podman.service --grep 'Runner registered successfully'")
