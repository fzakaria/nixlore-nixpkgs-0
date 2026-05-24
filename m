From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/85] ollama: fix interactive launch
Date: Sun, 24 May 2026 16:40:26 +0000
Message-ID: <523674.patch.9e597fac7ef8@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/9e597fac7ef86d42f3f546430c33a3c772236c63
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ol/ollama/interactive-launch-fix.patch    | 72 +++++++++++++++++++
 pkgs/by-name/ol/ollama/package.nix            |  1 +
 2 files changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/ol/ollama/interactive-launch-fix.patch

diff --git a/pkgs/by-name/ol/ollama/interactive-launch-fix.patch b/pkgs/by-name/ol/ollama/interactive-launch-fix.patch
new file mode 100644
index 000000000000..280d3b3d6ca1
--- /dev/null
+++ b/pkgs/by-name/ol/ollama/interactive-launch-fix.patch
@@ -0,0 +1,72 @@
+From e1a18fe294f6f088641edd69b54804e8d842903d Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Maciej=20Kr=C3=BCger?= <mkg20001@gmail.com>
+Date: Tue, 24 Mar 2026 12:03:05 +0100
+Subject: [PATCH] launch: skip interactive model picker in non-interactive
+ auto-approve mode
+
+When --yes --config --model are all provided, the launcher would still
+try to show the interactive model picker because --config sets
+ForceConfigure unconditionally. Now both launchSingleIntegration and
+launchEditorIntegration check for auto-approve policy with a model
+already resolved and skip the picker, using ensureModelsReady directly.
+
+Co-Authored-By: Claude Opus 4.6 <noreply@anthropic.com>
+---
+ cmd/launch/launch.go | 32 ++++++++++++++++++++++++--------
+ 1 file changed, 24 insertions(+), 8 deletions(-)
+
+diff --git a/cmd/launch/launch.go b/cmd/launch/launch.go
+index 0734bf31..b563826c 100644
+--- a/cmd/launch/launch.go
++++ b/cmd/launch/launch.go
+@@ -458,11 +458,19 @@ func (c *launcherClient) launchSingleIntegration(ctx context.Context, name strin
+ 	}
+ 
+ 	if needsConfigure {
+-		selected, err := c.selectSingleModelWithSelector(ctx, fmt.Sprintf("Select model for %s:", runner), target, DefaultSingleSelector)
+-		if err != nil {
+-			return err
++		if c.policy.Confirm == LaunchConfirmAutoApprove && target != "" {
++			// Non-interactive auto-approve with a model already specified:
++			// skip the interactive picker and use the target directly.
++			if err := c.ensureModelsReady(ctx, []string{target}); err != nil {
++				return err
++			}
++		} else {
++			selected, err := c.selectSingleModelWithSelector(ctx, fmt.Sprintf("Select model for %s:", runner), target, DefaultSingleSelector)
++			if err != nil {
++				return err
++			}
++			target = selected
+ 		}
+-		target = selected
+ 	} else if err := c.ensureModelsReady(ctx, []string{target}); err != nil {
+ 		return err
+ 	}
+@@ -484,11 +492,19 @@ func (c *launcherClient) launchEditorIntegration(ctx context.Context, name strin
+ 	models, needsConfigure := c.resolveEditorLaunchModels(ctx, saved, req)
+ 
+ 	if needsConfigure {
+-		selected, err := c.selectMultiModelsForIntegration(ctx, runner, models)
+-		if err != nil {
+-			return err
++		if c.policy.Confirm == LaunchConfirmAutoApprove && len(models) > 0 {
++			// Non-interactive auto-approve with models already resolved:
++			// skip the interactive picker and use the resolved models directly.
++			if err := c.ensureModelsReady(ctx, models); err != nil {
++				return err
++			}
++		} else {
++			selected, err := c.selectMultiModelsForIntegration(ctx, runner, models)
++			if err != nil {
++				return err
++			}
++			models = selected
+ 		}
+-		models = selected
+ 	} else if err := c.ensureModelsReady(ctx, models); err != nil {
+ 		return err
+ 	}
+-- 
+2.53.0
+
diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index 9aedee3abb14..ad2af1ccce96 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -145,6 +145,7 @@ goBuild (finalAttrs: {
 
   patches = [
     ./ollama-no-openclaw-daemon.patch
+    ./interactive-launch-fix.patch
   ];
 
   src = fetchFromGitHub {
