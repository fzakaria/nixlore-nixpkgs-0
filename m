From: "Gautier DI FOLCO" <foss@difolco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] md2conf: init at 0.6.1
Date: Wed, 22 Jul 2026 16:29:38 +0000
Message-ID: <544603.patch.bbfd5feb79e2@nixpkgs.nixlore.dev>
In-Reply-To: <544603@nixpkgs.nixlore.dev>
References: <544603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544603/commits/bbfd5feb79e2b101f8b091a403379d1f4a8ec34b
X-GitHub-Login: blackheaven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

md2conf converts Markdown files to Confluence Storage Format (XHTML) and publishes them to Confluence via the REST API. It supports sections, links, code blocks, images, tables, draw.io/Mermaid/PlantUML diagrams, LaTeX formulas and Confluence labels. Homepage: https://github.com/hunyadi/md2conf

Assisted-by: Z.Ai/GLM
---
 pkgs/by-name/md/md2conf/package.nix | 72 +++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/md/md2conf/package.nix

diff --git a/pkgs/by-name/md/md2conf/package.nix b/pkgs/by-name/md/md2conf/package.nix
new file mode 100644
index 000000000000..38b224ef032b
--- /dev/null
+++ b/pkgs/by-name/md/md2conf/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  versionCheckHook,
+  nix-update-script,
+  runCommand,
+  testers,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "md2conf";
+  version = "0.6.1";
+  __structuredAttrs = true;
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "hunyadi";
+    repo = "md2conf";
+    tag = finalAttrs.version;
+    hash = "sha256-DFGFDJYpadcRZ6gJ4yjYHS7d+oJtu4L/fwKIyJDNneA=";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
+    cattrs
+    lxml
+    markdown
+    orjson
+    pymdown-extensions
+    pyyaml
+    requests
+    truststore
+    # "formulas" optional extra (matplotlib): available but omitted, to keep the closure lean
+    # typing-extensions is conditional on Python < 3.11; default interpreter is 3.12
+  ];
+
+  # The "dev" extra (mypy, ruff, types-*) is omitted: development tooling, not runtime.
+
+  pythonImportsCheck = [ "md2conf" ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      version = testers.testVersion {
+        package = finalAttrs.finalPackage;
+      };
+      help =
+        runCommand "md2conf-help-test"
+          {
+            nativeBuildInputs = [ finalAttrs.finalPackage ];
+          }
+          ''
+            md2conf --help > /dev/null
+            touch $out
+          '';
+    };
+  };
+
+  meta = {
+    description = "Publish Markdown files to Confluence wiki";
+    homepage = "https://github.com/hunyadi/md2conf";
+    changelog = "https://github.com/hunyadi/md2conf/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.gdifolco ];
+    mainProgram = "md2conf";
+  };
+})
