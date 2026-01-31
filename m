From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] nixos/act-runner: improve option descriptions with links to upstream documentation
Date: Sat, 31 Jan 2026 11:13:31 +0000
Message-ID: <485596.patch.5b59e1717e2c@nixpkgs.nixlore.dev>
In-Reply-To: <485596@nixpkgs.nixlore.dev>
References: <485596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485596/commits/5b59e1717e2c2a87b118e2316c6dc6e8b8d63c55
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 .../services/continuous-integration/act-runner/generic.nix  | 6 ++++++
 .../act-runner/gitea-actions-runner.nix                     | 2 ++
 2 files changed, 8 insertions(+)

diff --git a/nixos/modules/services/continuous-integration/act-runner/generic.nix b/nixos/modules/services/continuous-integration/act-runner/generic.nix
index 3c1cbb4a1c2c..122a7023a9ad 100644
--- a/nixos/modules/services/continuous-integration/act-runner/generic.nix
+++ b/nixos/modules/services/continuous-integration/act-runner/generic.nix
@@ -1,5 +1,7 @@
 {
   attributeName,
+  docsUrl,
+  labelsUrl,
   mainProgram,
   name,
   prettyName,
@@ -69,6 +71,8 @@ in
       default = { };
       description = ''
         ${runnerPrettyName} instances.
+
+        See <${docsUrl}> for additional information on how to use these CI instances.
       '';
       type = attrsOf (submodule {
         options = {
@@ -126,6 +130,8 @@ in
 
               Many common actions require `bash`, `git` and `nodejs`, as well as a
               filesystem that follows the filesystem hierarchy standard.
+
+              See <${labelsUrl}> for more information.
             '';
           };
           settings = mkOption {
diff --git a/nixos/modules/services/continuous-integration/act-runner/gitea-actions-runner.nix b/nixos/modules/services/continuous-integration/act-runner/gitea-actions-runner.nix
index 9069d4bf958b..424482a61d05 100644
--- a/nixos/modules/services/continuous-integration/act-runner/gitea-actions-runner.nix
+++ b/nixos/modules/services/continuous-integration/act-runner/gitea-actions-runner.nix
@@ -2,6 +2,8 @@
   imports = [
     (import ./generic.nix {
       attributeName = "gitea-actions-runner";
+      docsUrl = "https://docs.gitea.com/usage/actions";
+      labelsUrl = "https://docs.gitea.com/usage/actions/act-runner#labels";
       mainProgram = "act_runner";
       name = "gitea";
       prettyName = "Gitea";
