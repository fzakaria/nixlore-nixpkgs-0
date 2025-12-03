From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pytest_9: init at 9.0.1
Date: Wed, 03 Dec 2025 19:43:23 +0000
Message-ID: <467576.patch.b330bbf5cc47@nixpkgs.nixlore.dev>
In-Reply-To: <467576@nixpkgs.nixlore.dev>
References: <467576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467576/commits/b330bbf5cc471e718ef9ad4c3f7f3de25e93edb2
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest/9.nix | 117 +++++++++++++++++++
 pkgs/top-level/python-packages.nix           |   2 +
 2 files changed, 119 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest/9.nix

diff --git a/pkgs/development/python-modules/pytest/9.nix b/pkgs/development/python-modules/pytest/9.nix
new file mode 100644
index 000000000000..b6274ab84510
--- /dev/null
+++ b/pkgs/development/python-modules/pytest/9.nix
@@ -0,0 +1,117 @@
+{
+  buildPythonPackage,
+  callPackage,
+  fetchFromGitHub,
+  lib,
+  pytest_9,
+  pythonOlder,
+  writeText,
+
+  # build-system
+  setuptools,
+  setuptools-scm,
+
+  # dependencies
+  attrs,
+  exceptiongroup,
+  iniconfig,
+  packaging,
+  pluggy,
+  tomli,
+
+  # optional-dependencies
+  argcomplete,
+  hypothesis,
+  mock,
+  pygments,
+  requests,
+  xmlschema,
+}:
+
+buildPythonPackage rec {
+  pname = "pytest";
+  version = "9.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pytest-dev";
+    repo = "pytest";
+    tag = version;
+    hash = "sha256-kZSEv/6/ByMoydp/RuBdKU6ITJlDWA2lt4myPbojAMU=";
+  };
+
+  outputs = [
+    "out"
+    "testout"
+  ];
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    iniconfig
+    packaging
+    pluggy
+    pygments
+  ]
+  ++ lib.optionals (pythonOlder "3.11") [
+    exceptiongroup
+    tomli
+  ];
+
+  optional-dependencies = {
+    testing = [
+      argcomplete
+      attrs
+      hypothesis
+      mock
+      requests
+      setuptools
+      xmlschema
+    ];
+  };
+
+  postInstall = ''
+    mkdir $testout
+    cp -R testing $testout/testing
+  '';
+
+  doCheck = false;
+  passthru.tests.pytest = callPackage ./tests.nix {
+    pytest = pytest_9;
+  };
+
+  # Remove .pytest_cache when using py.test in a Nix build
+  setupHook = writeText "pytest-hook" ''
+    pytestcachePhase() {
+        find $out -name .pytest_cache -type d -exec rm -rf {} +
+    }
+    appendToVar preDistPhases pytestcachePhase
+
+    # pytest generates it's own bytecode files to improve assertion messages.
+    # These files similar to cpython's bytecode files but are never laoded
+    # by python interpreter directly. We remove them for a few reasons:
+    # - files are non-deterministic: https://github.com/NixOS/nixpkgs/issues/139292
+    #   (file headers are generatedt by pytest directly and contain timestamps)
+    # - files are not needed after tests are finished
+    pytestRemoveBytecodePhase () {
+        # suffix is defined at:
+        #    https://github.com/pytest-dev/pytest/blob/7.2.1/src/_pytest/assertion/rewrite.py#L51-L53
+        find $out -name "*-pytest-*.py[co]" -delete
+    }
+    appendToVar preDistPhases pytestRemoveBytecodePhase
+  '';
+
+  pythonImportsCheck = [ "pytest" ];
+
+  meta = {
+    changelog = "https://github.com/pytest-dev/pytest/blob/${src.tag}/doc/en/changelog.rst";
+    description = "Framework for writing tests";
+    homepage = "https://docs.pytest.org";
+    license = lib.licenses.mit;
+    mainProgram = "pytest";
+    teams = [ lib.teams.python ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4bbc973724f6..5dae9a855395 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14997,6 +14997,8 @@ self: super: with self; {
 
   pytest_8_3 = callPackage ../development/python-modules/pytest/8_3.nix { };
 
+  pytest_9 = callPackage ../development/python-modules/pytest/9.nix { };
+
   pytestcache = callPackage ../development/python-modules/pytestcache { };
 
   pythinkingcleaner = callPackage ../development/python-modules/pythinkingcleaner { };
