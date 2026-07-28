From: "a-peirogon" <ainfanthe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.standard-pkg-resources: init at 1.0.0
Date: Tue, 28 Jul 2026 17:23:19 +0000
Message-ID: <546761.patch.e809914026b3@nixpkgs.nixlore.dev>
In-Reply-To: <546761@nixpkgs.nixlore.dev>
References: <546761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546761/commits/e809914026b34cff1331aee1e397fc71073f643a
X-GitHub-Login: an1nf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../standard-pkg-resources/default.nix        | 67 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/development/python-modules/standard-pkg-resources/default.nix

diff --git a/pkgs/development/python-modules/standard-pkg-resources/default.nix b/pkgs/development/python-modules/standard-pkg-resources/default.nix
new file mode 100644
index 000000000000..ec2b827bfb87
--- /dev/null
+++ b/pkgs/development/python-modules/standard-pkg-resources/default.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  setuptools-scm,
+  jaraco-text,
+  packaging,
+  platformdirs,
+  jaraco-envs,
+  jaraco-path,
+  pytestCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage rec {
+  pname = "standard-pkg-resources";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "stephenfin";
+    repo = "standard-pkg_resources";
+    tag = "v${version}";
+    hash = "sha256-MdibVeBssPa/kiNAw7f4jTl4Y6JKFnDLshvrc/cFWXw=";
+  };
+
+  # This filter references the coverage module directly; drop it instead of pulling in coverage/pytest-cov as a dependency.
+  postPatch = ''
+    substituteInPlace pytest.ini \
+      --replace-fail "	ignore:Couldn't import C tracer:coverage.exceptions.CoverageWarning" ""
+  '';
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    jaraco-text
+    packaging
+    platformdirs
+  ];
+
+  nativeCheckInputs = [
+    jaraco-envs
+    jaraco-path
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  disabledTests = [
+    # Fails against current setuptools_scm: it warns when a distribution's version is already set before it tries to infer one, which this test doesn't expect.
+    "test_version_resolved_from_egg_info"
+    # Requires internet access, unavailable in the Nix build sandbox.
+    "test_interop_pkg_resources_iter_entry_points"
+  ];
+
+  pythonImportsCheck = [ "pkg_resources" ];
+
+  meta = {
+    description = "Standalone redistribution of pkg_resources, extracted from setuptools";
+    homepage = "https://github.com/stephenfin/standard-pkg_resources";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ a-peirogon ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 23139cad77a1..6eae6a4aaa3c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19476,6 +19476,8 @@ self: super: with self; {
   standard-pipes =
     if pythonAtLeast "3.13" then callPackage ../development/python-modules/standard-pipes { } else null;
 
+  standard-pkg-resources = callPackage ../development/python-modules/standard-pkg-resources { };
+
   standard-sndhdr =
     if pythonAtLeast "3.13" then
       callPackage ../development/python-modules/standard-sndhdr { }
