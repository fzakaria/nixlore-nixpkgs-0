From: "Ladas552" <me@ladas552.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] norgolith-mcp: init at 1.1.0
Date: Fri, 17 Jul 2026 20:28:08 +0000
Message-ID: <543045.patch.37f92859511f@nixpkgs.nixlore.dev>
In-Reply-To: <543045@nixpkgs.nixlore.dev>
References: <543045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543045/commits/37f92859511fb83b619e0a3d50f67261a10dbdcd
X-GitHub-Login: Ladas552
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/norgolith-mcp/package.nix | 32 +++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/no/norgolith-mcp/package.nix

diff --git a/pkgs/by-name/no/norgolith-mcp/package.nix b/pkgs/by-name/no/norgolith-mcp/package.nix
new file mode 100644
index 000000000000..10e25df41328
--- /dev/null
+++ b/pkgs/by-name/no/norgolith-mcp/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "norgolith-mcp";
+  version = "1.1.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "norgolith";
+    repo = "core";
+    tag = "norgolith-mcp-v${finalAttrs.version}";
+    hash = "sha256-YaJ+VMtEZksiGvEaDUVrvOxtV/qxTUSQGDLiEBQ8OP8=";
+  };
+
+  cargoHash = "sha256-dxWsMsOmTS5g8pKLw6Vtv5NyJtrRzkiPlBCq2WPRw/M=";
+
+  cargoRoot = "norgolith-mcp";
+  buildAndTestSubdir = "norgolith-mcp";
+
+  meta = {
+    description = "MCP (Model Context Protocol) server for Norgolith documentation";
+    homepage = "https://norgolith.dev";
+    changelog = "https://github.com/norgolith/core/releases/tag/norgolith-mcp-v${finalAttrs.version}";
+    license = lib.licenses.gpl2Only;
+    maintainers = [ lib.maintainers.Ladas552 ];
+    mainProgram = "norgolith-mcp";
+  };
+})
