From: "Gautham Venkataraman" <gauthsvenkat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] claude-monitor: init at 3.1.0
Date: Thu, 21 Aug 2025 18:23:05 +0000
Message-ID: <435630.patch.382b34a70263@nixpkgs.nixlore.dev>
In-Reply-To: <435630@nixpkgs.nixlore.dev>
References: <435630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435630/commits/382b34a702632764df8a93053a993ab96b6886aa
X-GitHub-Login: gauthsvenkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Maciek-roboblog/Claude-Code-Usage-Monitor/releases/tag/v3.1.0
---
 pkgs/by-name/cl/claude-monitor/package.nix | 69 ++++++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/cl/claude-monitor/package.nix

diff --git a/pkgs/by-name/cl/claude-monitor/package.nix b/pkgs/by-name/cl/claude-monitor/package.nix
new file mode 100644
index 000000000000..e5757bdaf3ed
--- /dev/null
+++ b/pkgs/by-name/cl/claude-monitor/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "claude-monitor";
+  version = "3.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Maciek-roboblog";
+    repo = "Claude-Code-Usage-Monitor";
+    tag = "v${version}";
+    hash = "sha256-v5ooniaN1iVerBW77/00SpghIVE1j8cl2WENcPnS66M=";
+  };
+
+  build-system = with python3.pkgs; [ setuptools ];
+
+  dependencies = with python3.pkgs; [
+    numpy
+    pydantic
+    pydantic-settings
+    pytz
+    pyyaml
+    rich
+    tomli
+    tzdata
+  ];
+
+  nativeCheckInputs = with python3.pkgs; [
+    pytest-asyncio
+    pytest-benchmark
+    pytest-cov
+    pytest-mock
+    pytestCheckHook
+  ];
+
+  # Some tests need writable home directory
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  # Disable coverage requirement for nixpkgs build
+  pytestFlags = [ "--no-cov" ];
+
+  # Platform-specific tests that fail in nix build environment
+  disabledTests = [
+    "test_get_timezone_windows"
+    "test_successful_main_execution"
+  ];
+
+  pythonImportsCheck = [ "claude_monitor" ];
+
+  meta = {
+    description = "Real-time terminal monitoring tool for Claude AI token usage";
+    longDescription = ''
+      A beautiful real-time terminal monitoring tool for Claude AI token usage with advanced analytics,
+      machine learning-based predictions, and Rich UI. Track your token consumption, burn rate, cost
+      analysis, and get intelligent predictions about session limits.
+    '';
+    mainProgram = "claude-monitor";
+    homepage = "https://github.com/Maciek-roboblog/Claude-Code-Usage-Monitor";
+    changelog = "https://github.com/Maciek-roboblog/Claude-Code-Usage-Monitor/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.gauthsvenkat ];
+  };
+}
