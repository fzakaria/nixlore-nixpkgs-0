From: "Admin" <admin@plan.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 68/85] ollama: rebase interactive-launch-fix patch for 0.23.1
Date: Sun, 24 May 2026 16:41:27 +0000
Message-ID: <523674.patch.c91efeceeee3@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/c91efeceeee35dc3f6ff7720b683b0fd31cc0536
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

selectSingleModelWithSelector was renamed to selectSingleModelWithSelectorReady
and gained a skipReadiness parameter. Update the second hunk of
interactive-launch-fix.patch to match the new signature so the patch
applies cleanly to upstream 0.23.1.

Co-Authored-By: Claude Opus 4.7 (1M context) <noreply@anthropic.com>
---
 .../ol/ollama/interactive-launch-fix.patch    | 24 +++++++++----------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ol/ollama/interactive-launch-fix.patch b/pkgs/by-name/ol/ollama/interactive-launch-fix.patch
index 14c6fbb33ffa..b8d143daa2be 100644
--- a/pkgs/by-name/ol/ollama/interactive-launch-fix.patch
+++ b/pkgs/by-name/ol/ollama/interactive-launch-fix.patch
@@ -1,6 +1,6 @@
---- a/cmd/launch/launch.go	2026-04-18 00:29:59.134957259 +0200
-+++ b/cmd/launch/launch.go	2026-04-18 00:30:34.865320572 +0200
-@@ -548,11 +548,19 @@
+--- a/cmd/launch/launch.go
++++ b/cmd/launch/launch.go
+@@ -694,11 +694,19 @@
  	models, needsConfigure := c.resolveEditorLaunchModels(ctx, saved, req)
  
  	if needsConfigure {
@@ -24,11 +24,11 @@
  	} else if len(models) > 0 {
  		if err := c.ensureModelsReady(ctx, models[:1]); err != nil {
  			return err
-@@ -630,11 +638,19 @@
+@@ -911,11 +919,19 @@
  	}
  
  	if needsConfigure {
--		selected, err := c.selectSingleModelWithSelector(ctx, fmt.Sprintf("Select model for %s:", runner), target, DefaultSingleSelector)
+-		selected, err := c.selectSingleModelWithSelectorReady(ctx, fmt.Sprintf("Select model for %s:", runner), target, DefaultSingleSelector, !skipReadiness)
 -		if err != nil {
 -			return "", false, err
 +		if c.policy.Confirm == LaunchConfirmAutoApprove && target != "" {
@@ -38,19 +38,19 @@
 +				return "", false, err
 +			}
 +		} else {
-+			selected, err := c.selectSingleModelWithSelector(ctx, fmt.Sprintf("Select model for %s:", runner), target, DefaultSingleSelector)
++			selected, err := c.selectSingleModelWithSelectorReady(ctx, fmt.Sprintf("Select model for %s:", runner), target, DefaultSingleSelector, !skipReadiness)
 +			if err != nil {
 +				return "", false, err
 +			}
 +			target = selected
  		}
 -		target = selected
- 	} else if err := c.ensureModelsReady(ctx, []string{target}); err != nil {
- 		return "", false, err
- 	}
---- a/cmd/launch/launch_test.go	2026-04-18 00:29:59.135957270 +0200
-+++ b/cmd/launch/launch_test.go	2026-04-18 00:31:11.242690668 +0200
-@@ -2460,6 +2460,112 @@
+ 	} else if !skipReadiness {
+ 		if err := c.ensureModelsReady(ctx, []string{target}); err != nil {
+ 			return "", false, err
+--- a/cmd/launch/launch_test.go
++++ b/cmd/launch/launch_test.go
+@@ -3004,6 +3004,112 @@
  	}
  }
  
