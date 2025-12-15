From: "daspk04" <dpratyush.k@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.category-encoders: init at 2.9.0
Date: Mon, 15 Dec 2025 10:10:12 +0000
Message-ID: <470980.patch.cb802018626a@nixpkgs.nixlore.dev>
In-Reply-To: <470980@nixpkgs.nixlore.dev>
References: <470980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470980/commits/cb802018626a61c32e046becbf4f1dcaff75fda9
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../category-encoders/default.nix             | 64 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/python-modules/category-encoders/default.nix

diff --git a/pkgs/development/python-modules/category-encoders/default.nix b/pkgs/development/python-modules/category-encoders/default.nix
new file mode 100644
index 000000000000..75de0a2cc65a
--- /dev/null
+++ b/pkgs/development/python-modules/category-encoders/default.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  poetry-core,
+  setuptools,
+
+  # dependencies
+  importlib-resources,
+  numpy,
+  pandas,
+  patsy,
+  scikit-learn,
+  scipy,
+  statsmodels,
+
+  # test
+  pytestCheckHook,
+}:
+buildPythonPackage rec {
+  pname = "category-encoders";
+  version = "2.9.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "scikit-learn-contrib";
+    repo = "category_encoders";
+    tag = version;
+    hash = "sha256-OcQCEWxqH6b9adQk64fdnqFl5CGLb9Yyd7bSxSaGTvg=";
+  };
+
+  build-system = [
+    poetry-core
+    setuptools
+  ];
+
+  dependencies = [
+    importlib-resources
+    numpy
+    pandas
+    patsy
+    scikit-learn
+    scipy
+    statsmodels
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "category_encoders"
+  ];
+
+  meta = {
+    description = "Library for sklearn compatible categorical variable encoders";
+    homepage = "https://github.com/scikit-learn-contrib/category_encoders";
+    changelog = "https://github.com/scikit-learn-contrib/category_encoders/releases/tag/${src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ daspk04 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 434a4fc41ee5..65ca2f7f1b4f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2447,6 +2447,8 @@ self: super: with self; {
 
   categorical-distance = callPackage ../development/python-modules/categorical-distance { };
 
+  category-encoders = callPackage ../development/python-modules/category-encoders { };
+
   catkin-pkg = callPackage ../development/python-modules/catkin-pkg { };
 
   catppuccin = callPackage ../development/python-modules/catppuccin { };
