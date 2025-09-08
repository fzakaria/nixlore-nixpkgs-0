From: "detroyejr" <detroyejr@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.backports-asyncio-runner: init at 1.2.0
Date: Mon, 08 Sep 2025 16:25:41 +0000
Message-ID: <441246.patch.db76b39ddd56@nixpkgs.nixlore.dev>
In-Reply-To: <441246@nixpkgs.nixlore.dev>
References: <441246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441246/commits/db76b39ddd561fb0a4f28b62b5fc12d276c3f036
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../backports-asyncio-runner/default.nix      | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  6 +++
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/backports-asyncio-runner/default.nix

diff --git a/pkgs/development/python-modules/backports-asyncio-runner/default.nix b/pkgs/development/python-modules/backports-asyncio-runner/default.nix
new file mode 100644
index 000000000000..d94a22477932
--- /dev/null
+++ b/pkgs/development/python-modules/backports-asyncio-runner/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  pytestCheckHook,
+  fetchFromGitHub,
+  hatchling,
+  hatch-fancy-pypi-readme,
+}:
+
+let
+  pname = "backports-asyncio-runner";
+  version = "1.2.0";
+  src = fetchFromGitHub {
+    owner = "samypr100";
+    repo = "backports.asyncio.runner";
+    tag = "v${version}";
+    hash = "sha256-F8x7MZgu0VItH7kBke7C7+ZBoM6Iyj8xOeQ2t56ff3k=";
+  };
+in
+buildPythonPackage {
+  inherit pname version src;
+  pyproject = true;
+
+  build-system = [
+    hatch-fancy-pypi-readme
+    hatchling
+  ];
+
+  pythonImportsCheck = [ "backports.asyncio.runner" ];
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  # These tests depend on the test.test_asyncio module in cpython which is
+  # removed at build time.
+  disabledTestPaths = [
+    "tests/test_tasks_py38.py"
+    "tests/test_tasks_py39.py"
+    "tests/test_tasks_py310.py"
+  ];
+
+  meta = {
+    changelog = "https://github.com/samypr100/backports.asyncio.runner/releases/tag/${src.tag}";
+    description = "Backport of Python 3.11 asyncio.Runner";
+    homepage = "https://github.com/samypr100/backports.asyncio.runner";
+    license = lib.licenses.psfl;
+    maintainers = with lib.maintainers; [ detroyejr ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 82871be7f8dc..2fac02977710 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1659,6 +1659,12 @@ self: super: with self; {
 
   backoff = callPackage ../development/python-modules/backoff { };
 
+  backports-asyncio-runner =
+    if pythonAtLeast "3.11" then
+      null
+    else
+      callPackage ../development/python-modules/backports-asyncio-runner { };
+
   backports-datetime-fromisoformat =
     callPackage ../development/python-modules/backports-datetime-fromisoformat
       { };
