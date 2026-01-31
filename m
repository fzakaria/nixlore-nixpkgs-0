From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/16] nixos/forgejo-runner: init
Date: Sat, 31 Jan 2026 11:13:32 +0000
Message-ID: <485596.patch.16fd1c084d8e@nixpkgs.nixlore.dev>
In-Reply-To: <485596@nixpkgs.nixlore.dev>
References: <485596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485596/commits/16fd1c084d8ebb18c6c2eba1a12da9a60bef6468
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 nixos/modules/module-list.nix                      |  1 +
 .../act-runner/forgejo-runner.nix                  | 14 ++++++++++++++
 2 files changed, 15 insertions(+)
 create mode 100644 nixos/modules/services/continuous-integration/act-runner/forgejo-runner.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 032ffc77245a..287a70e33c1d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -499,6 +499,7 @@
   ./services/computing/slurm/slurm.nix
   ./services/computing/torque/mom.nix
   ./services/computing/torque/server.nix
+  ./services/continuous-integration/act-runner/forgejo-runner.nix
   ./services/continuous-integration/act-runner/gitea-actions-runner.nix
   ./services/continuous-integration/buildbot/master.nix
   ./services/continuous-integration/buildbot/worker.nix
diff --git a/nixos/modules/services/continuous-integration/act-runner/forgejo-runner.nix b/nixos/modules/services/continuous-integration/act-runner/forgejo-runner.nix
new file mode 100644
index 000000000000..73b53fc9e022
--- /dev/null
+++ b/nixos/modules/services/continuous-integration/act-runner/forgejo-runner.nix
@@ -0,0 +1,14 @@
+{
+  imports = [
+    (import ./generic.nix {
+      attributeName = "forgejo-runner";
+      name = "forgejo";
+      prettyName = "Forgejo";
+      runnerPrettyName = "Forgejo Runner";
+      srcUrl = "https://code.forgejo.org/forgejo/runner";
+      docsUrl = "https://forgejo.org/docs/latest/user/actions/overview";
+      labelsUrl = "https://forgejo.org/docs/latest/admin/actions";
+      mainProgram = "forgejo-runner";
+    })
+  ];
+}
