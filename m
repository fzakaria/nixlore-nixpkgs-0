From: =?utf-8?q?Ruben_B=C3=B8rseth?= <rubbr@sundhedsdata.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.biocommons-seqrepo: init at 0.6.11
Date: Thu, 17 Sep 2026 13:49:12 +0000
Message-ID: <564215.patch.382bad066b1c@nixpkgs.nixlore.dev>
In-Reply-To: <564215@nixpkgs.nixlore.dev>
References: <564215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564215/commits/382bad066b1c7c78c0617ae988029045888962c0
X-GitHub-Login: rub-br
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../biocommons-seqrepo/default.nix            | 81 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 83 insertions(+)
 create mode 100644 pkgs/development/python-modules/biocommons-seqrepo/default.nix

diff --git a/pkgs/development/python-modules/biocommons-seqrepo/default.nix b/pkgs/development/python-modules/biocommons-seqrepo/default.nix
new file mode 100644
index 000000000000..9a33cde44fb8
--- /dev/null
+++ b/pkgs/development/python-modules/biocommons-seqrepo/default.nix
@@ -0,0 +1,81 @@
+{
+  fetchFromGitHub,
+  setuptools-scm,
+  bioutils,
+  buildPythonPackage,
+  setuptools,
+  cython,
+  pysam,
+  tqdm,
+  requests,
+  coloredlogs,
+  six,
+  typing-extensions,
+  yoyo-migrations,
+  pytestCheckHook,
+  pytest-cov-stub,
+  vcrpy,
+  htslib,
+  lib,
+  ipython,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "biocommons.seqrepo";
+  version = "0.6.11";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "biocommons";
+    repo = "biocommons.seqrepo";
+    tag = finalAttrs.version;
+    hash = "sha256-JQHKBojoXbVl74JP6xfe7p/CDhf1KzWo066R7Hy6K6Q=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"setuptools ~= 69.0"' '"setuptools >= 69.0"' \
+      --replace-fail '"setuptools_scm[toml] ~= 8.0"' '"setuptools_scm[toml]"'
+  '';
+
+  build-system = [
+    setuptools
+    setuptools-scm
+    cython
+  ];
+
+  dependencies = [
+    bioutils
+    pysam
+    tqdm
+    requests
+    coloredlogs
+    six
+    typing-extensions
+    yoyo-migrations
+    ipython
+  ];
+
+  pythonRelaxDeps = [
+    "ipython"
+  ];
+
+  nativeBuildInputs = [
+    htslib
+  ];
+
+  pythonCheckImports = [ "biocommons.seqrepo" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+    vcrpy
+  ];
+
+  meta = {
+    changelog = "https://github.com/biocommons/biocommons.seqrepo/releases/tag/${finalAttrs.src.tag}";
+    description = "Python package for storing and reading a local collection of biological sequences";
+    homepage = "https://biocommons.org/en/latest/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ rub-br ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c9b34dae00b3..aa9bd083d549 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2433,6 +2433,8 @@ self: super: with self; {
 
   biocframe = callPackage ../development/python-modules/biocframe { };
 
+  biocommons-seqrepo = callPackage ../development/python-modules/biocommons-seqrepo { };
+
   biocutils = callPackage ../development/python-modules/biocutils { };
 
   biom-format = callPackage ../development/python-modules/biom-format { };
