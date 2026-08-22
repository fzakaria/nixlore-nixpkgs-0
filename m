From: "Tyce Herrman" <Tyce.Herrman@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastmcp-remote: init at 3.4.7
Date: Sat, 22 Aug 2026 22:23:04 +0000
Message-ID: <555523.patch.435e5012e480@nixpkgs.nixlore.dev>
In-Reply-To: <555523@nixpkgs.nixlore.dev>
References: <555523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555523/commits/435e5012e480ddd87a1dc62c23fd22a73d2ff7aa
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 pkgs/by-name/fa/fastmcp-remote/package.nix | 65 ++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/fa/fastmcp-remote/package.nix

diff --git a/pkgs/by-name/fa/fastmcp-remote/package.nix b/pkgs/by-name/fa/fastmcp-remote/package.nix
new file mode 100644
index 000000000000..671b9d370079
--- /dev/null
+++ b/pkgs/by-name/fa/fastmcp-remote/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  python3Packages,
+  writableTmpDirAsHomeHook,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "fastmcp-remote";
+  inherit (python3Packages.fastmcp) version src;
+
+  sourceRoot = "${finalAttrs.src.name}/fastmcp_remote";
+  pyproject = true;
+
+  __structuredAttrs = true;
+  __darwinAllowLocalNetworking = true;
+
+  build-system = with python3Packages; [
+    hatchling
+    uv-dynamic-versioning
+  ];
+
+  dependencies = lib.flatten (
+    with python3Packages;
+    [
+      fastmcp-slim
+      fastmcp-slim.optional-dependencies.client
+      fastmcp-slim.optional-dependencies.server
+    ]
+  );
+
+  nativeCheckInputs = with python3Packages; [
+    inline-snapshot
+    opentelemetry-sdk
+    pytest-asyncio
+    pytest-env
+    pytestCheckHook
+    pytest-timeout
+    writableTmpDirAsHomeHook
+  ];
+
+  pytestFlags = [
+    "-pno:cacheprovider"
+    "../tests/cli/test_fastmcp_remote.py"
+  ];
+
+  preCheck = ''
+    export FASTMCP_REMOTE_CONFIG_DIR="$TMPDIR/fastmcp-remote-config"
+    mkdir -p "$FASTMCP_REMOTE_CONFIG_DIR"
+  '';
+
+  pythonImportsCheck = [ "fastmcp_remote" ];
+
+  postInstallCheck = ''
+    $out/bin/fastmcp-remote --help >/dev/null
+  '';
+
+  meta = {
+    description = "Python stdio bridge for remote MCP servers, powered by FastMCP";
+    homepage = "https://gofastmcp.com";
+    changelog = "https://github.com/PrefectHQ/fastmcp/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.tyceherrman ];
+    mainProgram = "fastmcp-remote";
+  };
+})
