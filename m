From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.angr: 9.2.154 -> 9.2.194
Date: Wed, 21 Jan 2026 22:22:16 +0000
Message-ID: <482447.c3781422462@nixpkgs.nixlore.dev>
In-Reply-To: <482447@nixpkgs.nixlore.dev>
References: <482447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482447#issuecomment-3781422462
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
diff --git a/pkgs/development/python-modules/ailment/default.nix b/pkgs/development/python-modules/ailment/default.nix
deleted file mode 100644
index faea5891ddec..000000000000
--- a/pkgs/development/python-modules/ailment/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pythonOlder,
-  pyvex,
-  setuptools,
-  typing-extensions,
-}:
-
-buildPythonPackage rec {
-  pname = "ailment";
-  version = "9.2.154";
-  pyproject = true;
-
-  disabled = pythonOlder "3.11";
-
-  src = fetchFromGitHub {
-    owner = "angr";
-    repo = "ailment";
-    tag = "v${version}";
-    hash = "sha256-JjS+jYWrbErkb6uM0DtB5h2ht6ZMmiYOQL/Emm6wC5U=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    pyvex
-    typing-extensions
-  ];
-
-  # Tests depend on angr (possibly a circular dependency)
-  doCheck = false;
-
-  pythonImportsCheck = [ "ailment" ];
-
-  meta = {
-    description = "Angr Intermediate Language";
-    homepage = "https://github.com/angr/ailment";
-    license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/development/python-modules/angr/default.nix b/pkgs/development/python-modules/angr/default.nix
index 782b1c9ccc63..8d70990b7e3b 100644
--- a/pkgs/development/python-modules/angr/default.nix
+++ b/pkgs/development/python-modules/angr/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  ailment,
   archinfo,
   buildPythonPackage,
   cachetools,
@@ -28,7 +27,9 @@
   pyvex,
   rich,
   rpyc,
+  rustPlatform,
   setuptools,
+  setuptools-rust,
   sortedcontainers,
   sqlalchemy,
   sympy,
@@ -36,9 +37,9 @@
   unique-log-filter,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "angr";
-  version = "9.2.154";
+  version = "9.2.194";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -46,16 +47,18 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "angr";
     repo = "angr";
-    tag = "v${version}";
-    hash = "sha256-aOgZXHk6GTWZAEraZQahEXUYs8LWAWv1n9GfX+2XTPU=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zAqGSHJGoOdgQrhvo0gYmzcqiPirmVdYrEtRCcQoiw8=";
   };
 
   pythonRelaxDeps = [ "capstone" ];
 
-  build-system = [ setuptools ];
+  build-system = [
+    setuptools
+    setuptools-rust
+  ];
 
   dependencies = [
-    ailment
     archinfo
     cachetools
     capstone
@@ -84,11 +87,20 @@ buildPythonPackage rec {
     unique-log-filter
   ];
 
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+  ];
+
   optional-dependencies = {
     angrdb = [ sqlalchemy ];
     unicorn = [ unicorn-angr ];
   };
 
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) src;
+    hash = "sha256-D6KCNkrKK2ik63ERNvmaiN0CjA2slUrNj9HVAjQ5pQg=";
+  };
+
   setupPyBuildFlags = lib.optionals stdenv.hostPlatform.isLinux [
     "--plat-name"
     "linux"
@@ -112,4 +124,4 @@ buildPythonPackage rec {
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
diff --git a/pkgs/development/python-modules/cle/default.nix b/pkgs/development/python-modules/cle/default.nix
index 5f4c316f116d..bf984c2ae8d5 100644
--- a/pkgs/development/python-modules/cle/default.nix
+++ b/pkgs/development/python-modules/cle/default.nix
@@ -2,29 +2,33 @@
   lib,
   archinfo,
   buildPythonPackage,
+  arpy,
   cart,
   cffi,
   fetchFromGitHub,
+  minidump,
   pefile,
   pyelftools,
   pytestCheckHook,
   pythonOlder,
   pyvex,
+  pyxbe,
   setuptools,
   sortedcontainers,
+  uefi-firmware,
   nix-update-script,
 }:
 
 let
   # The binaries are following the argr projects release cycle
-  version = "9.2.154";
+  version = "9.2.194";
 
   # Binary files from https://github.com/angr/binaries (only used for testing and only here)
   binaries = fetchFromGitHub {
     owner = "angr";
     repo = "binaries";
     tag = "v${version}";
-    hash = "sha256-XXJBySIT3ylK1nd3suP2bq4bVSVah/1XhOmkEONbCoY=";
+    hash = "sha256-H6CwdsCuR1lJyeAOM2hAbNAPLh+zQOsbPzMUbNlV4wo=";
   };
 in
 buildPythonPackage rec {
@@ -38,19 +42,23 @@ buildPythonPackage rec {
     owner = "angr";
     repo = "cle";
     tag = "v${version}";
-    hash = "sha256-rWbZzm5hWi/C+te8zeQChxqYHO0S795tJ6Znocq9TTs=";
+    hash = "sha256-B08lBWbqxf5JkdqZ5RWvkf+92x7m9W3ys8186kUsAmE=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
     archinfo
+    arpy
     cart
     cffi
+    minidump
     pefile
     pyelftools
     pyvex
+    pyxbe
     sortedcontainers
+    uefi-firmware
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 756c28ec3492..882751e3f503 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -58,6 +58,7 @@ mapAliases {
 
   # keep-sorted start case=no numeric=yes
   abodepy = throw "'abodepy' has been renamed to/replaced by 'jaraco-abode'"; # Converted to throw 2025-10-29
+  ailment = throw "'ailment' was removed because it was merged with anger."; # Added 2026-01-21
   aioinflux = throw "'aioinflux' was removed because it is abandonned upstream. For InfluxDB v2+ support, please use the official Python client library"; # Added 2026-01-15
   aiosenz = throw "aiosenz was removed because Home Assistant switched to pysenz"; # added 2025-12-29
   amazon-kclpy = throw "amazon-kclpy has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-03

```
