From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.ngs-tools: init at 1.8.6
Date: Thu, 28 Aug 2025 20:15:32 +0000
Message-ID: <438016.patch.05f4f5c0a91c@nixpkgs.nixlore.dev>
In-Reply-To: <438016@nixpkgs.nixlore.dev>
References: <438016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438016/commits/05f4f5c0a91c6bc637099563abfff522435bce5d
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ngs-tools/default.nix      | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/ngs-tools/default.nix

diff --git a/pkgs/development/python-modules/ngs-tools/default.nix b/pkgs/development/python-modules/ngs-tools/default.nix
new file mode 100644
index 000000000000..d802ed425237
--- /dev/null
+++ b/pkgs/development/python-modules/ngs-tools/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+  joblib,
+  numba,
+  numpy,
+  pysam,
+  shortuuid,
+  tqdm,
+  typing-extensions,
+  pyseq-align,
+  nix-update-script,
+}:
+
+buildPythonPackage rec {
+  pname = "ngs-tools";
+  version = "1.8.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    repo = "ngs-tools";
+    owner = "Lioscro";
+    tag = "v${version}";
+    hash = "sha256-w0BQtLcoBvoIzfwRG1YWgviFrQAj1w8Katx5SSrqbps=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  pythonImportsCheck = "ngs_tools";
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  dependencies = [
+    joblib
+    numba
+    numpy
+    pysam
+    shortuuid
+    tqdm
+    typing-extensions
+    pyseq-align
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Reusable tools for working with next-generation sequencing (NGS) data";
+    downloadPage = "https://github.com/Lioscro/ngs-tools";
+    homepage = "https://ngs-tools.readthedocs.io";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.kupac ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fa3f5683d8f8..04a499dfc8d6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11022,6 +11022,8 @@ self: super: with self; {
 
   nglview = callPackage ../development/python-modules/nglview { };
 
+  ngs-tools = callPackage ../development/python-modules/ngs-tools { };
+
   nh3 = callPackage ../development/python-modules/nh3 { };
 
   nhc = callPackage ../development/python-modules/nhc { };
