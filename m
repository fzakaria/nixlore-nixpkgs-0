From: "Alberto Barradas" <abcsds@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 66/85] ollama: 0.21.1 -> 0.22.1
Date: Sun, 24 May 2026 16:41:25 +0000
Message-ID: <523674.patch.375d39b38a41@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/375d39b38a4160189fa4480cceb7bb70d9116cad
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebase ollama-no-openclaw-daemon.patch onto the new openclaw.go shape:
upstream now sets --skip-health unconditionally and only conditionally adds
--install-daemon, so the patch just deletes the install-daemon block.

Extend postPatch openclaw_test.go substitutions for new test fixtures that
shell out to /usr/bin/env, /usr/bin/sort, and /bin/chmod.

Co-Authored-By: Claude Opus 4.7 (1M context) <noreply@anthropic.com>
---
 .../ol/ollama/ollama-no-openclaw-daemon.patch | 23 ++++---------------
 pkgs/by-name/ol/ollama/package.nix            |  4 ++--
 2 files changed, 7 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/ol/ollama/ollama-no-openclaw-daemon.patch b/pkgs/by-name/ol/ollama/ollama-no-openclaw-daemon.patch
index 8788a8437bf1..f90ccd25e1f3 100644
--- a/pkgs/by-name/ol/ollama/ollama-no-openclaw-daemon.patch
+++ b/pkgs/by-name/ol/ollama/ollama-no-openclaw-daemon.patch
@@ -1,25 +1,12 @@
-diff --git a/cmd/launch/openclaw.go b/cmd/launch/openclaw.go
-index b47dec02..c345dfc7 100644
---- a/cmd/launch/openclaw.go
-+++ b/cmd/launch/openclaw.go
-@@ -78,15 +78,11 @@ func (c *Openclaw) Run(model string, args []string) error {
+--- a/cmd/launch/openclaw.go	2026-05-02 09:00:41.122359706 +0200
++++ b/cmd/launch/openclaw.go	2026-05-02 09:00:45.082913318 +0200
+@@ -83,9 +83,6 @@
  			"--skip-channels",
  			"--skip-skills",
  		}
--		if canInstallDaemon() {
+-		if openclawCanInstallDaemon() {
 -			onboardArgs = append(onboardArgs, "--install-daemon")
--		} else {
--			// When we can't install a daemon (e.g. no systemd, sudo dropped
--			// XDG_RUNTIME_DIR, or container environment), skip the gateway
--			// health check so non-interactive onboarding completes. The
--			// gateway is started as a foreground child process after onboarding.
--			onboardArgs = append(onboardArgs, "--skip-health")
 -		}
-+		// When we can't install a daemon (e.g. no systemd, sudo dropped
-+		// XDG_RUNTIME_DIR, or container environment), skip the gateway
-+		// health check so non-interactive onboarding completes. The
-+		// gateway is started as a foreground child process after onboarding.
-+		onboardArgs = append(onboardArgs, "--skip-health")
  		cmd := exec.Command(bin, onboardArgs...)
+ 		cmd.Env = openclawInstallEnv()
  		cmd.Stdin = os.Stdin
- 		cmd.Stdout = os.Stdout
diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index fad8c5bd36a1..b6397a3adea3 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -198,10 +198,10 @@ goBuild (finalAttrs: {
     substituteInPlace version/version.go \
       --replace-fail 0.0.0 '${finalAttrs.version}'
     substituteInPlace cmd/launch/openclaw_test.go \
-      --replace-fail '/bin/mkdir' '${coreutils}/bin/mkdir' \
-      --replace-fail '/bin/cat' '${coreutils}/bin/cat' \
       --replace-fail '/usr/bin/env' '${coreutils}/bin/env' \
       --replace-fail '/usr/bin/sort' '${coreutils}/bin/sort' \
+      --replace-fail '/bin/mkdir' '${coreutils}/bin/mkdir' \
+      --replace-fail '/bin/cat' '${coreutils}/bin/cat' \
       --replace-fail '/bin/chmod' '${coreutils}/bin/chmod'
     substituteInPlace cmd/launch/hermes_test.go \
       --replace-fail '/bin/mkdir' '${coreutils}/bin/mkdir' \
