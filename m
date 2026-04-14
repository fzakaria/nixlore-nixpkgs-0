From: "squat" <lserven@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.prefab-ui: init at 0.19.1
Date: Tue, 14 Apr 2026 23:09:48 +0000
Message-ID: <510123.patch.8d8cdf8cfe09@nixpkgs.nixlore.dev>
In-Reply-To: <510123@nixpkgs.nixlore.dev>
References: <510123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510123/commits/8d8cdf8cfe09ce372b57274f28a84fe97b73b964
X-GitHub-Login: squat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit introduces prefab (https://github.com/PrefectHQ/prefab). It
is a CLI and Python library (prefab-ui) for building reactive UIs in
Python. It's maintained by the same group that maintains fastmcp. It is
also an optional dependency of fastmcp v3.

Signed-off-by: squat <lserven@gmail.com>
---
 pkgs/by-name/pr/prefab/package.nix            |  1 +
 .../python-modules/prefab-ui/default.nix      | 98 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 101 insertions(+)
 create mode 100644 pkgs/by-name/pr/prefab/package.nix
 create mode 100644 pkgs/development/python-modules/prefab-ui/default.nix

diff --git a/pkgs/by-name/pr/prefab/package.nix b/pkgs/by-name/pr/prefab/package.nix
new file mode 100644
index 000000000000..390f2dca21cc
--- /dev/null
+++ b/pkgs/by-name/pr/prefab/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: with python3Packages; toPythonApplication prefab-ui
diff --git a/pkgs/development/python-modules/prefab-ui/default.nix b/pkgs/development/python-modules/prefab-ui/default.nix
new file mode 100644
index 000000000000..bc0aee6588b9
--- /dev/null
+++ b/pkgs/development/python-modules/prefab-ui/default.nix
@@ -0,0 +1,98 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchpatch,
+
+  # build-system
+  hatchling,
+  uv-dynamic-versioning,
+
+  # dependencies
+  cyclopts,
+  deno,
+  pydantic,
+  rich,
+
+  # tests
+  pytest-asyncio,
+  pytest-timeout,
+  pytestCheckHook,
+  versionCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "prefab-ui";
+  version = "0.19.1";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "PrefectHQ";
+    repo = "prefab";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-caSsMR6Il4D1l9Y1ScdN5HZ4TPG2YyB6JzctDt+W3WE=";
+  };
+
+  patches = [
+    # Fix packaging of static skills directory.
+    (fetchpatch {
+      # This commit has been submitted in a PR to the upstream repo: https://github.com/PrefectHQ/prefab/pull/433.
+      url = "https://github.com/PrefectHQ/prefab/commit/5860b2f3099117d800ca17c10fd3edcb67e07873.patch";
+      hash = "sha256-Eph0PDucH3J7OUP+YQWH6qYycYdLkG52Y6xYNIQUilQ=";
+    })
+  ];
+
+  # Remove the `dev` command; this command is _not_ user-facing
+  # and fails entirely in nix because it needs several
+  # undocumented dependencies (npx, uv, etc) and tries to
+  # generate files in the repository root, i.e. the Nix store.
+  postPatch = ''
+    substituteInPlace src/prefab_ui/cli/cli.py \
+      --replace-fail "app.command(dev_app)" ""
+
+    substituteInPlace src/prefab_ui/sandbox/_pyodide.py \
+      tests/test_generative.py \
+      tests/test_sandbox.py \
+      --replace-fail 'import shutil' 'import pathlib' \
+      --replace-fail 'shutil.which("deno")' 'pathlib.Path("${lib.getExe deno}")'
+  '';
+
+  build-system = [
+    hatchling
+    uv-dynamic-versioning
+  ];
+
+  dependencies = [
+    cyclopts
+    pydantic
+    rich
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytest-timeout
+    pytestCheckHook
+    versionCheckHook
+  ];
+
+  disabledTestPaths = [
+    # Tests used to validate dev tooling, which we disable.
+    "tests/test_contract.py"
+    # Tests use Pyodide, which tries to access the network to download Pyodide from npm.
+    "tests/test_generative.py"
+    "tests/test_sandbox.py"
+  ];
+
+  pythonImportsCheck = [ "prefab_ui" ];
+
+  meta = {
+    description = "Generative UI framework that even humans can use";
+    homepage = "https://github.com/PrefectHQ/prefab";
+    changelog = "https://github.com/PrefectHQ/prefab/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ squat ];
+    mainProgram = "prefab";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 770ef1bcca24..eb7f27455847 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12859,6 +12859,8 @@ self: super: with self; {
 
   precisely = callPackage ../development/python-modules/precisely { };
 
+  prefab-ui = callPackage ../development/python-modules/prefab-ui { };
+
   prefect = toPythonModule pkgs.prefect;
 
   prefixed = callPackage ../development/python-modules/prefixed { };
