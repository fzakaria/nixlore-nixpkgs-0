From: "Mish Ushakov" <10400064+mishushakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] python3Packages.e2b-code-interpreter: 1.5.1 -> 2.9.1
Date: Wed, 02 Sep 2026 23:15:48 +0000
Message-ID: <559318.patch.57df6337e72b@nixpkgs.nixlore.dev>
In-Reply-To: <559318@nixpkgs.nixlore.dev>
References: <559318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559318/commits/57df6337e72b51e2e389d22e820aa257e40b8ffa
X-GitHub-Login: raducu427
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/e2b-dev/code-interpreter/releases

Stop inheriting the version from python3Packages.e2b: the two packages live in
separate repositories and version independently, so the inherit produced a
nonexistent tag as soon as they diverged.

The repo checkout also makes tests/test_sandbox_url.py runnable; the rest of
the suite, tests/charts included, renders inside a real sandbox and needs an
API key. Also correct meta.license to MIT, reword meta.description, which
started with the package name, and add meta.changelog.

Assisted-by: Claude Code (Claude Opus 5)
---
 .../e2b-code-interpreter/default.nix          | 42 ++++++++++++++-----
 1 file changed, 31 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/e2b-code-interpreter/default.nix b/pkgs/development/python-modules/e2b-code-interpreter/default.nix
index 2e0f21bcf779..160471bb5d1b 100644
--- a/pkgs/development/python-modules/e2b-code-interpreter/default.nix
+++ b/pkgs/development/python-modules/e2b-code-interpreter/default.nix
@@ -10,21 +10,27 @@
   attrs,
   e2b,
   httpx,
+
+  # tests
+  pytest-asyncio,
+  pytest-xdist,
+  pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "e2b-code-interpreter";
-  inherit (e2b) version;
+  version = "2.9.1";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "e2b-dev";
     repo = "code-interpreter";
-    tag = "@e2b/code-interpreter-python@${version}";
-    hash = "sha256-a2rc7BtV+qwtqlB+JtLCs0BKN15yfwmG3XWWO8we2LA=";
+    tag = "@e2b/code-interpreter-python@${finalAttrs.version}";
+    hash = "sha256-RIKbk0CKqP9KUyi/WDqPGFK3ce/033VwKJR/yJGLPvI=";
   };
 
-  sourceRoot = "${src.name}/python";
+  sourceRoot = "${finalAttrs.src.name}/python";
 
   build-system = [
     poetry-core
@@ -32,20 +38,34 @@ buildPythonPackage rec {
 
   dependencies = [
     attrs
+    # Upstream requires e2b >=2.39.1,<3.0.0; enforced by pythonRuntimeDepsCheck.
     e2b
     httpx
   ];
 
   pythonImportsCheck = [ "e2b_code_interpreter" ];
 
-  # Tests require an API key
-  # e2b.exceptions.AuthenticationException: API key is required, please visit the Team tab at https://e2b.dev/dashboard to get your API key.
-  doCheck = false;
+  nativeCheckInputs = [
+    pytest-asyncio
+    # upstream's pytest.ini passes --numprocesses
+    pytest-xdist
+    pytestCheckHook
+  ];
+
+  # Everything else under tests/ drives a real sandbox and needs an API key --
+  # including tests/charts, which renders the charts inside one.
+  enabledTestPaths = [ "tests/test_sandbox_url.py" ];
+
+  # Import e2b_code_interpreter from $out rather than the source tree.
+  preCheck = ''
+    rm -r e2b_code_interpreter
+  '';
 
   meta = {
-    description = "E2B Code Interpreter - Stateful code execution";
+    description = "Stateful code execution in cloud sandboxes";
     homepage = "https://github.com/e2b-dev/code-interpreter/tree/main/python";
-    license = lib.licenses.asl20;
+    changelog = "https://github.com/e2b-dev/code-interpreter/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
-}
+})
