From: "Q00" <31264094+Q00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ouroboros-ai: init at 0.51.1
Date: Mon, 10 Aug 2026 15:09:29 +0000
Message-ID: <551171.patch.d487ed05f72c@nixpkgs.nixlore.dev>
In-Reply-To: <551171@nixpkgs.nixlore.dev>
References: <551171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551171/commits/d487ed05f72c7768525d86923485c27b425003a7
X-GitHub-Login: Q00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yiyu Zhou <yiyu@yiyuzhou.io>
---
 pkgs/by-name/ou/ouroboros-ai/package.nix | 66 ++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/ou/ouroboros-ai/package.nix

diff --git a/pkgs/by-name/ou/ouroboros-ai/package.nix b/pkgs/by-name/ou/ouroboros-ai/package.nix
new file mode 100644
index 000000000000..6a9f8fe8395a
--- /dev/null
+++ b/pkgs/by-name/ou/ouroboros-ai/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "ouroboros-ai";
+  version = "0.51.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Q00";
+    repo = "ouroboros";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-AhPHsueCU/ZkkHJ+w7nh4cqiWZHbNj1gUU6dE1gv0t0=";
+  };
+
+  # The GitHub tarball has no PKG-INFO or .git, so hatch-vcs cannot
+  # resolve the version on its own.
+  env.SETUPTOOLS_SCM_PRETEND_VERSION = finalAttrs.version;
+
+  build-system = with python3Packages; [
+    hatchling
+    hatch-vcs
+  ];
+
+  dependencies = with python3Packages; [
+    aiosqlite
+    anyio
+    click
+    jsonschema
+    prompt-toolkit
+    pydantic
+    python-dotenv
+    pyyaml
+    rich
+    sqlalchemy
+    structlog
+    typer
+  ];
+
+  # The test suite drives agent runtimes and writes to a real state directory,
+  # so it is not usable in the sandbox. Check the entry points instead.
+  doCheck = false;
+
+  pythonImportsCheck = [ "ouroboros" ];
+
+  meta = {
+    description = "Specification-first workflow engine that loops AI coding agents until the pinned acceptance spec passes";
+    longDescription = ''
+      Ouroboros runs a Socratic interview to crystallize vague requirements
+      into a pinned acceptance spec, then loops coding agents against it:
+      each iteration is generated, independently verified against the spec,
+      and re-attempted on failure. The verify command and expected output
+      are withheld from the worker contract, so agents cannot overfit to
+      the checker.
+    '';
+    homepage = "https://github.com/Q00/ouroboros";
+    changelog = "https://github.com/Q00/ouroboros/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    mainProgram = "ouroboros";
+    maintainers = with lib.maintainers; [ q00 ];
+  };
+})
