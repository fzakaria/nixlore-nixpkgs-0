From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] mcp-server-sequential-thinking: init at 2026.1.26
Date: Thu, 02 Apr 2026 19:35:24 +0000
Message-ID: <506102.patch.d6fa308ff096@nixpkgs.nixlore.dev>
In-Reply-To: <506102@nixpkgs.nixlore.dev>
References: <506102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506102/commits/d6fa308ff0961afe9ed5220f11f01f8a15a79ea6
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 45 +++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/mc/mcp-server-sequential-thinking/package.nix

diff --git a/pkgs/by-name/mc/mcp-server-sequential-thinking/package.nix b/pkgs/by-name/mc/mcp-server-sequential-thinking/package.nix
new file mode 100644
index 000000000000..3fd8b4ba0ec5
--- /dev/null
+++ b/pkgs/by-name/mc/mcp-server-sequential-thinking/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildNpmPackage,
+  typescript,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "mcp-server-sequential-thinking";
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
+  npmWorkspace = "src/sequentialthinking";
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
+    description = "MCP server for sequential thinking and problem solving";
+    homepage = "https://github.com/modelcontextprotocol/servers";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "mcp-server-memory";
+    platforms = lib.platforms.all;
+  };
+})
