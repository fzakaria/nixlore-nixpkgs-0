From: "loganphinney" <logan.phinney10@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mcp-proxy-for-aws: init at v1.8.0
Date: Thu, 16 Jul 2026 01:33:20 +0000
Message-ID: <542430.patch.7a909f0d41f3@nixpkgs.nixlore.dev>
In-Reply-To: <542430@nixpkgs.nixlore.dev>
References: <542430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542430/commits/7a909f0d41f3f81a38b65e5165accf369300de9c
X-GitHub-Login: loganphinney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding [mcp-proxy-for-aws](https://github.com/aws/mcp-proxy-for-aws)
python package
---
 pkgs/by-name/mc/mcp-proxy-for-aws/package.nix | 63 +++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/mc/mcp-proxy-for-aws/package.nix

diff --git a/pkgs/by-name/mc/mcp-proxy-for-aws/package.nix b/pkgs/by-name/mc/mcp-proxy-for-aws/package.nix
new file mode 100644
index 000000000000..b982294b9714
--- /dev/null
+++ b/pkgs/by-name/mc/mcp-proxy-for-aws/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+let
+  pythonPackages = python3Packages.overrideScope (final: prev: { mcp = final.mcp_1; });
+in
+
+pythonPackages.buildPythonApplication (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "mcp-proxy-for-aws";
+  version = "1.8.0";
+
+  src = fetchFromGitHub {
+    owner = "aws";
+    repo = "mcp-proxy-for-aws";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-kB13sqkZQ7m5jZvkozABSXqXkDbChOT/MJc3UOHy9fk=";
+  };
+
+  pyproject = true;
+  disabled = pythonPackages.pythonOlder "3.11" || pythonPackages.pythonAtLeast "3.15";
+  build-system = [ pythonPackages.hatchling ];
+
+  dependencies =
+    with pythonPackages;
+    [
+      boto3
+      botocore
+      fastmcp
+      httpx
+    ]
+    ++ botocore.optional-dependencies.crt;
+
+  pythonImportsCheck = [ "mcp_proxy_for_aws" ];
+
+  preBuild = ''
+    export UV_CACHE_DIR="$TMPDIR/uv-cache"
+  '';
+
+  nativeCheckInputs = with pythonPackages; [
+    pytest-asyncio
+    pytestCheckHook
+    uv
+  ];
+
+  disabledTestPaths = [
+    "tests/integ"
+    "packages/proxy/tests/test_packaging.py"
+  ];
+
+  meta = {
+    description = "MCP Proxy for AWS";
+    homepage = "https://github.com/aws/mcp-proxy-for-aws";
+    changelog = "https://github.com/aws/mcp-proxy-for-aws/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    mainProgram = "mcp-proxy-for-aws";
+    maintainers = with lib.maintainers; [ loganphinney ];
+  };
+})
