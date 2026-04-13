From: "Richard Dinga" <dinga92@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python-packages.nix: fix formatting + alphabetical order
Date: Mon, 13 Apr 2026 14:00:27 +0000
Message-ID: <509584.patch.f664e07d0f59@nixpkgs.nixlore.dev>
In-Reply-To: <509584@nixpkgs.nixlore.dev>
References: <509584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509584/commits/f664e07d0f59885b840055f96b944046f1d62d9e
X-GitHub-Login: dinga92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nireports/default.nix      | 150 +++++++++---------
 pkgs/top-level/python-packages.nix            |   4 +-
 2 files changed, 81 insertions(+), 73 deletions(-)

diff --git a/pkgs/development/python-modules/nireports/default.nix b/pkgs/development/python-modules/nireports/default.nix
index 9a80d61a3bcc..2d542e48f886 100644
--- a/pkgs/development/python-modules/nireports/default.nix
+++ b/pkgs/development/python-modules/nireports/default.nix
@@ -22,84 +22,92 @@
   ghostscript,
   pytestCheckHook,
   pytest-env,
-}: let
-  tex = texlive.combine {inherit (texlive) scheme-small type1cm cm-super dvipng;};
+}:
+let
+  tex = texlive.combine {
+    inherit (texlive)
+      scheme-small
+      type1cm
+      cm-super
+      dvipng
+      ;
+  };
 in
-  buildPythonPackage rec {
-    pname = "nireports";
-    version = "25.3.0";
-    pyproject = true;
-    env.SETUPTOOLS_SCM_PRETEND_VERSION = version;
+buildPythonPackage rec {
+  pname = "nireports";
+  version = "25.3.0";
+  pyproject = true;
+  env.SETUPTOOLS_SCM_PRETEND_VERSION = version;
 
-    src = fetchFromGitHub {
-      owner = "nipreps";
-      repo = "nireports";
-      rev = version;
-      hash = "sha256-HHAKc0CC7GB6kqXQ0yVvK79SIe1PQjySSt69nPomc3s=";
-    };
+  src = fetchFromGitHub {
+    owner = "nipreps";
+    repo = "nireports";
+    rev = version;
+    hash = "sha256-HHAKc0CC7GB6kqXQ0yVvK79SIe1PQjySSt69nPomc3s=";
+  };
 
-    build-system = [
-      hatch-vcs
-      hatchling
-      nipreps-versions
-    ];
+  build-system = [
+    hatch-vcs
+    hatchling
+    nipreps-versions
+  ];
 
-    dependencies = [
-      acres
-      lxml
-      matplotlib
-      nibabel
-      nilearn
-      nipype
-      numpy
-      pandas
-      pybids
-      pyyaml
-      seaborn
-      templateflow
-      tex
-      ghostscript
-    ];
+  dependencies = [
+    acres
+    lxml
+    matplotlib
+    nibabel
+    nilearn
+    nipype
+    numpy
+    pandas
+    pybids
+    pyyaml
+    seaborn
+    templateflow
+    tex
+    ghostscript
+  ];
 
-    nativeCheckInputs = [
-      pytestCheckHook
-      pytest-env
-      tex
-      ghostscript
-    ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-env
+    tex
+    ghostscript
+  ];
 
-    preCheck = ''
-      export MPLCONFIGDIR=$(mktemp -d)
-      export TEMPLATEFLOW_HOME=$(mktemp -d)
-      export HOME=$(mktemp -d)
-    '';
+  preCheck = ''
+    export MPLCONFIGDIR=$(mktemp -d)
+    export TEMPLATEFLOW_HOME=$(mktemp -d)
+    export HOME=$(mktemp -d)
+  '';
 
-    disabledTests = [
-      # require network access to templateflow S3
-      "test_ROIsPlot"
-      "test_ROIsPlot2"
-      "test_SimpleShowMaskRPT"
-      "test_BrainExtractionRPT"
-      "test_compression"
-      "test_cifti_surfaces_plot"
-      "test_mriqc_plot_mosaic"
-      "test_mriqc_plot_mosaic_1"
-      "test_mriqc_plot_mosaic_2"
-      "test_plot_dist"
-    ];
+  disabledTests = [
+    # require network access to templateflow S3
+    "test_ROIsPlot"
+    "test_ROIsPlot2"
+    "test_SimpleShowMaskRPT"
+    "test_BrainExtractionRPT"
+    "test_compression"
+    "test_cifti_surfaces_plot"
+    "test_mriqc_plot_mosaic"
+    "test_mriqc_plot_mosaic_1"
+    "test_mriqc_plot_mosaic_2"
+    "test_plot_dist"
+  ];
 
-    # this is needed otherwise pytest expects pytest-cov
-    pytestFlagsArray = [
-      "--override-ini=addopts="
-    ];
+  # this is needed otherwise pytest expects pytest-cov
+  pytestFlagsArray = [
+    "--override-ini=addopts="
+  ];
 
-    pythonImportsCheck = ["nireports"];
+  pythonImportsCheck = [ "nireports" ];
 
-    meta = {
-      description = "NiPreps' Reporting and Visualization system - report templates and reportlets";
-      homepage = "https://github.com/nipreps/nireports";
-      changelog = "https://github.com/nipreps/nireports/blob/${version}/CHANGES.rst";
-      license = lib.licenses.asl20;
-      maintainers = with lib.maintainers; [ dinga92 ];
-    };
-  }
+  meta = {
+    description = "NiPreps' Reporting and Visualization system - report templates and reportlets";
+    homepage = "https://github.com/nipreps/nireports";
+    changelog = "https://github.com/nipreps/nireports/blob/${version}/CHANGES.rst";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ dinga92 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index be371289a41b..5e497f51d245 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11096,10 +11096,10 @@ self: super: with self; {
 
   nipype = callPackage ../development/python-modules/nipype { inherit (pkgs) which; };
 
-  nireports = callPackage ../development/python-modules/nireports { };
-
   niquests = callPackage ../development/python-modules/niquests { };
 
+  nireports = callPackage ../development/python-modules/nireports { };
+
   nitime = callPackage ../development/python-modules/nitime { };
 
   nitransforms = callPackage ../development/python-modules/nitransforms { };
