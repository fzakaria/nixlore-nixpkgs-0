From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/85] ollama: patch to not install openclaw daemon
Date: Sun, 24 May 2026 16:40:21 +0000
Message-ID: <523674.patch.7e4d8ac99917@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/7e4d8ac99917d81da7354586e61d19e6d8c88f62
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ol/ollama/ollama-no-openclaw-daemon.patch | 25 +++++++++++++++++++
 pkgs/by-name/ol/ollama/package.nix            |  4 +++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/ol/ollama/ollama-no-openclaw-daemon.patch

diff --git a/pkgs/by-name/ol/ollama/ollama-no-openclaw-daemon.patch b/pkgs/by-name/ol/ollama/ollama-no-openclaw-daemon.patch
new file mode 100644
index 000000000000..8788a8437bf1
--- /dev/null
+++ b/pkgs/by-name/ol/ollama/ollama-no-openclaw-daemon.patch
@@ -0,0 +1,25 @@
+diff --git a/cmd/launch/openclaw.go b/cmd/launch/openclaw.go
+index b47dec02..c345dfc7 100644
+--- a/cmd/launch/openclaw.go
++++ b/cmd/launch/openclaw.go
+@@ -78,15 +78,11 @@ func (c *Openclaw) Run(model string, args []string) error {
+ 			"--skip-channels",
+ 			"--skip-skills",
+ 		}
+-		if canInstallDaemon() {
+-			onboardArgs = append(onboardArgs, "--install-daemon")
+-		} else {
+-			// When we can't install a daemon (e.g. no systemd, sudo dropped
+-			// XDG_RUNTIME_DIR, or container environment), skip the gateway
+-			// health check so non-interactive onboarding completes. The
+-			// gateway is started as a foreground child process after onboarding.
+-			onboardArgs = append(onboardArgs, "--skip-health")
+-		}
++		// When we can't install a daemon (e.g. no systemd, sudo dropped
++		// XDG_RUNTIME_DIR, or container environment), skip the gateway
++		// health check so non-interactive onboarding completes. The
++		// gateway is started as a foreground child process after onboarding.
++		onboardArgs = append(onboardArgs, "--skip-health")
+ 		cmd := exec.Command(bin, onboardArgs...)
+ 		cmd.Stdin = os.Stdin
+ 		cmd.Stdout = os.Stdout
diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index 155c3ee506e9..9aedee3abb14 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -143,6 +143,10 @@ goBuild (finalAttrs: {
   pname = "ollama";
   version = "0.23.4";
 
+  patches = [
+    ./ollama-no-openclaw-daemon.patch
+  ];
+
   src = fetchFromGitHub {
     owner = "ollama";
     repo = "ollama";
