From: "abl030" <abl030@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pfsense-mcp: init at 1.0.0
Date: Mon, 09 Feb 2026 12:42:52 +0000
Message-ID: <488718.patch.670f12ccc1b8@nixpkgs.nixlore.dev>
In-Reply-To: <488718@nixpkgs.nixlore.dev>
References: <488718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488718/commits/670f12ccc1b8a1b20fce9a12b5b56988ee0a68c4
X-GitHub-Login: abl030
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pf/pfsense-mcp/package.nix | 39 +++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/pf/pfsense-mcp/package.nix

diff --git a/pkgs/by-name/pf/pfsense-mcp/package.nix b/pkgs/by-name/pf/pfsense-mcp/package.nix
new file mode 100644
index 000000000000..534622226ed0
--- /dev/null
+++ b/pkgs/by-name/pf/pfsense-mcp/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  writeShellApplication,
+}:
+
+let
+  pythonEnv = python3.withPackages (
+    ps: with ps; [
+      fastmcp
+      httpx
+    ]
+  );
+
+  src = fetchFromGitHub {
+    owner = "abl030";
+    repo = "pfsense-mcp";
+    tag = "v1.0.0";
+    hash = "sha256-5lnfiRUe8/3Xdfd4uz1p2jcOv2RS0zxAEtjg6u+PThA=";
+  };
+in
+writeShellApplication {
+  name = "pfsense-mcp";
+
+  runtimeInputs = [ pythonEnv ];
+
+  text = ''
+    exec fastmcp run ${src}/generated/server.py
+  '';
+
+  meta = {
+    description = "MCP server for the pfSense REST API v2 — 677 tools for AI-driven firewall management";
+    homepage = "https://github.com/abl030/pfsense-mcp";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ abl030 ];
+    mainProgram = "pfsense-mcp";
+  };
+}
