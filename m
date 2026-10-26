From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] harbor-cad-mcp: init at 0.1.0
Date: Mon, 26 Oct 2026 15:40:18 +0000
Message-ID: <579281.patch.331467bd9cab@nixpkgs.nixlore.dev>
In-Reply-To: <579281@nixpkgs.nixlore.dev>
References: <579281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579281/commits/331467bd9cab6c5411b50ce2fcf404499909cbea
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ha/harbor-cad-mcp/package.nix | 42 ++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ha/harbor-cad-mcp/package.nix

diff --git a/pkgs/by-name/ha/harbor-cad-mcp/package.nix b/pkgs/by-name/ha/harbor-cad-mcp/package.nix
new file mode 100644
index 000000000000..872e532e77b5
--- /dev/null
+++ b/pkgs/by-name/ha/harbor-cad-mcp/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  python3Packages,
+  harbor-cad,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "harbor-cad-mcp";
+  inherit (harbor-cad) version src;
+  pyproject = true;
+
+  sourceRoot = "${finalAttrs.src.name}/python";
+
+  build-system = [ python3Packages.hatchling ];
+
+  dependencies = with python3Packages; [
+    jsonschema
+    mcp
+  ];
+
+  # The installed server runs under a real stdio MCP client against a foreground CI-profile worker.
+  nativeCheckInputs = [ python3Packages.pytestCheckHook ];
+
+  preCheck = ''
+    export HARBOR_CAD_TEST_BINARY=${lib.getExe harbor-cad}
+    export HARBOR_CAD_MCP_TEST_BINARY=$out/bin/harbor-cad-mcp
+  '';
+
+  enabledTestPaths = [ "tests/test_protocol.py" ];
+
+  pythonImportsCheck = [ "harbor_cad_mcp.server" ];
+
+  meta = {
+    description = "Narrow MCP profiles for the local harbor-cad Rust worker";
+    homepage = "https://github.com/caniko/harbor-cad";
+    changelog = "https://github.com/caniko/harbor-cad/blob/v${finalAttrs.version}/python/CHANGELOG.md";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ caniko ];
+    mainProgram = "harbor-cad-mcp";
+    platforms = lib.platforms.linux;
+  };
+})
