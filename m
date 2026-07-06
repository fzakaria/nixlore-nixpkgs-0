From: "Diogo Correia" <dv_correia@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab-mcp: init at 2.3.3
Date: Mon, 06 Jul 2026 12:26:02 +0000
Message-ID: <538954.patch.9d24ee987e95@nixpkgs.nixlore.dev>
In-Reply-To: <538954@nixpkgs.nixlore.dev>
References: <538954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538954/commits/9d24ee987e95f449491f3bb6fb0246d100a6bb42
X-GitHub-Login: dvcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Diogo Correia <diogo.correia@siemens.com>
---
 pkgs/by-name/gi/gitlab-mcp/package.nix | 33 ++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/gi/gitlab-mcp/package.nix

diff --git a/pkgs/by-name/gi/gitlab-mcp/package.nix b/pkgs/by-name/gi/gitlab-mcp/package.nix
new file mode 100644
index 000000000000..34bdde26bd88
--- /dev/null
+++ b/pkgs/by-name/gi/gitlab-mcp/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "gitlab-mcp";
+  version = "2.3.3";
+
+  src = fetchFromGitHub {
+    owner = "zereight";
+    repo = "gitlab-mcp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zS3Y5Icm0Hd2ntCgRHwp19XrF8m/hrz9/PtSIviYElk=";
+  };
+
+  npmDepsHash = "sha256-M0AOUINuMsUel+WMGBsJJ26cavzM8+rRF05yTqPgVmk=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/zereight/gitlab-mcp/blob/v${finalAttrs.version}/CHANGELOG.md";
+    description = "A comprehensive GitLab MCP server for AI clients";
+    homepage = "https://github.com/zereight/gitlab-mcp";
+    license = lib.licenses.mit;
+    mainProgram = "mcp-gitlab";
+    maintainers = with lib.maintainers; [ dvcorreia ];
+  };
+})
