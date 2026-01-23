From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/28] python3Packages.acquire: migrate to by-name
Date: Fri, 23 Jan 2026 01:28:36 +0000
Message-ID: <482889.patch.603a0a870ae8@nixpkgs.nixlore.dev>
In-Reply-To: <482889@nixpkgs.nixlore.dev>
References: <482889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482889/commits/603a0a870ae8b61676855aa23913a91462151b35
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/acquire/package.nix           |  4 ++
 pkgs/by-name/ac/acquire/unwrapped.nix         | 72 +++++++++++++++++++
 .../python-modules/acquire/default.nix        | 72 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 77 insertions(+), 75 deletions(-)
 create mode 100644 pkgs/by-name/ac/acquire/package.nix
 create mode 100644 pkgs/by-name/ac/acquire/unwrapped.nix
 delete mode 100644 pkgs/development/python-modules/acquire/default.nix

diff --git a/pkgs/by-name/ac/acquire/package.nix b/pkgs/by-name/ac/acquire/package.nix
new file mode 100644
index 000000000000..04dbb74ba59d
--- /dev/null
+++ b/pkgs/by-name/ac/acquire/package.nix
@@ -0,0 +1,4 @@
+{
+  python3Packages,
+}:
+python3Packages.toPythonApplication python3Packages.acquire
diff --git a/pkgs/by-name/ac/acquire/unwrapped.nix b/pkgs/by-name/ac/acquire/unwrapped.nix
new file mode 100644
index 000000000000..bfd005e9a55d
--- /dev/null
+++ b/pkgs/by-name/ac/acquire/unwrapped.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  buildPythonPackage,
+  defusedxml,
+  dissect-cstruct,
+  dissect-target,
+  fetchFromGitHub,
+  minio,
+  pycryptodome,
+  pytestCheckHook,
+  requests,
+  requests-toolbelt,
+  rich,
+  setuptools,
+  setuptools-scm,
+}:
+
+buildPythonPackage rec {
+  pname = "acquire";
+  version = "3.21";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "fox-it";
+    repo = "acquire";
+    tag = version;
+    hash = "sha256-CVwPMMQFGqvyxm5tK7JMEX8/dgiF25wwRNaLNfLLWto=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    defusedxml
+    dissect-cstruct
+    dissect-target
+  ];
+
+  optional-dependencies = {
+    full = [
+      dissect-target
+      minio
+      pycryptodome
+      requests
+      requests-toolbelt
+      rich
+    ]
+    ++ dissect-target.optional-dependencies.full;
+  };
+
+  nativeCheckInputs = [ pytestCheckHook ] ++ optional-dependencies.full;
+
+  disabledTests = [
+    "output_encrypt"
+    "test_collector_collect_glob"
+    "test_collector_collect_path_with_dir"
+    "test_misc_osx"
+    "test_misc_unix"
+  ];
+
+  pythonImportsCheck = [ "acquire" ];
+
+  meta = {
+    description = "Tool to quickly gather forensic artifacts from disk images or a live system";
+    homepage = "https://github.com/fox-it/acquire";
+    changelog = "https://github.com/fox-it/acquire/releases/tag/${src.tag}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/development/python-modules/acquire/default.nix b/pkgs/development/python-modules/acquire/default.nix
deleted file mode 100644
index bfd005e9a55d..000000000000
--- a/pkgs/development/python-modules/acquire/default.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  defusedxml,
-  dissect-cstruct,
-  dissect-target,
-  fetchFromGitHub,
-  minio,
-  pycryptodome,
-  pytestCheckHook,
-  requests,
-  requests-toolbelt,
-  rich,
-  setuptools,
-  setuptools-scm,
-}:
-
-buildPythonPackage rec {
-  pname = "acquire";
-  version = "3.21";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "fox-it";
-    repo = "acquire";
-    tag = version;
-    hash = "sha256-CVwPMMQFGqvyxm5tK7JMEX8/dgiF25wwRNaLNfLLWto=";
-  };
-
-  build-system = [
-    setuptools
-    setuptools-scm
-  ];
-
-  dependencies = [
-    defusedxml
-    dissect-cstruct
-    dissect-target
-  ];
-
-  optional-dependencies = {
-    full = [
-      dissect-target
-      minio
-      pycryptodome
-      requests
-      requests-toolbelt
-      rich
-    ]
-    ++ dissect-target.optional-dependencies.full;
-  };
-
-  nativeCheckInputs = [ pytestCheckHook ] ++ optional-dependencies.full;
-
-  disabledTests = [
-    "output_encrypt"
-    "test_collector_collect_glob"
-    "test_collector_collect_path_with_dir"
-    "test_misc_osx"
-    "test_misc_unix"
-  ];
-
-  pythonImportsCheck = [ "acquire" ];
-
-  meta = {
-    description = "Tool to quickly gather forensic artifacts from disk images or a live system";
-    homepage = "https://github.com/fox-it/acquire";
-    changelog = "https://github.com/fox-it/acquire/releases/tag/${src.tag}";
-    license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4e68b19ffe42..fe27fbb01918 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -973,8 +973,6 @@ with pkgs;
 
   _7zz-rar = _7zz.override { enableUnfree = true; };
 
-  acquire = with python3Packages; toPythonApplication acquire;
-
   actdiag = with python3.pkgs; toPythonApplication actdiag;
 
   opnplug = adlplug.override { type = "OPN"; };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d4a2127430e3..7233c869f65a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -55,7 +55,7 @@ self: super: with self; {
 
   acme-tiny = callPackage ../development/python-modules/acme-tiny { };
 
-  acquire = callPackage ../development/python-modules/acquire { };
+  acquire = callPackage ../by-name/ac/acquire/unwrapped.nix { };
 
   acres = callPackage ../development/python-modules/acres { };
 
