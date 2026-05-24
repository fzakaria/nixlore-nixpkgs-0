From: "Admin" <admin@plan.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/85] ollama: 0.20.7 -> 0.21.0
Date: Sun, 24 May 2026 16:41:09 +0000
Message-ID: <523674.patch.f182c3c48ed7@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/f182c3c48ed71783b7d7c80f0f64510da59ca226
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on NixOS/nixpkgs#510949
Rebased interactive-launch-fix.patch for refactored launch code.

Co-Authored-By: Claude Opus 4.6 (1M context) <noreply@anthropic.com>
---
 .../ol/ollama/interactive-launch-fix.patch    | 64 +++++++++----------
 pkgs/by-name/ol/ollama/package.nix            |  2 -
 2 files changed, 30 insertions(+), 36 deletions(-)

diff --git a/pkgs/by-name/ol/ollama/interactive-launch-fix.patch b/pkgs/by-name/ol/ollama/interactive-launch-fix.patch
index 5af85e1c8a26..14c6fbb33ffa 100644
--- a/pkgs/by-name/ol/ollama/interactive-launch-fix.patch
+++ b/pkgs/by-name/ol/ollama/interactive-launch-fix.patch
@@ -1,32 +1,6 @@
-diff --git a/cmd/launch/launch.go b/cmd/launch/launch.go
-index dd65466..994dc3a 100644
---- a/cmd/launch/launch.go
-+++ b/cmd/launch/launch.go
-@@ -459,11 +459,19 @@ func (c *launcherClient) launchSingleIntegration(ctx context.Context, name strin
- 	}
- 
- 	if needsConfigure {
--		selected, err := c.selectSingleModelWithSelector(ctx, fmt.Sprintf("Select model for %s:", runner), target, DefaultSingleSelector)
--		if err != nil {
--			return err
-+		if c.policy.Confirm == LaunchConfirmAutoApprove && target != "" {
-+			// Non-interactive auto-approve with a model already specified:
-+			// skip the interactive picker and use the target directly.
-+			if err := c.ensureModelsReady(ctx, []string{target}); err != nil {
-+				return err
-+			}
-+		} else {
-+			selected, err := c.selectSingleModelWithSelector(ctx, fmt.Sprintf("Select model for %s:", runner), target, DefaultSingleSelector)
-+			if err != nil {
-+				return err
-+			}
-+			target = selected
- 		}
--		target = selected
- 	} else if err := c.ensureModelsReady(ctx, []string{target}); err != nil {
- 		return err
- 	}
-@@ -485,11 +493,19 @@ func (c *launcherClient) launchEditorIntegration(ctx context.Context, name strin
+--- a/cmd/launch/launch.go	2026-04-18 00:29:59.134957259 +0200
++++ b/cmd/launch/launch.go	2026-04-18 00:30:34.865320572 +0200
+@@ -548,11 +548,19 @@
  	models, needsConfigure := c.resolveEditorLaunchModels(ctx, saved, req)
  
  	if needsConfigure {
@@ -50,11 +24,33 @@ index dd65466..994dc3a 100644
  	} else if len(models) > 0 {
  		if err := c.ensureModelsReady(ctx, models[:1]); err != nil {
  			return err
-diff --git a/cmd/launch/launch_test.go b/cmd/launch/launch_test.go
-index a9bd53c..ca2de6f 100644
---- a/cmd/launch/launch_test.go
-+++ b/cmd/launch/launch_test.go
-@@ -1966,6 +1966,112 @@ func TestLaunchIntegration_HeadlessSelectorFlowFailsWithoutPrompt(t *testing.T)
+@@ -630,11 +638,19 @@
+ 	}
+ 
+ 	if needsConfigure {
+-		selected, err := c.selectSingleModelWithSelector(ctx, fmt.Sprintf("Select model for %s:", runner), target, DefaultSingleSelector)
+-		if err != nil {
+-			return "", false, err
++		if c.policy.Confirm == LaunchConfirmAutoApprove && target != "" {
++			// Non-interactive auto-approve with a model already specified:
++			// skip the interactive picker and use the target directly.
++			if err := c.ensureModelsReady(ctx, []string{target}); err != nil {
++				return "", false, err
++			}
++		} else {
++			selected, err := c.selectSingleModelWithSelector(ctx, fmt.Sprintf("Select model for %s:", runner), target, DefaultSingleSelector)
++			if err != nil {
++				return "", false, err
++			}
++			target = selected
+ 		}
+-		target = selected
+ 	} else if err := c.ensureModelsReady(ctx, []string{target}); err != nil {
+ 		return "", false, err
+ 	}
+--- a/cmd/launch/launch_test.go	2026-04-18 00:29:59.135957270 +0200
++++ b/cmd/launch/launch_test.go	2026-04-18 00:31:11.242690668 +0200
+@@ -2460,6 +2460,112 @@
  	}
  }
  
diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index e5e8aedf9cba..ad2af1ccce96 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -285,8 +285,6 @@ goBuild (finalAttrs: {
       skippedTests = [
         "TestPushHandler/unauthorized_push" # Writes to $HOME, see https://github.com/ollama/ollama/pull/12307#pullrequestreview-3249128660
         "TestPiRun_InstallAndWebSearchLifecycle" # Requires network access to install npm packages
-        "TestOpenclawRun_ChannelSetupHappensBeforeGatewayRestart" # Uses hardcoded /bin/mkdir and /bin/cat
-        "TestOpenclawChannelSetupPreflight" # Uses hardcoded /bin/mkdir and /bin/cat
       ];
     in
     [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
