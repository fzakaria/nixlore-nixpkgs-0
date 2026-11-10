From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jaraco-path: unbreak on darwin
Date: Tue, 10 Nov 2026 07:02:32 +0000
Message-ID: <585954.patch.87561edd2f75@nixpkgs.nixlore.dev>
In-Reply-To: <585954@nixpkgs.nixlore.dev>
References: <585954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585954/commits/87561edd2f75a09ceeed98af5b4e20d85775303d
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was marked broken before pyobjc-core and pyobjc-framework-Cocoa were
packaged.
---
 .../darwin-pyobjc-framework-Cocoa.patch        | 13 +++++++++++++
 .../python-modules/jaraco-path/default.nix     | 18 +++++++++++++++++-
 2 files changed, 30 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/jaraco-path/darwin-pyobjc-framework-Cocoa.patch

diff --git a/pkgs/development/python-modules/jaraco-path/darwin-pyobjc-framework-Cocoa.patch b/pkgs/development/python-modules/jaraco-path/darwin-pyobjc-framework-Cocoa.patch
new file mode 100644
index 000000000000..841cf16c9bfd
--- /dev/null
+++ b/pkgs/development/python-modules/jaraco-path/darwin-pyobjc-framework-Cocoa.patch
@@ -0,0 +1,13 @@
+diff --git a/pyproject.toml b/pyproject.toml
+index f1fa5fb..6122acf 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -18,7 +18,7 @@ classifiers = [
+ ]
+ requires-python = ">=3.8"
+ dependencies = [
+-	'pyobjc; platform_system == "Darwin" and platform_python_implementation != "PyPy"',
++	'pyobjc-framework-Cocoa; platform_system == "Darwin" and platform_python_implementation != "PyPy"',
+ ]
+ dynamic = ["version"]
+ 
diff --git a/pkgs/development/python-modules/jaraco-path/default.nix b/pkgs/development/python-modules/jaraco-path/default.nix
index 1fdc2213128a..990cead42bab 100644
--- a/pkgs/development/python-modules/jaraco-path/default.nix
+++ b/pkgs/development/python-modules/jaraco-path/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools-scm,
+  pyobjc-framework-Cocoa,
   pytestCheckHook,
   stdenv,
 }:
@@ -23,14 +24,29 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "jaraco.path" ];
 
+  dependencies = lib.optionals stdenv.hostPlatform.isDarwin [
+    pyobjc-framework-Cocoa
+  ];
+
+  # Depend on pyobjc-framework-Cocoa on macOS
+  # https://github.com/jaraco/jaraco.path/pull/10
+  patches = [
+    ./darwin-pyobjc-framework-Cocoa.patch
+  ];
+
   nativeCheckInputs = [ pytestCheckHook ];
 
+  # test_is_hidden_Darwin assumes ~/Library exists and is hidden, which is not
+  # true in the Nix build sandbox.
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    "test_is_hidden_Darwin"
+  ];
+
   meta = {
     changelog = "https://github.com/jaraco/jaraco.path/blob/${src.tag}/NEWS.rst";
     description = "Miscellaneous path functions";
     homepage = "https://github.com/jaraco/jaraco.path";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dotlambda ];
-    broken = stdenv.hostPlatform.isDarwin; # pyobjc is missing
   };
 }
