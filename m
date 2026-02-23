From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shortcut-mcp-server: init at 0.22.0
Date: Mon, 23 Feb 2026 07:11:46 +0000
Message-ID: <493230.patch.afb0861ec3ca@nixpkgs.nixlore.dev>
In-Reply-To: <493230@nixpkgs.nixlore.dev>
References: <493230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493230/commits/afb0861ec3ca64621b5c14f471729ab14791c0bd
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sh/shortcut-mcp-server/package.nix        | 31 +++++++++++++++++++
 .../shortcut-mcp-server/remove-bun-dep.patch  | 15 +++++++++
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/sh/shortcut-mcp-server/package.nix
 create mode 100644 pkgs/by-name/sh/shortcut-mcp-server/remove-bun-dep.patch

diff --git a/pkgs/by-name/sh/shortcut-mcp-server/package.nix b/pkgs/by-name/sh/shortcut-mcp-server/package.nix
new file mode 100644
index 000000000000..2e9e08eb9bc7
--- /dev/null
+++ b/pkgs/by-name/sh/shortcut-mcp-server/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "shortcut-mcp-server";
+  version = "0.22.0";
+
+  src = fetchFromGitHub {
+    owner = "useshortcut";
+    repo = "mcp-server-shortcut";
+    tag = "v0.22.0";
+    hash = "sha256-ixIll7lYJcYVRSUhoil+Qx7yULxBaNzhDI71afuF/bs=";
+  };
+
+  npmDepsHash = "sha256-xhfbx9hWv5UKzUryJG0g7m3tpOSW4wxX4uNoiC23EhQ=";
+
+  # Dependency resolution issue occur during install phase using bun as a dev Dependency
+  patches = [ ./remove-bun-dep.patch ];
+
+  meta = {
+    description = "MCP server for Shortcut";
+    homepage = "https://github.com/useshortcut/mcp-server-shortcut";
+    changelog = "https://github.com/useshortcut/mcp-server-shortcut/releases/tag/v${finalAttrs.version}";
+    license = [ lib.licenses.mit ];
+    maintainers = [ lib.maintainers.kashw2 ];
+    mainProgram = "mcp-server-shortcut";
+  };
+})
diff --git a/pkgs/by-name/sh/shortcut-mcp-server/remove-bun-dep.patch b/pkgs/by-name/sh/shortcut-mcp-server/remove-bun-dep.patch
new file mode 100644
index 000000000000..60807a651424
--- /dev/null
+++ b/pkgs/by-name/sh/shortcut-mcp-server/remove-bun-dep.patch
@@ -0,0 +1,15 @@
+diff --git a/package.json b/package.json
+index 44d3f1f..b1a72a2 100644
+--- a/package.json
++++ b/package.json
+@@ -42,9 +42,7 @@
+ 	},
+ 	"devDependencies": {
+ 		"@biomejs/biome": "2.3.14",
+-		"@types/bun": "latest",
+ 		"@types/express": "^4.17.21",
+-		"bun": "1.3.9",
+ 		"husky": "9.1.7",
+ 		"pino-pretty": "^13.0.0",
+ 		"tsdown": "0.20.3"
+
