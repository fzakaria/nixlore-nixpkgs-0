From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildstream-sbom: init at 1.2
Date: Thu, 24 Sep 2026 20:33:57 +0000
Message-ID: <566633.patch.c7d7d019372e@nixpkgs.nixlore.dev>
In-Reply-To: <566633@nixpkgs.nixlore.dev>
References: <566633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566633/commits/c7d7d019372ee3bf4f59a6491a8894466504f9f3
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Sonnet 5) <noreply@anthropic.com>
---
 pkgs/by-name/bu/buildstream-sbom/package.nix | 44 ++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/bu/buildstream-sbom/package.nix

diff --git a/pkgs/by-name/bu/buildstream-sbom/package.nix b/pkgs/by-name/bu/buildstream-sbom/package.nix
new file mode 100644
index 000000000000..327862fe41ad
--- /dev/null
+++ b/pkgs/by-name/bu/buildstream-sbom/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitLab,
+  buildstream,
+}:
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "buildstream-sbom";
+  version = "1.2";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitLab {
+    owner = "buildstream";
+    repo = "buildstream-sbom";
+    tag = finalAttrs.version;
+    hash = "sha256-Eo9aoJFdYFQWE6K/C44Q45XUDH0R8I+Hxqu0EHkbIbk=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    buildstream
+  ];
+
+  propagatedBuildInputs = [
+    python3Packages.pyyaml
+  ];
+
+  meta = {
+    changelog = "https://gitlab.com/buildstream/buildstream-sbom/-/blob/${finalAttrs.src.tag}/CHANGES.rst";
+    description = "Tool to generate a SPDX 2.3 SBoM of a BuildStream element and its dependencies.";
+    homepage = "https://gitlab.com/BuildStream/buildstream-sbom";
+    license = lib.licenses.asl20;
+    longDescription = "This tool can be used to produce an SBoM (Software Bill of Materials) describing a BuildStream element and its dependencies.";
+    mainProgram = "buildstream-sbom";
+    maintainers = with lib.maintainers; [ shymega ];
+    platforms = lib.platforms.linux;
+  };
+})
