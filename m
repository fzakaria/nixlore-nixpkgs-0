From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pytest-memray: init at 1.8.0
Date: Sun, 21 Jun 2026 19:30:34 +0000
Message-ID: <534001.patch.c057afbc4d8e@nixpkgs.nixlore.dev>
In-Reply-To: <534001@nixpkgs.nixlore.dev>
References: <534001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534001/commits/c057afbc4d8ea908adc18855c9ecb890a7802c51
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-memray/default.nix  | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-memray/default.nix

diff --git a/pkgs/development/python-modules/pytest-memray/default.nix b/pkgs/development/python-modules/pytest-memray/default.nix
new file mode 100644
index 000000000000..f24ffe21881a
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-memray/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  anyio,
+  buildPythonPackage,
+  fetchFromGitHub,
+  flaky,
+  hatchling,
+  hatch-vcs,
+  memray,
+  pytest,
+  pytest-xdist,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pytest-memray";
+  version = "1.8.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "bloomberg";
+    repo = "pytest-memray";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-73Lyy14t2Hcqo0aTlWbGMzaxJ73bKjzc4BFE/jPG99I=";
+  };
+
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
+
+  dependencies = [ memray ];
+
+  buildInputs = [ pytest ];
+
+  nativeCheckInputs = [
+    anyio
+    flaky
+    pytest-xdist
+    pytestCheckHook
+  ];
+
+  enabledTestPaths = [
+    # don't run the demo tests
+    "tests"
+  ];
+
+  pythonImportsCheck = [ "pytest_memray" ];
+
+  meta = {
+    description = "Pytest plugin for easy integration of memray memory profiler";
+    homepage = "https://github.com/bloomberg/pytest-memray";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4666c70de2f0..7903e561e516 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15846,6 +15846,8 @@ self: super: with self; {
 
   pytest-md-report = callPackage ../development/python-modules/pytest-md-report { };
 
+  pytest-memray = callPackage ../development/python-modules/pytest-memray { };
+
   pytest-metadata = callPackage ../development/python-modules/pytest-metadata { };
 
   pytest-mock = callPackage ../development/python-modules/pytest-mock { };
