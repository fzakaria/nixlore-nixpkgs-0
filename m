From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] mcp-server-memory: init at 2026.1.26
Date: Thu, 02 Apr 2026 19:35:23 +0000
Message-ID: <506102.patch.76a41c0584dd@nixpkgs.nixlore.dev>
In-Reply-To: <506102@nixpkgs.nixlore.dev>
References: <506102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506102/commits/76a41c0584ddc8b9bc409045cd90a7b909efbedb
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-server-memory/package.nix | 45 +++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/mc/mcp-server-memory/package.nix

diff --git a/pkgs/by-name/mc/mcp-server-memory/package.nix b/pkgs/by-name/mc/mcp-server-memory/package.nix
new file mode 100644
index 000000000000..8ce6a1dd34e9
--- /dev/null
+++ b/pkgs/by-name/mc/mcp-server-memory/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildNpmPackage,
+  typescript,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "mcp-server-memory";
+  version = "2026.1.26";
+
+  src = fetchFromGitHub {
+    owner = "modelcontextprotocol";
+    repo = "servers";
+    tag = finalAttrs.version;
+    hash = "sha256-uULXUEHFZpYm/fmF6PkOFCxS+B+0q3dMveLG+3JHrhk=";
+  };
+
+  nativeBuildInputs = [
+    typescript
+  ];
+
+  dontNpmPrune = true;
+  npmWorkspace = "src/memory";
+  npmDepsHash = "sha256-jmz4JdpeHH07vJQFntBwrENbJaIcOuZMb7+qf497VOE=";
+
+  # TODO: revisit this when https://github.com/NixOS/nixpkgs/pull/333759 has landed
+  postInstall = ''
+    rm -rf $out/lib/node_modules/@modelcontextprotocol/servers/node_modules/@modelcontextprotocol/server-filesystem
+    rm -rf $out/lib/node_modules/@modelcontextprotocol/servers/node_modules/@modelcontextprotocol/server-memory
+    rm -rf $out/lib/node_modules/@modelcontextprotocol/servers/node_modules/@modelcontextprotocol/server-everything
+    rm -rf $out/lib/node_modules/@modelcontextprotocol/servers/node_modules/@modelcontextprotocol/server-sequential-thinking
+    rm -rf $out/lib/node_modules/@modelcontextprotocol/servers/node_modules/.bin
+  '';
+
+  meta = {
+    changelog = "https://github.com/modelcontextprotocol/servers/releases/tag/${finalAttrs.version}";
+    description = "MCP server for enabling memory for Claude through a knowledge graph";
+    homepage = "https://github.com/modelcontextprotocol/servers";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "mcp-server-memory";
+    platforms = lib.platforms.all;
+  };
+})
