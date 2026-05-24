From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/85] ollama: REVERT LATER patch for v0.18.2
Date: Sun, 24 May 2026 16:40:22 +0000
Message-ID: <523674.patch.978d9d413a7f@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/978d9d413a7f53c87b2cdc78a81556cd12d305d2
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ol/ollama/ollama-no-openclaw-daemon.patch    | 16 +++-------------
 1 file changed, 3 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ol/ollama/ollama-no-openclaw-daemon.patch b/pkgs/by-name/ol/ollama/ollama-no-openclaw-daemon.patch
index 8788a8437bf1..e750140fde35 100644
--- a/pkgs/by-name/ol/ollama/ollama-no-openclaw-daemon.patch
+++ b/pkgs/by-name/ol/ollama/ollama-no-openclaw-daemon.patch
@@ -1,25 +1,15 @@
 diff --git a/cmd/launch/openclaw.go b/cmd/launch/openclaw.go
-index b47dec02..c345dfc7 100644
+index 767c0bdd..4947a87b 100644
 --- a/cmd/launch/openclaw.go
 +++ b/cmd/launch/openclaw.go
-@@ -78,15 +78,11 @@ func (c *Openclaw) Run(model string, args []string) error {
+@@ -78,9 +78,7 @@ func (c *Openclaw) Run(model string, args []string) error {
  			"--skip-channels",
  			"--skip-skills",
  		}
 -		if canInstallDaemon() {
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
++		onboardArgs = append(onboardArgs, "--install-daemon")
  		cmd := exec.Command(bin, onboardArgs...)
  		cmd.Stdin = os.Stdin
  		cmd.Stdout = os.Stdout
