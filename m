From: "Richard Dinga" <dinga92@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.nireports: init at 25.3.0
Date: Mon, 13 Apr 2026 14:00:25 +0000
Message-ID: <509584.patch.500c7cb29efe@nixpkgs.nixlore.dev>
In-Reply-To: <509584@nixpkgs.nixlore.dev>
References: <509584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509584/commits/500c7cb29efe6c6d7c40fe000f8583259d4788ad
X-GitHub-Login: dinga92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nireports/default.nix      | 105 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 107 insertions(+)
 create mode 100644 pkgs/development/python-modules/nireports/default.nix

diff --git a/pkgs/development/python-modules/nireports/default.nix b/pkgs/development/python-modules/nireports/default.nix
new file mode 100644
index 000000000000..9a80d61a3bcc
--- /dev/null
+++ b/pkgs/development/python-modules/nireports/default.nix
@@ -0,0 +1,105 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatch-vcs,
+  hatchling,
+  nipreps-versions,
+  acres,
+  lxml,
+  matplotlib,
+  nibabel,
+  nilearn,
+  nipype,
+  numpy,
+  pandas,
+  pybids,
+  pyyaml,
+  seaborn,
+  templateflow,
+  texlive,
+  texlivePackages,
+  ghostscript,
+  pytestCheckHook,
+  pytest-env,
+}: let
+  tex = texlive.combine {inherit (texlive) scheme-small type1cm cm-super dvipng;};
+in
+  buildPythonPackage rec {
+    pname = "nireports";
+    version = "25.3.0";
+    pyproject = true;
+    env.SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
+    src = fetchFromGitHub {
+      owner = "nipreps";
+      repo = "nireports";
+      rev = version;
+      hash = "sha256-HHAKc0CC7GB6kqXQ0yVvK79SIe1PQjySSt69nPomc3s=";
+    };
+
+    build-system = [
+      hatch-vcs
+      hatchling
+      nipreps-versions
+    ];
+
+    dependencies = [
+      acres
+      lxml
+      matplotlib
+      nibabel
+      nilearn
+      nipype
+      numpy
+      pandas
+      pybids
+      pyyaml
+      seaborn
+      templateflow
+      tex
+      ghostscript
+    ];
+
+    nativeCheckInputs = [
+      pytestCheckHook
+      pytest-env
+      tex
+      ghostscript
+    ];
+
+    preCheck = ''
+      export MPLCONFIGDIR=$(mktemp -d)
+      export TEMPLATEFLOW_HOME=$(mktemp -d)
+      export HOME=$(mktemp -d)
+    '';
+
+    disabledTests = [
+      # require network access to templateflow S3
+      "test_ROIsPlot"
+      "test_ROIsPlot2"
+      "test_SimpleShowMaskRPT"
+      "test_BrainExtractionRPT"
+      "test_compression"
+      "test_cifti_surfaces_plot"
+      "test_mriqc_plot_mosaic"
+      "test_mriqc_plot_mosaic_1"
+      "test_mriqc_plot_mosaic_2"
+      "test_plot_dist"
+    ];
+
+    # this is needed otherwise pytest expects pytest-cov
+    pytestFlagsArray = [
+      "--override-ini=addopts="
+    ];
+
+    pythonImportsCheck = ["nireports"];
+
+    meta = {
+      description = "NiPreps' Reporting and Visualization system - report templates and reportlets";
+      homepage = "https://github.com/nipreps/nireports";
+      changelog = "https://github.com/nipreps/nireports/blob/${version}/CHANGES.rst";
+      license = lib.licenses.asl20;
+      maintainers = with lib.maintainers; [ dinga92 ];
+    };
+  }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9d4502297be8..be371289a41b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11096,6 +11096,8 @@ self: super: with self; {
 
   nipype = callPackage ../development/python-modules/nipype { inherit (pkgs) which; };
 
+  nireports = callPackage ../development/python-modules/nireports { };
+
   niquests = callPackage ../development/python-modules/niquests { };
 
   nitime = callPackage ../development/python-modules/nitime { };
