From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.pyseq-align: init at v1.0.2
Date: Thu, 28 Aug 2025 20:15:31 +0000
Message-ID: <438016.patch.799ffd88780a@nixpkgs.nixlore.dev>
In-Reply-To: <438016@nixpkgs.nixlore.dev>
References: <438016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438016/commits/799ffd88780a850d909ff75a28b6fff6eead2413
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyseq-align/default.nix    | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyseq-align/default.nix

diff --git a/pkgs/development/python-modules/pyseq-align/default.nix b/pkgs/development/python-modules/pyseq-align/default.nix
new file mode 100644
index 000000000000..33ace70fbc8c
--- /dev/null
+++ b/pkgs/development/python-modules/pyseq-align/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  cython,
+  libdeflate,
+  setuptools,
+  pytestCheckHook,
+  nix-update-script,
+}:
+
+buildPythonPackage rec {
+  pname = "pyseq-align";
+  version = "1.0.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Lioscro";
+    repo = "pyseq-align";
+    tag = "v${version}";
+    fetchSubmodules = true;
+    hash = "sha256-r7d/HmN3JPQgQiRzRJMFdSGspGWDvmnEM7EPPt1ecbQ=";
+  };
+
+  build-system = [
+    cython
+    setuptools
+  ];
+
+  pythonImportsCheck = "pyseq_align";
+
+  preCheck = ''
+    rm pyseq_align/__init__.py
+  '';
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Python interface for the seq-align C library";
+    longDescription = ''
+      Seq-align is an implementations of optimal local (Smith-Waterman) and
+      global (Needleman-Wunsch) alignment algorithms. pyseq-align wraps these,
+      which enables efficient bioinformatics sequence alignment in Python.
+    '';
+    downloadPage = "https://github.com/Lioscro/pyseq-align";
+    homepage = "https://pysam.readthedocs.io";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.kupac ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d08f34e023de..fa3f5683d8f8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14909,6 +14909,8 @@ self: super: with self; {
 
   pysenz = callPackage ../development/python-modules/pysenz { };
 
+  pyseq-align = callPackage ../development/python-modules/pyseq-align { };
+
   pysequoia = callPackage ../development/python-modules/pysequoia { };
 
   pyserial = callPackage ../development/python-modules/pyserial { };
