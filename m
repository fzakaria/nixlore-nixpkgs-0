From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python3Packages.pytest-benchmark-stub: init at 1.0.0
Date: Sat, 07 Nov 2026 03:07:21 +0000
Message-ID: <584255.patch.ab32acb7558d@nixpkgs.nixlore.dev>
In-Reply-To: <584255@nixpkgs.nixlore.dev>
References: <584255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584255/commits/ab32acb7558d71fd9a3cf2236ebee157a47ec1a2
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: GPT-6 Luna
---
 .../pytest-benchmark-stub/default.nix         | 21 +++++
 .../pytest-benchmark-stub/src/pyproject.toml  | 13 +++
 .../src/pytest_benchmark/__init__.py          |  0
 .../src/pytest_benchmark/fixture.py           | 11 +++
 .../src/pytest_benchmark/plugin.py            | 87 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 6 files changed, 134 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-benchmark-stub/default.nix
 create mode 100644 pkgs/development/python-modules/pytest-benchmark-stub/src/pyproject.toml
 create mode 100644 pkgs/development/python-modules/pytest-benchmark-stub/src/pytest_benchmark/__init__.py
 create mode 100644 pkgs/development/python-modules/pytest-benchmark-stub/src/pytest_benchmark/fixture.py
 create mode 100644 pkgs/development/python-modules/pytest-benchmark-stub/src/pytest_benchmark/plugin.py

