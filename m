From: "James Brink" <brink.james@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mcp-deadmansnitch: init at 1.0.1
Date: Fri, 16 Jan 2026 16:38:54 +0000
Message-ID: <480749.patch.3df153e900eb@nixpkgs.nixlore.dev>
In-Reply-To: <480749@nixpkgs.nixlore.dev>
References: <480749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480749/commits/3df153e900eb9f212419dc297409b12aef1ed5b2
X-GitHub-Login: jamesbrink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-deadmansnitch/package.nix | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/mc/mcp-deadmansnitch/package.nix

diff --git a/pkgs/by-name/mc/mcp-deadmansnitch/package.nix b/pkgs/by-name/mc/mcp-deadmansnitch/package.nix
new file mode 100644
index 000000000000..ca670e7d6169
--- /dev/null
+++ b/pkgs/by-name/mc/mcp-deadmansnitch/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "mcp-deadmansnitch";
+  version = "1.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jamesbrink";
+    repo = "mcp-deadmansnitch";
+    tag = "v${version}";
+    hash = "sha256-BWJ7N63uIZ72/ZGHscz8AuTHPrc5RBKuAIjWmbRvQLQ=";
+  };
+
+  build-system = [ python3Packages.hatchling ];
+
+  dependencies = with python3Packages; [
+    fastmcp
+    httpx
+    python-dotenv
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+    pytest-asyncio
+    pytest-cov
+  ];
+
+  disabledTestPaths = [
+    # Requires DEADMANSNITCH_API_KEY
+    "tests/test_integration.py"
+  ];
+
+  pythonImportsCheck = [ "mcp_deadmansnitch" ];
+
+  meta = {
+    description = "MCP server for Dead Man's Snitch cron job monitoring";
+    homepage = "https://github.com/jamesbrink/mcp-deadmansnitch";
+    changelog = "https://github.com/jamesbrink/mcp-deadmansnitch/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jamesbrink ];
+    mainProgram = "mcp-deadmansnitch";
+  };
+}
