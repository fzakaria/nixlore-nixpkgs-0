From: "Julien DIOT" <jd42-git@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.cyvcf2: init at 0.34.0
Date: Mon, 07 Sep 2026 08:51:49 +0000
Message-ID: <560810.patch.142a61c1453e@nixpkgs.nixlore.dev>
In-Reply-To: <560810@nixpkgs.nixlore.dev>
References: <560810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560810/commits/142a61c1453e44ff76608ae0a947897838ff2808
X-GitHub-Login: juliendiot42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cyvcf2` is a python library allowing to read VCF files (ie. genotype data)
from python. cf. https://doi.org/10.1093/bioinformatics/btx057

- Is the package ready for general use?
  yes
- Does the project have a clear license statement?
  yes
- How realistic is it that it will be used by other people?
  Hard to say, it is rather for the "genotyping niche" similar to
  python3Packages.pysam already in nixpkgs.
  Github reports 540 users (cf. https://github.com/brentp/cyvcf2/network/dependents),
  and 40 contributors (https://github.com/brentp/cyvcf2/graphs/contributors)
- Is the software actively maintained upstream?
  Yes. Last commit 3m ago, last issue update 1m ago, 47 open issues,
  176 close issues.
- Are you willing to maintain the package?
  I am ok, but I have no experience with C/Cython which could make
  the maintainance harder.
---
 .../python-modules/cyvcf2/default.nix         | 69 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 71 insertions(+)
 create mode 100644 pkgs/development/python-modules/cyvcf2/default.nix

diff --git a/pkgs/development/python-modules/cyvcf2/default.nix b/pkgs/development/python-modules/cyvcf2/default.nix
new file mode 100644
index 000000000000..181573d22016
--- /dev/null
+++ b/pkgs/development/python-modules/cyvcf2/default.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  python,
+
+  # build-system
+  cython,
+  scikit-build-core,
+  cmake,
+  ninja,
+
+  # buildInputs
+  htslib,
+
+  # dependencies
+  click,
+  coloredlogs,
+  numpy,
+
+  # tests
+  pytestCheckHook,
+}:
+buildPythonPackage rec {
+  pname = "cyvcf2";
+  version = "0.34.0";
+  src = fetchFromGitHub {
+    owner = "brentp";
+    repo = "cyvcf2";
+    tag = "v${version}";
+    hash = "sha256-XDo2cEcZm5y6u9Gc2e7q2tg8pt3C/5cmnWRe6Dr5x7M=";
+    fetchSubmodules = false;
+  };
+  pyproject = true;
+
+  dontUseCmakeConfigure = true;
+  build-system = [
+    cmake
+    cython
+    ninja
+    scikit-build-core
+  ];
+  buildInputs = [ htslib ];
+  dependencies = [
+    click
+    coloredlogs
+    numpy
+  ];
+
+  CYVCF2_HTSLIB_MODE = "EXTERNAL";
+  LD_LIBRARY_PATH = (lib.makeLibraryPath buildInputs);
+
+  # copy the build to the test directory to avoid
+  # ModuleNotFoundError: 'cyvcf2.cyvcf2'
+  preCheck = ''
+    cp $out/${python.sitePackages}/cyvcf2/cyvcf2*.so cyvcf2/
+  '';
+  nativeCheckInputs = [ pytestCheckHook ];
+  pythonImportsCheck = [ "cyvcf2" ];
+
+  meta = {
+    changelog = "https://github.com/brentp/cyvcf2/blob/main/CHANGES.md";
+    description = "cython + htslib == fast VCF and BCF processing";
+    homepage = "https://github.com/brentp/cyvcf2/tree/main";
+    license = lib.licenses.mit;
+    mainProgram = "cyvcf2";
+    maintainers = with lib.maintainers; [ jd42 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 28bc163dd195..a8fc7a8fac67 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3963,6 +3963,8 @@ self: super: with self; {
 
   cytoolz = callPackage ../development/python-modules/cytoolz { };
 
+  cyvcf2 = callPackage ../development/python-modules/cyvcf2 { };
+
   cyvest = callPackage ../development/python-modules/cyvest { };
 
   dacite = callPackage ../development/python-modules/dacite { };
