From: "Jozef833" <172046463+Jozef833@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] azure-devops-mcp: init at 2.5.0
Date: Fri, 20 Mar 2026 15:34:07 +0000
Message-ID: <501658.patch.f3dbb9a96d4c@nixpkgs.nixlore.dev>
In-Reply-To: <501658@nixpkgs.nixlore.dev>
References: <501658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501658/commits/f3dbb9a96d4c86db8aa65e4772e9bf26749e8ebd
X-GitHub-Login: Jozef833
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azure-devops-mcp/package.nix | 28 ++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/az/azure-devops-mcp/package.nix

diff --git a/pkgs/by-name/az/azure-devops-mcp/package.nix b/pkgs/by-name/az/azure-devops-mcp/package.nix
new file mode 100644
index 000000000000..c64937efc216
--- /dev/null
+++ b/pkgs/by-name/az/azure-devops-mcp/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+buildNpmPackage rec {
+  pname = "azure-devops-mcp";
+  version = "2.5.0";
+
+  src = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "azure-devops-mcp";
+    tag = "v${version}";
+    hash = "sha256-tIIPKjxAp5+rnl+WCfGaSlMt71A+v2Saq/E+pinBJqU=";
+  };
+
+  npmDepsHash = "sha256-I8eCzTXjOw+91aOTcO5L5Ha4s59E2oJ69jpl+8aZij8=";
+
+  npmBuildScript = "build";
+
+  meta = {
+    description = "MCP server for Azure DevOps";
+    homepage = "https://github.com/microsoft/azure-devops-mcp";
+    license = lib.licenses.mit;
+    mainProgram = "mcp-server-azuredevops";
+    maintainers = with lib.maintainers; [ Jozef833 ];
+  };
+}
