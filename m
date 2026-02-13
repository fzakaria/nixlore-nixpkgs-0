From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ha-mcp: init at 6.6.1
Date: Fri, 13 Feb 2026 17:14:06 +0000
Message-ID: <490166.patch.ced3089c8478@nixpkgs.nixlore.dev>
In-Reply-To: <490166@nixpkgs.nixlore.dev>
References: <490166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490166/commits/ced3089c8478d14e337fc076d91fd1e529bc617a
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/ha-mcp/package.nix | 50 ++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/ha/ha-mcp/package.nix

diff --git a/pkgs/by-name/ha/ha-mcp/package.nix b/pkgs/by-name/ha/ha-mcp/package.nix
new file mode 100644
index 000000000000..c7a62aee4860
--- /dev/null
+++ b/pkgs/by-name/ha/ha-mcp/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "ha-mcp";
+  version = "6.6.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "homeassistant-ai";
+    repo = "ha-mcp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-yAJbvfIH5ewRTip8whbOKxE479qAihESaiLFTnhpRkY=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies =
+    with python3Packages;
+    [
+      cryptography
+      fastmcp
+      httpx
+      jq
+      pydantic
+      python-dotenv
+      truststore
+      websockets
+    ]
+    ++ httpx.optional-dependencies.socks;
+
+  # Tests require a running Home Assistant instance
+  doCheck = false;
+
+  pythonImportsCheck = [ "ha_mcp" ];
+
+  meta = {
+    description = "MCP server for controlling Home Assistant via natural language";
+    homepage = "https://github.com/homeassistant-ai/ha-mcp";
+    changelog = "https://github.com/homeassistant-ai/ha-mcp/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+    mainProgram = "ha-mcp";
+  };
+})
