From: "Wu, Zhenyu" <wuzhenyu@ustc.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyrime: init at 0.2.2
Date: Thu, 22 Jan 2026 07:59:21 +0000
Message-ID: <482592.patch.6418868074cf@nixpkgs.nixlore.dev>
In-Reply-To: <482592@nixpkgs.nixlore.dev>
References: <482592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482592/commits/6418868074cfce30a12461ac67907dbb09d2a670
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyrime/default.nix         | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyrime/default.nix

diff --git a/pkgs/development/python-modules/pyrime/default.nix b/pkgs/development/python-modules/pyrime/default.nix
new file mode 100644
index 000000000000..5116d6ac64b6
--- /dev/null
+++ b/pkgs/development/python-modules/pyrime/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  cython,
+  fetchFromGitHub,
+  librime,
+  autopxd2,
+  meson-python,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pyrime";
+  version = "0.2.3";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "rimeinn";
+    repo = finalAttrs.pname;
+    tag = finalAttrs.version;
+    hash = "sha256-M5BEMvaWmTCh+DE2LrW5WqiOCXqMy2MlvAdCmK+GJ+w=";
+  };
+
+  build-system = [
+    cython
+    autopxd2
+    meson-python
+  ];
+
+  buildInputs = [
+    librime
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "pyrime" ];
+
+  meta = {
+    description = "rime for python";
+    homepage = "https://pyrime.readthedocs.io/";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ Freed-Wu ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 13735ac2daf2..13d268ab852e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14502,6 +14502,8 @@ self: super: with self; {
 
   pyric = callPackage ../development/python-modules/pyric { };
 
+  pyrime = callPackage ../development/python-modules/pyrime { };
+
   pyring-buffer = callPackage ../development/python-modules/pyring-buffer { };
 
   pyrisco = callPackage ../development/python-modules/pyrisco { };
