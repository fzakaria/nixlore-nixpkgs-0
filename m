From: "Seong Yong-ju" <sei40kr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] agent-usage: init at 0.1.4
Date: Sun, 19 Apr 2026 05:44:18 +0000
Message-ID: <511310.patch.4a8176131cee@nixpkgs.nixlore.dev>
In-Reply-To: <511310@nixpkgs.nixlore.dev>
References: <511310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511310/commits/4a8176131ceec109ebeae67d578b60955c05270b
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/agent-usage/package.nix | 34 +++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/ag/agent-usage/package.nix

diff --git a/pkgs/by-name/ag/agent-usage/package.nix b/pkgs/by-name/ag/agent-usage/package.nix
new file mode 100644
index 000000000000..295abf8028db
--- /dev/null
+++ b/pkgs/by-name/ag/agent-usage/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "agent-usage";
+  version = "0.1.4";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "raine";
+    repo = "tmux-agent-usage";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-iNXAx+hPjtNoUrAPFQZmZfFbXUgsGbqXsqHIDV4I5Ak=";
+  };
+
+  cargoHash = "sha256-Z5+4A8uZe3TwtyH7xM646MyvHM3JY4hTzStCHx0o4Bw=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Display AI agent rate limit usage in your tmux status bar";
+    homepage = "https://github.com/raine/tmux-agent-usage";
+    changelog = "https://github.com/raine/tmux-agent-usage/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    mainProgram = "agent-usage";
+    maintainers = with lib.maintainers; [ sei40kr ];
+    platforms = lib.platforms.unix;
+  };
+})
