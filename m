From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.dnaio: init at 1.2.4
Date: Thu, 20 Nov 2025 21:06:22 +0000
Message-ID: <463556.patch.7da20060230d@nixpkgs.nixlore.dev>
In-Reply-To: <463556@nixpkgs.nixlore.dev>
References: <463556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463556/commits/7da20060230d056e7d47aaae8b69c682233da396
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dnaio/default.nix          | 63 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/python-modules/dnaio/default.nix

diff --git a/pkgs/development/python-modules/dnaio/default.nix b/pkgs/development/python-modules/dnaio/default.nix
new file mode 100644
index 000000000000..0a10885f49ac
--- /dev/null
+++ b/pkgs/development/python-modules/dnaio/default.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+  setuptools-scm,
+  cython,
+
+  # deps
+  xopen,
+
+  # tests
+  pytestCheckHook,
+
+  # update
+  nix-update-script,
+}:
+
+buildPythonPackage rec {
+  pname = "dnaio";
+  version = "1.2.4";
+  pyproject = true;
+  build-system = [
+    setuptools
+    setuptools-scm
+    cython
+  ];
+
+  src = fetchFromGitHub {
+    owner = "marcelm";
+    repo = "dnaio";
+    tag = "v${version}";
+    hash = "sha256-YNf4/hvwSkKqQA12+em62DyaUNK7ftOOIlOKwmCwRpU=";
+  };
+
+  dependencies = [ xopen ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  disabledTestPaths = [ ];
+
+  pythonImportsCheck = [ "dnaio" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Read and write FASTA and FASTQ files efficiently";
+    longDescription = ''
+      Python 3 library for very efficient parsing and writing of FASTQ, FASTA
+      and parsing uBAM files. This allows reading ONT files from the dorado
+      basecaller directly
+    '';
+    homepage = "https://dnaio.readthedocs.io";
+    downloadPage = "https://github.com/marcelm/dnaio/tags";
+    changelog = "https://github.com/marcelm/dnaio/blob/main/CHANGES.rst";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.kupac ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 98048c78aa38..e5468db3362f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4521,6 +4521,8 @@ self: super: with self; {
 
   dnachisel = callPackage ../development/python-modules/dnachisel { };
 
+  dnaio = callPackage ../development/python-modules/dnaio { };
+
   dncil = callPackage ../development/python-modules/dncil { };
 
   dnf-plugins-core = callPackage ../development/python-modules/dnf-plugins-core { };
