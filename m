From: "George Huebner" <george@feyor.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] python3Packages.angr: 9.2.193 -> 9.2.197
Date: Thu, 05 Feb 2026 16:45:11 +0000
Message-ID: <487341.patch.fac514890334@nixpkgs.nixlore.dev>
In-Reply-To: <487341@nixpkgs.nixlore.dev>
References: <487341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487341/commits/fac514890334971bd7cae6d748b57c587b02f6b8
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/angr/default.nix           | 43 +++++++++++++++----
 1 file changed, 34 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/angr/default.nix b/pkgs/development/python-modules/angr/default.nix
index 97981c960938..dccc833efd15 100644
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
@@ -27,32 +26,54 @@
   pyvex,
   rich,
   rpyc,
-  setuptools,
+  setuptools-rust,
   sortedcontainers,
   sqlalchemy,
   sympy,
-  unicorn-angr,
+  unicorn,
   unique-log-filter,
+  cargo,
+  rustPlatform,
+  rustc,
+  lmdb,
+  msgspec,
+  pypcode,
+  pytestCheckHook,
+  pytest-insta,
+  keystone-engine,
 }:
 
 buildPythonPackage rec {
   pname = "angr";
-  version = "9.2.193";
+  version = "9.2.197";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "angr";
     repo = "angr";
     tag = "v${version}";
-    hash = "sha256-7wBfxHWD5FRin8pfKup4izJBQzFN5N5dQZqIto5y83k=";
+    hash = "sha256-EMTYn6pvZaVb4mimRYfOt21wOUBTQD7YLhAzU9PpP5w=";
   };
 
   pythonRelaxDeps = [ "capstone" ];
 
-  build-system = [ setuptools ];
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit
+      pname
+      version
+      src
+      ;
+    hash = "sha256-/IQCbZUVGV5WNzIIELr5tfFPOITUqHj+zp8FH2bAuCU=";
+  };
+
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    cargo
+    rustc
+    setuptools-rust
+  ];
 
   dependencies = [
-    ailment
     archinfo
     cachetools
     capstone
@@ -79,11 +100,15 @@ buildPythonPackage rec {
     sortedcontainers
     sympy
     unique-log-filter
+    lmdb
+    msgspec
+    pypcode
   ];
 
   optional-dependencies = {
     angrdb = [ sqlalchemy ];
-    unicorn = [ unicorn-angr ];
+    unicorn = [ unicorn ];
+    keystone = [ keystone-engine ];
   };
 
   setupPyBuildFlags = lib.optionals stdenv.hostPlatform.isLinux [
@@ -91,7 +116,6 @@ buildPythonPackage rec {
     "linux"
   ];
 
-  # Tests have additional requirements, e.g., pypcode and angr binaries
   # cle is executing the tests with the angr binaries
   doCheck = false;
 
@@ -101,6 +125,7 @@ buildPythonPackage rec {
     "cle"
     "pyvex"
     "archinfo"
+    "pypcode"
   ];
 
   meta = {
