From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pybedtools: init at 0.12.1
Date: Thu, 17 Sep 2026 14:58:42 +0000
Message-ID: <564246.patch.62e0a11dcef5@nixpkgs.nixlore.dev>
In-Reply-To: <564246@nixpkgs.nixlore.dev>
References: <564246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564246/commits/62e0a11dcef5efbb87c5f1963255d8de294d7e3c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pybedtools/default.nix     | 100 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 102 insertions(+)
 create mode 100644 pkgs/development/python-modules/pybedtools/default.nix

diff --git a/pkgs/development/python-modules/pybedtools/default.nix b/pkgs/development/python-modules/pybedtools/default.nix
new file mode 100644
index 000000000000..44d71233a1df
--- /dev/null
+++ b/pkgs/development/python-modules/pybedtools/default.nix
@@ -0,0 +1,100 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+  python,
+
+  # build-system
+  cython,
+  setuptools,
+
+  # buildInputs
+  zlib,
+
+  # dependencies
+  bedtools,
+  numpy,
+  pandas,
+  pysam,
+
+  # tests
+  psutil,
+  pytestCheckHook,
+  pyyaml,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "pybedtools";
+  version = "0.12.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "daler";
+    repo = "pybedtools";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-s+MSiNtGwR7Gshka7NeBE+OnHiht1R6xh4Sx8/0wfS0=";
+  };
+
+  postPatch =
+    # `pybedtools` shells out to the BEDTools executables. Hardcode their location
+    # instead of relying on them being present in `PATH`.
+    ''
+      substituteInPlace pybedtools/settings.py \
+        --replace-fail \
+          '_bedtools_path = ""' \
+          '_bedtools_path = "${lib.getBin bedtools}/bin"'
+    '';
+
+  build-system = [
+    cython
+    setuptools
+  ];
+
+  buildInputs = [
+    zlib
+  ];
+
+  dependencies = [
+    numpy
+    pandas
+    pysam
+  ];
+
+  pythonImportsCheck = [ "pybedtools" ];
+
+  nativeCheckInputs = [
+    bedtools
+    psutil
+    pytestCheckHook
+    pyyaml
+  ];
+
+  # The package ships compiled extension modules, so run the test suite against
+  # the installed copy rather than the source tree.
+  preCheck = ''
+    cd $out/${python.sitePackages}
+  '';
+
+  enabledTestPaths = [ "pybedtools/test" ];
+
+  disabledTests = [
+    # Requires internet access
+    "test_chromsizes"
+
+    # FileNotFoundError: [Errno 2] No such file or directory: '/bin/bash'
+    "test_issue_303"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # AssertionError: assert '' == 'chr1\t1\t100...ture4\t0\t+\n'
+    "test_all"
+  ];
+
+  meta = {
+    description = "Wrapper around BEDTools for bioinformatics work";
+    homepage = "https://github.com/daler/pybedtools";
+    changelog = "https://github.com/daler/pybedtools/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 48124b9b9cce..d8ba8c31a6e0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14507,6 +14507,8 @@ self: super: with self; {
 
   pybcj = callPackage ../development/python-modules/pybcj { };
 
+  pybedtools = callPackage ../development/python-modules/pybedtools { };
+
   pybids = callPackage ../development/python-modules/pybids { };
 
   pybigwig = callPackage ../development/python-modules/pybigwig { };
