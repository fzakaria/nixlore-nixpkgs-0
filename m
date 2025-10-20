From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.backports-zstd: init at 1.0.0
Date: Mon, 20 Oct 2025 01:45:24 +0000
Message-ID: <453680.patch.97124c2e99de@nixpkgs.nixlore.dev>
In-Reply-To: <453680@nixpkgs.nixlore.dev>
References: <453680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453680/commits/97124c2e99def1518b92b1384d8ba117f50507b9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/backports-zstd/default.nix | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  8 +++
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/backports-zstd/default.nix

diff --git a/pkgs/development/python-modules/backports-zstd/default.nix b/pkgs/development/python-modules/backports-zstd/default.nix
new file mode 100644
index 000000000000..6050f2c4975b
--- /dev/null
+++ b/pkgs/development/python-modules/backports-zstd/default.nix
@@ -0,0 +1,55 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  pytestCheckHook,
+  setuptools,
+  zstd,
+}:
+
+buildPythonPackage rec {
+  pname = "backports-zstd";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "rogdham";
+    repo = "backports.zstd";
+    tag = "v${version}";
+    fetchSubmodules = true;
+    hash = "sha256-MRtj40vjCPtV9/RDgun/APzva4lv+TnXeBKD9RNlkII=";
+  };
+
+  postPatch = ''
+    # need to preserve $PYTHONPATH when calling sys.executable
+    substituteInPlace tests/test/support/script_helper.py \
+      --replace-fail "return __cached_interp_requires_environment" "return True"
+  '';
+
+  build-system = [ setuptools ];
+
+  pypaBuildFlags = [ "--config-setting=--build-option=--system-zstd" ];
+
+  buildInputs = [ zstd ];
+
+  pythonImportsCheck = [ "backports.zstd" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  enabledTestPaths = [ "tests" ];
+
+  disabledTestPaths = [
+    # sandbox doesn't allow setting SUID bit
+    "tests/test/test_tarfile.py::TestExtractionFilters::test_modes"
+  ];
+
+  meta = {
+    changelog = "https://github.com/rogdham/backports.zstd/blob/${src.tag}/CHANGELOG.md";
+    description = "Backport of compression.zstd";
+    homepage = "https://github.com/rogdham/backports.zstd";
+    license = lib.licenses.psfl;
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1a61be6e913c..04cc5c5c9206 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1687,6 +1687,14 @@ self: super: with self; {
 
   backports-tarfile = callPackage ../development/python-modules/backports-tarfile { };
 
+  backports-zstd =
+    if pythonAtLeast "3.14" then
+      null
+    else
+      callPackage ../development/python-modules/backports-zstd {
+        inherit (pkgs) zstd;
+      };
+
   backrefs = callPackage ../development/python-modules/backrefs { };
 
   backtesting = callPackage ../development/python-modules/backtesting { };
