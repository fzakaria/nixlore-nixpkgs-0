From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] mcp-server-fetch: init at 2026.1.26
Date: Thu, 02 Apr 2026 19:35:21 +0000
Message-ID: <506102.patch.2d7a9fbcef47@nixpkgs.nixlore.dev>
In-Reply-To: <506102@nixpkgs.nixlore.dev>
References: <506102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506102/commits/2d7a9fbcef477052676909056547cc707a768763
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-server-fetch/package.nix | 49 ++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/mc/mcp-server-fetch/package.nix

diff --git a/pkgs/by-name/mc/mcp-server-fetch/package.nix b/pkgs/by-name/mc/mcp-server-fetch/package.nix
new file mode 100644
index 000000000000..4030c46e1118
--- /dev/null
+++ b/pkgs/by-name/mc/mcp-server-fetch/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "mcp-server-fetch";
+  version = "2026.1.26-unstable-2026-05-17";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "modelcontextprotocol";
+    repo = "servers";
+    rev = "f4244583a6af9425633e433a3eec000d23f4e011";
+    hash = "sha256-bHknioQu8i5RcFlBBdXUQjsV4WN1IScnwohGRxXgGDk=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/src/fetch/";
+
+  build-system = with python3Packages; [
+    hatchling
+  ];
+
+  dependencies = with python3Packages; [
+    httpx
+    markdownify
+    mcp
+    protego
+    pydantic
+    readabilipy
+    requests
+  ];
+
+  # Tests require network access
+  doCheck = false;
+
+  pythonImportsCheck = [ "mcp_server_fetch" ];
+
+  meta = {
+    changelog = "https://github.com/modelcontextprotocol/servers/releases/tag/${finalAttrs.version}";
+    description = "Model Context Protocol server providing tools to fetch and convert web content for usage by LLMs";
+    homepage = "https://github.com/modelcontextprotocol/servers";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "mcp-server-fetch";
+    platforms = lib.platforms.all;
+  };
+})
