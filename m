From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] mcp-server-time: init at 2026.1.26
Date: Thu, 02 Apr 2026 19:35:26 +0000
Message-ID: <506102.patch.14a7c47d41aa@nixpkgs.nixlore.dev>
In-Reply-To: <506102@nixpkgs.nixlore.dev>
References: <506102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506102/commits/14a7c47d41aa628b42366af9eefe18274f37b71c
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-server-time/package.nix | 48 +++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/mc/mcp-server-time/package.nix

diff --git a/pkgs/by-name/mc/mcp-server-time/package.nix b/pkgs/by-name/mc/mcp-server-time/package.nix
new file mode 100644
index 000000000000..0739e45953e3
--- /dev/null
+++ b/pkgs/by-name/mc/mcp-server-time/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "mcp-server-time";
+  version = "2026.1.26";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "modelcontextprotocol";
+    repo = "servers";
+    tag = finalAttrs.version;
+    hash = "sha256-uULXUEHFZpYm/fmF6PkOFCxS+B+0q3dMveLG+3JHrhk=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/src/time/";
+
+  build-system = with python3Packages; [
+    hatchling
+  ];
+
+  dependencies = with python3Packages; [
+    mcp
+    pydantic
+    tzdata
+    tzlocal
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    freezegun
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "mcp_server_time" ];
+
+  meta = {
+    changelog = "https://github.com/modelcontextprotocol/servers/releases/tag/${finalAttrs.version}";
+    description = "Model Context Protocol server providing tools for time queries and timezone conversions for LLMs";
+    homepage = "https://github.com/modelcontextprotocol/servers";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "mcp-server-git";
+    platforms = lib.platforms.all;
+  };
+})
