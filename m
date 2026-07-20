From: "Alberto Barradas" <abcsds@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claude-swap: init at 0.22.0
Date: Mon, 20 Jul 2026 12:39:58 +0000
Message-ID: <543837.patch.37e82f09f865@nixpkgs.nixlore.dev>
In-Reply-To: <543837@nixpkgs.nixlore.dev>
References: <543837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543837/commits/37e82f09f865851c1277ba673682ad2966f21d69
X-GitHub-Login: abcsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/realiti4/claude-swap
Multi-account switcher for Claude Code with automatic rate-limit
rotation, a usage dashboard, and parallel per-account sessions.

Assisted-by: Claude Code (Claude Opus 4.8)
---
 pkgs/by-name/cl/claude-swap/package.nix | 50 +++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/cl/claude-swap/package.nix

diff --git a/pkgs/by-name/cl/claude-swap/package.nix b/pkgs/by-name/cl/claude-swap/package.nix
new file mode 100644
index 000000000000..f3e4d7dd9b81
--- /dev/null
+++ b/pkgs/by-name/cl/claude-swap/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "claude-swap";
+  version = "0.22.0";
+  disabled = python3Packages.pythonOlder "3.12";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "realiti4";
+    repo = "claude-swap";
+    tag = "v${version}";
+    hash = "sha256-jRiICzOXSiLRxM24NEj+RCqzcDgCsLtLEc6Ge+1UpPQ=";
+  };
+
+  build-system = with python3Packages; [
+    hatchling
+  ];
+
+  dependencies = with python3Packages; [
+    keyring
+    textual
+    truststore
+  ];
+
+  pythonImportsCheck = [ "claude_swap" ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+    pytest-asyncio
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Switch between multiple Claude Code accounts, with automatic rate-limit rotation, usage dashboard, and parallel sessions";
+    homepage = "https://github.com/realiti4/claude-swap";
+    changelog = "https://github.com/realiti4/claude-swap/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    mainProgram = "cswap";
+    maintainers = [ lib.maintainers.abcsds ];
+    platforms = lib.platforms.unix;
+  };
+}
