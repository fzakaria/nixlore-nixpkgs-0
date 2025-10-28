From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pingouin: init at 0.5.5-unstable-2025-08-30
Date: Tue, 28 Oct 2025 20:18:16 +0000
Message-ID: <456567.patch.f52d9c5e344e@nixpkgs.nixlore.dev>
In-Reply-To: <456567@nixpkgs.nixlore.dev>
References: <456567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456567/commits/f52d9c5e344eeb43e0c7ed89cb52564beb4cc42b
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/raphaelvallat/pingouin
---
 .../python-modules/pingouin/default.nix       | 67 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/development/python-modules/pingouin/default.nix

diff --git a/pkgs/development/python-modules/pingouin/default.nix b/pkgs/development/python-modules/pingouin/default.nix
new file mode 100644
index 000000000000..5e6bf03dd87b
--- /dev/null
+++ b/pkgs/development/python-modules/pingouin/default.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  matplotlib,
+  mpmath,
+  numpy,
+  pandas-flavor,
+  pandas,
+  pytest-cov-stub,
+  pytestCheckHook,
+  scikit-learn,
+  scipy,
+  seaborn,
+  setuptools,
+  statsmodels,
+  tabulate,
+}:
+
+buildPythonPackage rec {
+  pname = "pingouin";
+  version = "0.5.5-unstable-2025-08-30";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "raphaelvallat";
+    repo = "pingouin";
+    rev = "c939d2d4e636f7b83e95ab7844b404a0179910c2";
+    hash = "sha256-IJBxO6lOaeyZBpe+HN3rewfzvNWupYdqimKEyZiVyDs=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    matplotlib
+    numpy
+    pandas
+    pandas-flavor
+    scikit-learn
+    scipy
+    seaborn
+    statsmodels
+    tabulate
+  ];
+
+  optional-dependencies = {
+    extras = [ mpmath ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+  ]
+  ++ optional-dependencies.extras;
+
+  pythonImportsCheck = [
+    "pingouin"
+  ];
+
+  meta = {
+    description = "Statistical package in Python based on Pandas";
+    homepage = "https://pingouin-stats.org";
+    changelog = "https://pingouin-stats.org/build/html/changelog.html";
+    license = lib.licenses.gpl3;
+    maintainers = [ lib.maintainers.anthonyroussel ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6a9ca0ec23e2..06a417cf20ba 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11872,6 +11872,8 @@ self: super: with self; {
 
   ping3 = callPackage ../development/python-modules/ping3 { };
 
+  pingouin = callPackage ../development/python-modules/pingouin { };
+
   pinocchio = callPackage ../development/python-modules/pinocchio { inherit (pkgs) pinocchio; };
 
   pins = callPackage ../development/python-modules/pins { };
