From: "superherointj" <sergiomarcelo@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] minimax-mcp: init at 0-unstable-2026-03-19
Date: Thu, 19 Mar 2026 23:43:55 +0000
Message-ID: <501460.patch.5293e36bdd81@nixpkgs.nixlore.dev>
In-Reply-To: <501460@nixpkgs.nixlore.dev>
References: <501460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501460/commits/5293e36bdd81c8bd7334d07726d0c47cadea86d9
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minimax-mcp/package.nix | 51 +++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/mi/minimax-mcp/package.nix

diff --git a/pkgs/by-name/mi/minimax-mcp/package.nix b/pkgs/by-name/mi/minimax-mcp/package.nix
new file mode 100644
index 000000000000..082cb010077d
--- /dev/null
+++ b/pkgs/by-name/mi/minimax-mcp/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "minimax-mcp";
+  version = "0-unstable-2026-03-19";
+
+  src = fetchFromGitHub {
+    owner = "MiniMax-AI";
+    repo = "MiniMax-MCP";
+    rev = "1a53cf1";
+    hash = "sha256-pi9QMEdgJ5HYn7MNulsQ3kn93OtBGad8Ehojc8apAEs=";
+  };
+
+  pyproject = true;
+  build-system = [ python3Packages.setuptools ];
+
+  dependencies = with python3Packages; [
+    mcp
+    fastapi
+    uvicorn
+    python-dotenv
+    pydantic
+    httpx
+    fuzzywuzzy
+    levenshtein
+    sounddevice
+    soundfile
+    requests
+  ];
+
+  pythonImportsCheck = [ "minimax_mcp" ];
+
+  dontCheckRuntimeDeps = true;
+
+  meta = {
+    description = "MiniMax MCP Server for text-to-speech, voice cloning, image and video generation";
+    longDescription = ''
+      A Model Context Protocol (MCP) server for MiniMax that enables
+      text-to-speech, voice cloning, image generation, and video generation
+      capabilities. Works with MCP clients like Claude Desktop, Cursor, and OpenCode.
+    '';
+    homepage = "https://github.com/MiniMax-AI/MiniMax-MCP";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+    mainProgram = "minimax-mcp";
+  };
+})
