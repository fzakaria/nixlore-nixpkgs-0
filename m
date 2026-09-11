From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mcp-clickhouse: init at 0.6.0
Date: Fri, 11 Sep 2026 14:37:31 +0000
Message-ID: <562313.patch.977112aba8b8@nixpkgs.nixlore.dev>
In-Reply-To: <562313@nixpkgs.nixlore.dev>
References: <562313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562313/commits/977112aba8b896e4dfd7f006d4e86284728d541a
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-clickhouse/package.nix | 62 ++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/mc/mcp-clickhouse/package.nix

diff --git a/pkgs/by-name/mc/mcp-clickhouse/package.nix b/pkgs/by-name/mc/mcp-clickhouse/package.nix
new file mode 100644
index 000000000000..60a3e96fdb53
--- /dev/null
+++ b/pkgs/by-name/mc/mcp-clickhouse/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  nix-update-script,
+  nixosTests,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "mcp-clickhouse";
+  version = "0.6.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ClickHouse";
+    repo = "mcp-clickhouse";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-IwtH6YWzMpLVKUt+62nwvOt91OklGlmi08VFIgi03X0=";
+  };
+
+  build-system = with python3Packages; [
+    hatchling
+  ];
+
+  dependencies = with python3Packages; [
+    cachetools
+    clickhouse-connect
+    fastmcp
+    pydantic
+    python-dotenv
+    simplejson
+    starlette
+    truststore
+    uvicorn
+  ];
+
+  pythonRelaxDeps = [ "fastmcp" ];
+
+  pythonImportsCheck = [ "mcp_clickhouse" ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      inherit (nixosTests.clickhouse) mcp;
+    };
+  };
+
+  meta = {
+    description = "MCP server for ClickHouse";
+    homepage = "https://github.com/ClickHouse/mcp-clickhouse";
+    changelog = "https://github.com/ClickHouse/mcp-clickhouse/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      jpds
+      thevar1able
+    ];
+    mainProgram = "mcp-clickhouse";
+    platforms = lib.platforms.all;
+  };
+})
