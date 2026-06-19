From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.py-deprecate: rename to pydeprecate
Date: Fri, 19 Jun 2026 06:42:03 +0000
Message-ID: <533201.patch.d0ab3a9632ea@nixpkgs.nixlore.dev>
In-Reply-To: <533201@nixpkgs.nixlore.dev>
References: <533201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533201/commits/d0ab3a9632eaf619afdba8bf24cc9298ea549fac
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/py-deprecate/default.nix   | 75 -------------------
 .../python-modules/pydeprecate/default.nix    | 75 +++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 4 files changed, 78 insertions(+), 77 deletions(-)
 delete mode 100644 pkgs/development/python-modules/py-deprecate/default.nix
 create mode 100644 pkgs/development/python-modules/pydeprecate/default.nix

diff --git a/pkgs/development/python-modules/py-deprecate/default.nix b/pkgs/development/python-modules/py-deprecate/default.nix
deleted file mode 100644
index 93111eec9b62..000000000000
--- a/pkgs/development/python-modules/py-deprecate/default.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pythonOlder,
-
-  # build-system
-  setuptools,
-
-  # dependencies
-  typing-extensions,
-
-  # optional-dependencies
-  # audit
-  packaging,
-  # cli
-  fire,
-  rich,
-
-  # tests
-  pytest-asyncio,
-  pytestCheckHook,
-  scikit-learn,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "py-deprecate";
-  version = "0.9.0";
-  pyproject = true;
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "Borda";
-    repo = "pyDeprecate";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-M3h5m+MqUYl8902YUqKqPfLpZXF3yQjlXP8f0ehnHds=";
-  };
-
-  build-system = [
-    setuptools
-  ];
-
-  dependencies = lib.optionals (pythonOlder "3.13") [
-    typing-extensions
-  ];
-
-  optional-dependencies = {
-    audit = [
-      packaging
-    ];
-    cli = [
-      fire
-      rich
-    ];
-  };
-
-  pythonImportsCheck = [ "deprecate" ];
-
-  nativeCheckInputs = [
-    pytest-asyncio
-    pytestCheckHook
-    scikit-learn
-    typing-extensions
-  ]
-  ++ finalAttrs.passthru.optional-dependencies.cli;
-
-  meta = {
-    description = "Module for marking deprecated functions or classes and re-routing to the new successors' instance";
-    homepage = "https://borda.github.io/pyDeprecate/";
-    downloadPage = "https://github.com/Borda/pyDeprecate";
-    changelog = "https://github.com/Borda/pyDeprecate/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ SomeoneSerge ];
-  };
-})
diff --git a/pkgs/development/python-modules/pydeprecate/default.nix b/pkgs/development/python-modules/pydeprecate/default.nix
new file mode 100644
index 000000000000..962cb0467a85
--- /dev/null
+++ b/pkgs/development/python-modules/pydeprecate/default.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  typing-extensions,
+
+  # optional-dependencies
+  # audit
+  packaging,
+  # cli
+  fire,
+  rich,
+
+  # tests
+  pytest-asyncio,
+  pytestCheckHook,
+  scikit-learn,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pyDeprecate";
+  version = "0.9.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Borda";
+    repo = "pyDeprecate";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-M3h5m+MqUYl8902YUqKqPfLpZXF3yQjlXP8f0ehnHds=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = lib.optionals (pythonOlder "3.13") [
+    typing-extensions
+  ];
+
+  optional-dependencies = {
+    audit = [
+      packaging
+    ];
+    cli = [
+      fire
+      rich
+    ];
+  };
+
+  pythonImportsCheck = [ "deprecate" ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+    scikit-learn
+    typing-extensions
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.cli;
+
+  meta = {
+    description = "Module for marking deprecated functions or classes and re-routing to the new successors' instance";
+    homepage = "https://borda.github.io/pyDeprecate/";
+    downloadPage = "https://github.com/Borda/pyDeprecate";
+    changelog = "https://github.com/Borda/pyDeprecate/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ SomeoneSerge ];
+  };
+})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 39c48cbcf876..e99e55652476 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -421,6 +421,7 @@ mapAliases {
   push-receiver = throw "push-receiver has been removed since it is unmaintained for 3 years"; # added 2025-05-17
   pushbullet = throw "'pushbullet' has been renamed to/replaced by 'pushbullet-py'"; # Converted to throw 2025-10-29
   Pweave = throw "'Pweave' has been renamed to/replaced by 'pweave'"; # Converted to throw 2025-10-29
+  py-deprecate = throw "'py-deprecate' has been renamed to/replaced by 'pydeprecate'"; # Converted to throw 2026-06-19
   py-eth-sig-utils = throw "py-eth-sig-utils has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-04
   py-scrypt = scrypt; # added 2025-08-07
   py_stringmatching = throw "'py_stringmatching' has been renamed to/replaced by 'py-stringmatching'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d541bce8d91e..5404d40cd969 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13415,8 +13415,6 @@ self: super: with self; {
 
   py-datastruct = callPackage ../development/python-modules/py-datastruct { };
 
-  py-deprecate = callPackage ../development/python-modules/py-deprecate { };
-
   py-desmume = callPackage ../development/python-modules/py-desmume {
     inherit (pkgs) libpcap; # Avoid confusion with python package of the same name
   };
@@ -13914,6 +13912,8 @@ self: super: with self; {
 
   pydenticon = callPackage ../development/python-modules/pydenticon { };
 
+  pydeprecate = callPackage ../development/python-modules/pydeprecate { };
+
   pydeps = callPackage ../development/python-modules/pydeps { inherit (pkgs) graphviz; };
 
   pydes = callPackage ../development/python-modules/pydes { };
