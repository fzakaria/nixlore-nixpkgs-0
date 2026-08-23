From: "Brian McGillion" <bmg.avoin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mcp-reva: init at 7.3.0
Date: Sun, 23 Aug 2026 13:07:04 +0000
Message-ID: <555735.patch.8025ae00958c@nixpkgs.nixlore.dev>
In-Reply-To: <555735@nixpkgs.nixlore.dev>
References: <555735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555735/commits/8025ae00958cc90756827eabac69b4956cccedda
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ReVa's headless command-line interface. It starts and manages Ghidra
through PyGhidra and bridges it to an MCP client over stdio, so MCP
clients can drive Ghidra's decompiler and analysis APIs.

Signed-off-by: Brian McGillion <bmg.avoin@gmail.com>
---
 pkgs/by-name/mc/mcp-reva/package.nix | 55 ++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/mc/mcp-reva/package.nix

diff --git a/pkgs/by-name/mc/mcp-reva/package.nix b/pkgs/by-name/mc/mcp-reva/package.nix
new file mode 100644
index 000000000000..4ea64db5a8b7
--- /dev/null
+++ b/pkgs/by-name/mc/mcp-reva/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "mcp-reva";
+  version = "7.3.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "cyberkaida";
+    repo = "reverse-engineering-assistant";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-5DVHEcZHq7Thi4L1OJuaOwK/nAqntolYCBEE2acHNHw=";
+  };
+
+  # setuptools_scm derives the version from git tags, which the tarball lacks.
+  env.SETUPTOOLS_SCM_PRETEND_VERSION = finalAttrs.version;
+
+  build-system = with python3Packages; [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = with python3Packages; [
+    pyghidra
+    mcp
+    httpx
+    httpx-sse
+  ];
+
+  # The test suite drives a real Ghidra installation through PyGhidra.
+  doCheck = false;
+
+  pythonImportsCheck = [ "reva_cli" ];
+
+  meta = {
+    description = "Headless MCP server exposing Ghidra to AI agents";
+    longDescription = ''
+      ReVa's headless command-line interface. It starts and manages Ghidra
+      through PyGhidra and bridges it to an MCP client over stdio, so MCP
+      clients can drive Ghidra's decompiler and analysis APIs. Point
+      GHIDRA_INSTALL_DIR at the Ghidra installation to use.
+    '';
+    homepage = "https://github.com/cyberkaida/reverse-engineering-assistant";
+    changelog = "https://github.com/cyberkaida/reverse-engineering-assistant/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.brianmcgillion ];
+    mainProgram = "mcp-reva";
+  };
+})