diff --git a/pkgs/development/python-modules/pytest-benchmark-stub/default.nix b/pkgs/development/python-modules/pytest-benchmark-stub/default.nix
new file mode 100644
index 000000000000..9bbbc5c5d117
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-benchmark-stub/default.nix
@@ -0,0 +1,21 @@
+{
+  lib,
+  buildPythonPackage,
+  hatchling,
+}:
+
+buildPythonPackage {
+  pname = "pytest-benchmark-stub";
+  version = (lib.importTOML ./src/pyproject.toml).project.version;
+  pyproject = true;
+
+  src = ./src;
+
+  build-system = [ hatchling ];
+
+  meta = {
+    description = "Nixpkgs checkPhase stub for pytest-benchmark";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.SuperSandro2000 ];
+  };
+}
diff --git a/pkgs/development/python-modules/pytest-benchmark-stub/src/pyproject.toml b/pkgs/development/python-modules/pytest-benchmark-stub/src/pyproject.toml
new file mode 100644
index 000000000000..05db75b5cae2
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-benchmark-stub/src/pyproject.toml
@@ -0,0 +1,13 @@
+[build-system]
+requires = ["hatchling"]
+build-backend = "hatchling.build"
+
+[project]
+name = "pytest-benchmark-stub"
+version = "1.0.0"
+
+[tool.hatch.build.targets.wheel]
+packages = ["pytest_benchmark"]
+
+[project.entry-points.pytest11]
+pytest_benchmark = "pytest_benchmark.plugin"
diff --git a/pkgs/development/python-modules/pytest-benchmark-stub/src/pytest_benchmark/__init__.py b/pkgs/development/python-modules/pytest-benchmark-stub/src/pytest_benchmark/__init__.py
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/pkgs/development/python-modules/pytest-benchmark-stub/src/pytest_benchmark/fixture.py b/pkgs/development/python-modules/pytest-benchmark-stub/src/pytest_benchmark/fixture.py
new file mode 100644
index 000000000000..2ac720821309
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-benchmark-stub/src/pytest_benchmark/fixture.py
@@ -0,0 +1,11 @@
+class BenchmarkFixture:
+    def __init__(self):
+        self.extra_info = {}
+
+    def __call__(self, function, *args, **kwargs):
+        return function(*args, **kwargs)
+
+    def pedantic(self, function, *, setup=None, args=(), kwargs=None, **_):
+        if setup is not None:
+            setup()
+        return function(*args, **(kwargs or {}))
diff --git a/pkgs/development/python-modules/pytest-benchmark-stub/src/pytest_benchmark/plugin.py b/pkgs/development/python-modules/pytest-benchmark-stub/src/pytest_benchmark/plugin.py
new file mode 100644
index 000000000000..7a6e75efcf0c
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-benchmark-stub/src/pytest_benchmark/plugin.py
@@ -0,0 +1,87 @@
+import pytest
+
+from .fixture import BenchmarkFixture
+
+
+class BenchmarkHooks:
+    @pytest.hookspec
+    def pytest_benchmark_update_json(self, config, benchmarks, output_json):
+        pass
+
+    @pytest.hookspec
+    def pytest_benchmark_update_machine_info(self, config, machine_info):
+        pass
+
+
+def pytest_addhooks(pluginmanager):
+    pluginmanager.add_hookspecs(BenchmarkHooks)
+
+
+def pytest_addoption(parser):
+    group = parser.getgroup("benchmark")
+
+    for option, default in [
+        ("--benchmark-min-time", "0.000005"),
+        ("--benchmark-max-time", "1.0"),
+        ("--benchmark-min-rounds", "5"),
+        ("--benchmark-precision", None),
+        ("--benchmark-confidence", "0.99"),
+        ("--benchmark-timer", None),
+        ("--benchmark-calibration-precision", "10"),
+        ("--benchmark-warmup-iterations", "100000"),
+        ("--benchmark-save", None),
+        ("--benchmark-json", None),
+        ("--benchmark-cprofile", None),
+        ("--benchmark-cprofile-loops", "1"),
+        ("--benchmark-cprofile-top", "25"),
+        ("--benchmark-sort", "min"),
+        ("--benchmark-group-by", "group"),
+        ("--benchmark-columns", None),
+        ("--benchmark-name", "normal"),
+        ("--benchmark-time-unit", None),
+        ("--benchmark-storage", "file://./.benchmarks"),
+    ]:
+        group.addoption(option, metavar="VALUE", default=default)
+
+    for option in [
+        "--benchmark-disable",
+        "--benchmark-skip",
+        "--benchmark-enable",
+        "--benchmark-only",
+        "--benchmark-save-data",
+        "--benchmark-disable-gc",
+        "--benchmark-verbose",
+        "--benchmark-quiet",
+    ]:
+        group.addoption(option, action="store_true", default=False)
+
+    group.addoption("--benchmark-warmup", nargs="?", const="auto", default="auto")
+    group.addoption("--benchmark-netrc", nargs="?", const="~/.netrc", default="")
+    group.addoption("--benchmark-autosave", action="store_const", const=True)
+    group.addoption("--benchmark-compare", nargs="?", const=True, default=[])
+    group.addoption("--benchmark-compare-fail", nargs="+")
+    group.addoption(
+        "--benchmark-cprofile-dump",
+        action="append",
+        nargs="?",
+        const="benchmark",
+        default=[],
+    )
+    group.addoption("--benchmark-histogram", action="append", nargs="?", const="benchmark", default=[])
+
+
+def pytest_configure(config):
+    config.addinivalue_line("markers", "benchmark: mark a test as a benchmark")
+
+
+def pytest_collection_modifyitems(config, items):
+    if config.getoption("--benchmark-skip"):
+        skip_benchmarks = pytest.mark.skip(reason="benchmark skipped")
+        for item in items:
+            if item.get_closest_marker("benchmark"):
+                item.add_marker(skip_benchmarks)
+
+
+@pytest.fixture
+def benchmark():
+    return BenchmarkFixture()
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b60593afb9bf..36d80c354dd0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16659,6 +16659,8 @@ self: super: with self; {
 
   pytest-benchmark = callPackage ../development/python-modules/pytest-benchmark { };
 
+  pytest-benchmark-stub = callPackage ../development/python-modules/pytest-benchmark-stub { };
+
   pytest-black = callPackage ../development/python-modules/pytest-black { };
 
   pytest-cache = self.pytestcache; # added 2021-01-04
