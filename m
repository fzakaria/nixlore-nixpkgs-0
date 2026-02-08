From: "Malik" <abdelmalik.najhi@stud.hs-kempten.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] markitdown-mcp: init at 0.1.5b1
Date: Sun, 08 Feb 2026 13:29:34 +0000
Message-ID: <488333.patch.227ecff0a91a@nixpkgs.nixlore.dev>
In-Reply-To: <488333@nixpkgs.nixlore.dev>
References: <488333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488333/commits/227ecff0a91abbdee2c200d427a74bec7c499718
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/markitdown-mcp/package.nix | 50 ++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/ma/markitdown-mcp/package.nix

diff --git a/pkgs/by-name/ma/markitdown-mcp/package.nix b/pkgs/by-name/ma/markitdown-mcp/package.nix
new file mode 100644
index 000000000000..dfa3c3f5d1a3
--- /dev/null
+++ b/pkgs/by-name/ma/markitdown-mcp/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  fetchFromGitHub,
+  gitUpdater,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "markitdown-mcp";
+  version = "0.1.5b1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "markitdown";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-twZEkUih76QEl2dkh81eCBnfX/+tKAHI9wDyCkjfOsQ=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/packages/markitdown-mcp";
+
+  build-system = [
+    python3Packages.hatchling
+  ];
+
+  pythonRelaxDeps = [
+    "mcp"
+  ];
+
+  dependencies = with python3Packages; [
+    markitdown
+    mcp
+  ];
+
+  pythonImportsCheck = [
+    "markitdown_mcp"
+  ];
+
+  passthru.updateScripts = gitUpdater { };
+
+  meta = {
+    description = "An MCP server for the \"markitdown\" library";
+    homepage = "https://github.com/microsoft/markitdown/tree/main/packages/markitdown-mcp";
+    changelog = "https://github.com/microsoft/markitdown/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ malik ];
+    mainProgram = "markitdown-mcp";
+    platforms = lib.platforms.all;
+  };
+})
