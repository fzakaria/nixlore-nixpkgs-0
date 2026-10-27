From: "kushvinth" <kushvinth.m@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] crowbar-cli: init at 0.1.5
Date: Tue, 27 Oct 2026 16:25:44 +0000
Message-ID: <579696.patch.6c684b98b5df@nixpkgs.nixlore.dev>
In-Reply-To: <579696@nixpkgs.nixlore.dev>
References: <579696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579696/commits/6c684b98b5dfe62943cc3dc00b30c5bd2db56abf
X-GitHub-Login: kushvinth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/cr/crowbar-cli/package.nix | 37 +++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/cr/crowbar-cli/package.nix

diff --git a/pkgs/by-name/cr/crowbar-cli/package.nix b/pkgs/by-name/cr/crowbar-cli/package.nix
new file mode 100644
index 000000000000..2b16df7518a4
--- /dev/null
+++ b/pkgs/by-name/cr/crowbar-cli/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "crowbar-cli";
+  version = "0.1.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "kushvinth";
+    repo = "crowbar";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hvHo/2SB5W+z9hUHrGWsEXn/+o98kzKIsN6ShYJtpd8=";
+  };
+
+  build-system = [ python3Packages.hatchling ];
+
+  nativeCheckInputs = [
+    python3Packages.unittestCheckHook
+    versionCheckHook
+  ];
+
+  pythonImportsCheck = [ "crowbar" ];
+
+  meta = {
+    description = "Offline vulnerability intelligence index (NVD, KEV, EPSS, Exploit-DB, OSV) with a CLI and MCP server";
+    homepage = "https://github.com/kushvinth/crowbar";
+    changelog = "https://github.com/kushvinth/crowbar/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kushvinth ];
+    mainProgram = "crowbar";
+  };
+})
