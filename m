From: "Kenji Berthold" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 86/87] nixos/test-driver: make it a python package
Date: Mon, 20 Jul 2026 10:41:09 +0000
Message-ID: <543801.patch.6915970a01a3@nixpkgs.nixlore.dev>
In-Reply-To: <543801@nixpkgs.nixlore.dev>
References: <543801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543801/commits/6915970a01a35b5f5e68cfa9b85306b1ffea908a
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make the NixOS test-driver a python package and configure its
dependencies in `pyproject.toml`.

This is part of exposing it as a python library.
---
 nixos/lib/test-driver/default.nix             | 30 ++++++++++++-------
 nixos/lib/test-driver/src/pyproject.toml      | 11 +++++++
 .../test-driver/src/test_driver/__init__.py   |  5 ++--
 nixos/lib/testing/driver.nix                  |  1 +
 4 files changed, 35 insertions(+), 12 deletions(-)

diff --git a/nixos/lib/test-driver/default.nix b/nixos/lib/test-driver/default.nix
index efc7d8fa9a85..001d31e7f90e 100644
--- a/nixos/lib/test-driver/default.nix
+++ b/nixos/lib/test-driver/default.nix
@@ -11,6 +11,7 @@
   ptpython,
   pydantic,
   python,
+  pythonOlder,
   ovmfvartool,
   remote-pdb,
   ruff,
@@ -28,6 +29,7 @@
 
   enableNspawn ? false,
   enableOCR ? false,
+  enableRuntimeDeps ? true,
   extraPythonPackages ? (_: [ ]),
 }:
 
@@ -36,6 +38,8 @@ buildPythonApplication {
   version = "1.1";
   pyproject = true;
 
+  disabled = pythonOlder "3.13";
+
   src = ./src;
 
   build-system = [
@@ -44,25 +48,31 @@ buildPythonApplication {
 
   dependencies = [
     colorama
-    ipython
     junit-xml
-    ptpython
     pydantic
     ovmfvartool
     remote-pdb
   ]
+  ++ lib.optionals enableRuntimeDeps [
+    ipython
+    ptpython
+  ]
   ++ extraPythonPackages python.pkgs;
 
   propagatedBuildInputs = [
     coreutils
-    netpbm
-    socat
-    util-linux
-    vde2
-  ]
-  ++ lib.optionals stdenv.isLinux [
-    vhost-device-vsock
   ]
+  ++ lib.optionals enableRuntimeDeps (
+    [
+      netpbm
+      socat
+      util-linux
+      vde2
+    ]
+    ++ lib.optionals stdenv.isLinux [
+      vhost-device-vsock
+    ]
+  )
   ++ lib.optionals enableNspawn [
     systemd
   ]
@@ -74,7 +84,7 @@ buildPythonApplication {
   # containers test requires extra nix features that are not available in ofborg.
   passthru.tests = removeAttrs nixosTests.nixos-test-driver [ "containers" ];
 
-  doCheck = true;
+  doCheck = enableRuntimeDeps;
 
   nativeCheckInputs = [
     ruff
diff --git a/nixos/lib/test-driver/src/pyproject.toml b/nixos/lib/test-driver/src/pyproject.toml
index 5dc422479adf..2230b8924ba6 100644
--- a/nixos/lib/test-driver/src/pyproject.toml
+++ b/nixos/lib/test-driver/src/pyproject.toml
@@ -5,6 +5,17 @@ build-backend = "setuptools.build_meta"
 [project]
 name = "nixos-test-driver"
 version = "0.0.0"
+requires-python = ">=3.13"
+dependencies = [
+  "colorama",
+  "junit-xml",
+  "ovmfvartool",
+  "pydantic",
+  "remote-pdb",
+]
+
+[project.optional-dependencies]
+interactive = ["ipython", "ptpython"]
 
 [project.scripts]
 nixos-test-driver = "test_driver:main"
diff --git a/nixos/lib/test-driver/src/test_driver/__init__.py b/nixos/lib/test-driver/src/test_driver/__init__.py
index 774f3afdf49e..39281b4451e3 100644
--- a/nixos/lib/test-driver/src/test_driver/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/__init__.py
@@ -5,8 +5,6 @@ import time
 import warnings
 from pathlib import Path
 
-import ptpython.ipython
-import ptpython.repl
 from colorama import Fore, Style
 
 from test_driver.debug import Debug, DebugAbstract, DebugNop
@@ -173,6 +171,9 @@ def main() -> None:
         if driver.config.enable_ssh_backdoor:
             driver.dump_machine_ssh()
         if args.interactive:
+            import ptpython.ipython
+            import ptpython.repl
+
             history_dir = os.getcwd()
             history_path = os.path.join(history_dir, ".nixos-test-history")
             ptpython.repl.enable_deprecation_warnings()
diff --git a/nixos/lib/testing/driver.nix b/nixos/lib/testing/driver.nix
index c15578f4fbfc..316e816435a7 100644
--- a/nixos/lib/testing/driver.nix
+++ b/nixos/lib/testing/driver.nix
@@ -20,6 +20,7 @@ let
   # the respective qemu version and with or without ocr support
   testDriver = config.pythonTestDriverPackage.override {
     inherit (config) enableOCR extraPythonPackages;
+    enableRuntimeDeps = true;
     enableNspawn = config.containers != { };
   };
 
