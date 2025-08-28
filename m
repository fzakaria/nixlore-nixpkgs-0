From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] kb-python: init at 0.30.0
Date: Thu, 28 Aug 2025 20:15:33 +0000
Message-ID: <438016.patch.6d1408124701@nixpkgs.nixlore.dev>
In-Reply-To: <438016@nixpkgs.nixlore.dev>
References: <438016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438016/commits/6d14081247015eb18c2f780d9ce94a0ed958053b
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add ngs-tools homepage

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/kb/kb-python/package.nix | 85 +++++++++++++++++++++++++++
 1 file changed, 85 insertions(+)
 create mode 100644 pkgs/by-name/kb/kb-python/package.nix

diff --git a/pkgs/by-name/kb/kb-python/package.nix b/pkgs/by-name/kb/kb-python/package.nix
new file mode 100644
index 000000000000..f60c6d21bdca
--- /dev/null
+++ b/pkgs/by-name/kb/kb-python/package.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  kallisto,
+  bustools,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "kb-python";
+  version = "0.30.1";
+  pyproject = true;
+  build-system = [
+    python3Packages.setuptools
+  ];
+
+  src = fetchFromGitHub {
+    repo = "kb_python";
+    owner = "pachterlab";
+    tag = "v${version}";
+    hash = "sha256-06SlYA4ArJ1qLxGOShVS00psP0mFRVmkhVUSm/2BF4k=";
+  };
+
+  postPatch = ''
+    substituteInPlace kb_python/config.py \
+      --replace-fail "BUSTOOLS_PATH =" "BUSTOOLS_PATH = \"${lib.getExe bustools}\" #" \
+      --replace-fail "KALLISTO_PATH =" "KALLISTO_PATH = \"${lib.getExe kallisto}\" #"
+
+    # Fix test (typo?)
+    substituteInPlace tests/dry/test_utils.py \
+      --replace-fail "assertEquals" "assertEqual"
+  '';
+
+  dependencies = with python3Packages; [
+    anndata
+    h5py
+    jinja2
+    loompy
+    nbconvert
+    nbformat
+    ngs-tools
+    numpy
+    pandas
+    plotly
+    requests
+    scanpy
+    scikit-learn
+    typing-extensions
+    biopython
+  ];
+
+  pythonImportsCheck = "kb_python";
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+    pytest-cov
+  ];
+
+  disabledTests = [
+    # Fail because we use kallisto/bustools from nix
+    "test_set_bustools_binary_path"
+    "test_set_bustools_binary_path_in_path"
+    "test_set_kallisto_binary_path"
+    "test_set_kallisto_binary_path_in_path"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Wrapper for kallisto and bustools, used for single-cell RNA-seq pre-processing";
+    longDescription = ''
+      Kallisto | bustools is a workflow for pre-processing
+      single-cell RNA-seq data. Pre-processing single-cell RNA-seq involves: (1)
+      association of reads with their cells of origin, (2) collapsing of reads
+      according to unique molecular identifiers (UMIs), and (3) generation of
+      gene or feature counts from the reads to generate a cell x gene matrix
+    '';
+    mainProgram = "kb";
+    downloadPage = "https://github.com/pachterlab/kb_python";
+    homepage = "https://www.kallistobus.tools";
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.kupac ];
+  };
+}
