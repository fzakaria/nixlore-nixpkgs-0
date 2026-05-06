From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.ament-index-python: init at 1.14.2
Date: Wed, 06 May 2026 22:03:40 +0000
Message-ID: <517456.patch.96c4c19e6638@nixpkgs.nixlore.dev>
In-Reply-To: <517456@nixpkgs.nixlore.dev>
References: <517456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517456/commits/96c4c19e663802f9824cd31117a8b4c20a9263f6
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ament-index-python/default.nix            | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/ament-index-python/default.nix

diff --git a/pkgs/development/python-modules/ament-index-python/default.nix b/pkgs/development/python-modules/ament-index-python/default.nix
new file mode 100644
index 000000000000..c8f613a2ff0f
--- /dev/null
+++ b/pkgs/development/python-modules/ament-index-python/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  setuptools,
+  pytestCheckHook,
+  ament-copyright,
+  ament-flake8,
+  ament-mypy,
+  ament-pep257,
+  ament-xmllint,
+  argcomplete,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "ament-index-python";
+  version = "1.14.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ament";
+    repo = "ament_index";
+    tag = finalAttrs.version;
+    hash = "sha256-1jvzvUMrGEcGbc+B2dZZSNpX/7NOMQUjgnk1m+cePSA=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/ament_index_python";
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  checkInputs = [
+    ament-copyright
+    ament-flake8
+    ament-mypy
+    ament-pep257
+    ament-xmllint
+    argcomplete
+  ];
+
+  # avoid 'Duplicate module named "ament_index_python"'
+  # because ament_index_python/__init__.py + build/lib/ament_index_python/__init__.py
+  preCheck = ''
+    touch build/AMENT_IGNORE
+  '';
+
+  meta = {
+    description = "Python API to access the ament resource index";
+    homepage = "https://github.com/ament/ament_index";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ nim65s ];
+    mainProgram = "ament_index";
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 03a621b44b03..4196161c1efb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1089,6 +1089,8 @@ self: super: with self; {
     }
   );
 
+  ament-index-python = callPackage ../development/python-modules/ament-index-python { };
+
   ament-package = callPackage ../development/python-modules/ament-package { };
 
   amplitude-analytics = callPackage ../development/python-modules/amplitude-analytics { };
