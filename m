From: "Ho Seok Lee" <hoseoklee99@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.hicmatrix: init at 17.2
Date: Mon, 19 Oct 2026 20:24:54 +0000
Message-ID: <576108.patch.18a0f08074a0@nixpkgs.nixlore.dev>
In-Reply-To: <576108@nixpkgs.nixlore.dev>
References: <576108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576108/commits/18a0f08074a0d2db7ea05031a60c418c65b650ff
X-GitHub-Login: hoseok-lee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/hicmatrix/default.nix      | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/hicmatrix/default.nix

diff --git a/pkgs/development/python-modules/hicmatrix/default.nix b/pkgs/development/python-modules/hicmatrix/default.nix
new file mode 100644
index 000000000000..bed34a0e0048
--- /dev/null
+++ b/pkgs/development/python-modules/hicmatrix/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  cooler,
+  intervaltree,
+  numpy,
+  pandas,
+  scipy,
+  tables,
+
+  # tests
+  pytestCheckHook,
+  six,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "hicmatrix";
+  version = "17.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "deeptools";
+    repo = "HiCMatrix";
+    tag = finalAttrs.version;
+    hash = "sha256-cCp4p7o+mk/kkEILosaN16OYIln6frZxrDKICSaBel4=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    cooler
+    intervaltree
+    numpy
+    pandas
+    scipy
+    tables
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    six
+  ];
+
+  pythonImportsCheck = [ "hicmatrix" ];
+
+  meta = {
+    description = "Helper package which implements HiCMatrix class for HiCExplorer, pyGenomeTracks and scHiCExplorer";
+    homepage = "https://github.com/deeptools/HiCMatrix";
+    changelog = "https://github.com/deeptools/HiCMatrix/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ hoseok-lee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4632122d5fb7..73c9fba8131d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7701,6 +7701,8 @@ self: super: with self; {
 
   hickle = callPackage ../development/python-modules/hickle { };
 
+  hicmatrix = callPackage ../development/python-modules/hicmatrix { };
+
   hid = callPackage ../development/python-modules/hid { inherit (pkgs) hidapi; };
 
   hid-parser = callPackage ../development/python-modules/hid-parser { };
