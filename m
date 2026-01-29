From: "Lampros Pitsillos" <hauahx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcp-hub: init at v4.2.1
Date: Thu, 29 Jan 2026 13:36:49 +0000
Message-ID: <485044.patch.638d9cb7d45b@nixpkgs.nixlore.dev>
In-Reply-To: <485044@nixpkgs.nixlore.dev>
References: <485044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485044/commits/638d9cb7d45ba487906e46a9957358a4f0b8161d
X-GitHub-Login: LamprosPitsillos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-hub/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/mc/mcp-hub/package.nix

diff --git a/pkgs/by-name/mc/mcp-hub/package.nix b/pkgs/by-name/mc/mcp-hub/package.nix
new file mode 100644
index 000000000000..f40fee8cc325
--- /dev/null
+++ b/pkgs/by-name/mc/mcp-hub/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+buildNpmPackage (finalAttrs: rec {
+  pname = "mcp-hub";
+  version = "4.2.1";
+
+  src = fetchFromGitHub {
+    owner = "ravitemer";
+    repo = "mcp-hub";
+    rev = "v${version}";
+    hash = "sha256-KakvXZf0vjdqzyT+LsAKHEr4GLICGXPmxl1hZ3tI7Yg=";
+  };
+
+  npmDepsHash = "sha256-nyenuxsKRAL0PU/UPSJsz8ftHIF+LBTGdygTqxti38g=";
+
+  meta = {
+    description = "A centralized manager for Model Context Protocol (MCP) servers with dynamic server management and monitoring";
+    homepage = "https://github.com/ravitemer/mcp-hub";
+    changelog = "https://github.com/ravitemer/mcp-hub/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ lampros ];
+    mainProgram = "mcp-hub";
+    platforms = lib.platforms.all;
+  };
+})
