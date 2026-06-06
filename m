From: "Joanes Grandjean" <jo@swissisland.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pingouin: init at 0.6.1
Date: Sat, 06 Jun 2026 12:38:13 +0000
Message-ID: <528779.patch.c67d9af39c06@nixpkgs.nixlore.dev>
In-Reply-To: <528779@nixpkgs.nixlore.dev>
References: <528779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528779/commits/c67d9af39c06e47bd4fe123dc3024afac2098fb2
X-GitHub-Login: grandjeanlab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pingouin/default.nix       | 78 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 80 insertions(+)
 create mode 100644 pkgs/development/python-modules/pingouin/default.nix

diff --git a/pkgs/development/python-modules/pingouin/default.nix b/pkgs/development/python-modules/pingouin/default.nix
new file mode 100644
index 000000000000..1eee74083fac
--- /dev/null
+++ b/pkgs/development/python-modules/pingouin/default.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # test framework
+  pytestCheckHook,
+
+  # dependencies
+  matplotlib,
+  numpy,
+  pandas,
+  pandas-flavor,
+  scikit-learn,
+  scipy,
+  seaborn,
+  statsmodels,
+  tabulate,
+
+  # optional dependencies
+  mpmath,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pingouin";
+  version = "0.6.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "raphaelvallat";
+    repo = "pingouin";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-22nVAw6qbYwumwVJr/ZZD2HSpgD+9onnMe/hULjQHZI=";
+  };
+
+  build-system = [
+    setuptools
+  ];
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
+  passthru.optional-dependencies = {
+    extras = [
+      mpmath
+    ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.extras;
+
+  pythonImportsCheck = [
+    "pingouin"
+  ];
+
+  meta = {
+    description = "Statistical package in Python based on Pandas";
+    homepage = "https://github.com/raphaelvallat/pingouin";
+    changelog = "https://github.com/raphaelvallat/pingouin/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ grandjeanlab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9b6cfca8e30c..fdf2d60b4855 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12712,6 +12712,8 @@ self: super: with self; {
 
   ping3 = callPackage ../development/python-modules/ping3 { };
 
+  pingouin = callPackage ../development/python-modules/pingouin { };
+
   pinocchio = callPackage ../development/python-modules/pinocchio { inherit (pkgs) pinocchio; };
 
   pins = callPackage ../development/python-modules/pins { };
