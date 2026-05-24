From: "Admin" <admin@plan.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/85] ollama: 0.20.4 -> 0.20.5
Date: Sun, 24 May 2026 16:40:57 +0000
Message-ID: <523674.patch.1efba2b39786@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/1efba2b39786f61661085d43ff1f7fe8c76b0a92
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Opus 4.6 (1M context) <noreply@anthropic.com>
---
 .../ol/ollama/interactive-launch-fix.patch    | 19 +++----------------
 pkgs/by-name/ol/ollama/package.nix            |  2 ++
 2 files changed, 5 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ol/ollama/interactive-launch-fix.patch b/pkgs/by-name/ol/ollama/interactive-launch-fix.patch
index e04e57e857c2..5af85e1c8a26 100644
--- a/pkgs/by-name/ol/ollama/interactive-launch-fix.patch
+++ b/pkgs/by-name/ol/ollama/interactive-launch-fix.patch
@@ -1,15 +1,5 @@
-From 42337e6c3b794b4b212a0a924856d116fab33a42 Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?Maciej=20Kr=C3=BCger?= <mkg20001@gmail.com>
-Date: Sun, 5 Apr 2026 01:29:56 +0200
-Subject: [PATCH] bla
-
----
- cmd/launch/launch.go      |  32 +++++++++---
- cmd/launch/launch_test.go | 106 ++++++++++++++++++++++++++++++++++++++
- 2 files changed, 130 insertions(+), 8 deletions(-)
-
 diff --git a/cmd/launch/launch.go b/cmd/launch/launch.go
-index a44569ad..f6865a4f 100644
+index dd65466..994dc3a 100644
 --- a/cmd/launch/launch.go
 +++ b/cmd/launch/launch.go
 @@ -459,11 +459,19 @@ func (c *launcherClient) launchSingleIntegration(ctx context.Context, name strin
@@ -61,7 +51,7 @@ index a44569ad..f6865a4f 100644
  		if err := c.ensureModelsReady(ctx, models[:1]); err != nil {
  			return err
 diff --git a/cmd/launch/launch_test.go b/cmd/launch/launch_test.go
-index 98c64cf9..1b370460 100644
+index a9bd53c..ca2de6f 100644
 --- a/cmd/launch/launch_test.go
 +++ b/cmd/launch/launch_test.go
 @@ -1966,6 +1966,112 @@ func TestLaunchIntegration_HeadlessSelectorFlowFailsWithoutPrompt(t *testing.T)
@@ -86,7 +76,7 @@ index 98c64cf9..1b370460 100644
 +		return nil, nil
 +	}
 +
-+	DefaultConfirmPrompt = func(prompt string) (bool, error) {
++	DefaultConfirmPrompt = func(prompt string, options ConfirmOptions) (bool, error) {
 +		return true, nil
 +	}
 +
@@ -177,6 +167,3 @@ index 98c64cf9..1b370460 100644
  type apiShowRequest struct {
  	Model string `json:"model"`
  }
--- 
-2.53.0
-
diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index ad2af1ccce96..e5e8aedf9cba 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -285,6 +285,8 @@ goBuild (finalAttrs: {
       skippedTests = [
         "TestPushHandler/unauthorized_push" # Writes to $HOME, see https://github.com/ollama/ollama/pull/12307#pullrequestreview-3249128660
         "TestPiRun_InstallAndWebSearchLifecycle" # Requires network access to install npm packages
+        "TestOpenclawRun_ChannelSetupHappensBeforeGatewayRestart" # Uses hardcoded /bin/mkdir and /bin/cat
+        "TestOpenclawChannelSetupPreflight" # Uses hardcoded /bin/mkdir and /bin/cat
       ];
     in
     [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
