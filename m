From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcp-searxng: init at 2.1.0
Date: Sat, 29 Aug 2026 15:22:32 +0000
Message-ID: <557725.patch.ed685bc8e2e1@nixpkgs.nixlore.dev>
In-Reply-To: <557725@nixpkgs.nixlore.dev>
References: <557725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557725/commits/ed685bc8e2e18f912cc63361bd93df0c7f29973c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-searxng/package.nix | 31 +++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/mc/mcp-searxng/package.nix

diff --git a/pkgs/by-name/mc/mcp-searxng/package.nix b/pkgs/by-name/mc/mcp-searxng/package.nix
new file mode 100644
index 000000000000..25622992ef84
--- /dev/null
+++ b/pkgs/by-name/mc/mcp-searxng/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "mcp-searxng";
+  version = "2.1.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "ihor-sokoliuk";
+    repo = "mcp-searxng";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Zq6oKXxmo+jaiSCGOsEB76y4xTEqU+WC1eQVFzsazXQ=";
+  };
+
+  npmDepsHash = "sha256-YIH/5RIdF/iSnUT+rWFUCKiwn3oPr1GJsgYvriJt0co=";
+
+  meta = {
+    description = "Private web search for AI assistants via SearXNG — supports Claude, Cursor, and any MCP client";
+    homepage = "https://github.com/ihor-sokoliuk/mcp-searxng";
+    changelog = "https://github.com/ihor-sokoliuk/mcp-searxng/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+    mainProgram = "mcp-searxng";
+  };
+})
