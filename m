From: "sophronesis" <oleksandr.buzynnyi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ccmeter: init at 2.0.0
Date: Mon, 06 Apr 2026 10:04:46 +0000
Message-ID: <507227.patch.78e61ead15bb@nixpkgs.nixlore.dev>
In-Reply-To: <507227@nixpkgs.nixlore.dev>
References: <507227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507227/commits/78e61ead15bb0449f2f0d17fa565c3c151a8dac3
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/cc/ccmeter/package.nix | 39 +++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/cc/ccmeter/package.nix

diff --git a/pkgs/by-name/cc/ccmeter/package.nix b/pkgs/by-name/cc/ccmeter/package.nix
new file mode 100644
index 000000000000..843d61a367ba
--- /dev/null
+++ b/pkgs/by-name/cc/ccmeter/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ccmeter";
+  version = "2.0.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "hmenzagh";
+    repo = "CCMeter";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-iVPHRV+qfLl77wdyGLycYCYbtMLh3KF+TFwFI8qZPNs=";
+  };
+
+  cargoHash = "sha256-owQwUm8jbi3GItHV7UUfxyNn+htHfXEP/OfJjVLxFzs=";
+
+  # These tests hardcode 2026-04-01 timestamps, but discover_rate_limit_hits()
+  # discards hits older than 30 days, so they only pass within a month of the
+  # release date:
+  # https://github.com/hmenzagh/CCMeter/blob/v2.0.0/src/data/rate_limits.rs#L180-L182
+  checkFlags = [
+    "--skip=data::rate_limits::tests::detects_rate_limit_hit"
+    "--skip=data::rate_limits::tests::deduplicates_same_minute"
+  ];
+
+  meta = {
+    description = "TUI dashboard for tracking Claude Code usage and costs";
+    homepage = "https://github.com/hmenzagh/CCMeter";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sophronesis ];
+    platforms = lib.platforms.unix;
+    mainProgram = "ccmeter";
+  };
+})
