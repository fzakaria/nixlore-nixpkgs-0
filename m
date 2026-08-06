From: "TANIGUCHI Kohei" <a.d.xvii.kal.mai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claude-powerline: init at 1.30.1
Date: Thu, 06 Aug 2026 18:47:00 +0000
Message-ID: <549954.patch.2e177405e4f7@nixpkgs.nixlore.dev>
In-Reply-To: <549954@nixpkgs.nixlore.dev>
References: <549954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549954/commits/2e177405e4f7fd37ced7d3c3d2efcd2370cdf838
X-GitHub-Login: cohei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/cl/claude-powerline/package.nix | 44 ++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/cl/claude-powerline/package.nix

diff --git a/pkgs/by-name/cl/claude-powerline/package.nix b/pkgs/by-name/cl/claude-powerline/package.nix
new file mode 100644
index 000000000000..d25cff4a34ea
--- /dev/null
+++ b/pkgs/by-name/cl/claude-powerline/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "claude-powerline";
+  version = "1.30.1";
+
+  src = fetchFromGitHub {
+    owner = "Owloops";
+    repo = "claude-powerline";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Kevx+gZULenAPKe0LYov+v4byCJHoauf58Xkxd53Xyw=";
+  };
+
+  npmDepsHash = "sha256-D3Z5tb4phZUMPQaXvfYiIWuwaX5YGI8ubgyV7sSJqQk=";
+
+  __structuredAttrs = true;
+
+  doCheck = true;
+  # jest forks its worker children with FORCE_COLOR=1, which fails the terminal
+  # detection cases in test/colors.test.ts. --runInBand keeps them in-process.
+  checkPhase = ''
+    runHook preCheck
+
+    npm test -- --runInBand
+
+    runHook postCheck
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Beautiful vim-style powerline for Claude Code";
+    homepage = "https://github.com/Owloops/claude-powerline";
+    changelog = "https://github.com/Owloops/claude-powerline/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ cohei ];
+    mainProgram = "claude-powerline";
+  };
+})
