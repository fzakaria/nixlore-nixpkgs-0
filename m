From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] python3Packages.angr: 9.2.193 -> 9.2.212
Date: Tue, 21 Apr 2026 21:16:31 +0000
Message-ID: <512198.patch.8d548cfb401b@nixpkgs.nixlore.dev>
In-Reply-To: <512198@nixpkgs.nixlore.dev>
References: <512198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512198/commits/8d548cfb401b0a53df0e7d3ccaf2d52a42910610
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/angr/angr/compare/v9.2.193...v9.2.212
---
 .../python-modules/angr/default.nix           | 74 +++++++++++--------
 1 file changed, 45 insertions(+), 29 deletions(-)

diff --git a/pkgs/development/python-modules/angr/default.nix b/pkgs/development/python-modules/angr/default.nix
index 97981c960938..e7ff9d0ca2da 100644
--- a/pkgs/development/python-modules/angr/default.nix
+++ b/pkgs/development/python-modules/angr/default.nix
@@ -1,84 +1,99 @@
 {
   lib,
   stdenv,
-  ailment,
-  archinfo,
   buildPythonPackage,
+  fetchFromGitHub,
+  rustPlatform,
+
+  # build-system
+  setuptools-rust,
+
+  # dependencies
+  archinfo,
   cachetools,
   capstone,
   cffi,
   claripy,
   cle,
-  cppheaderparser,
   cxxheaderparser,
-  dpkt,
-  fetchFromGitHub,
   gitpython,
-  itanium-demangler,
+  lmdb,
+  msgspec,
   mulpyplexer,
-  nampa,
   networkx,
-  progressbar2,
   protobuf,
   psutil,
   pycparser,
-  pyformlang,
   pydemumble,
+  pypcode,
   pyvex,
   rich,
-  rpyc,
-  setuptools,
   sortedcontainers,
-  sqlalchemy,
   sympy,
+  typing-extensions,
+
+  # optional-dependencies
+  sqlalchemy,
   unicorn-angr,
-  unique-log-filter,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "angr";
-  version = "9.2.193";
+  version = "9.2.212";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "angr";
     repo = "angr";
-    tag = "v${version}";
-    hash = "sha256-7wBfxHWD5FRin8pfKup4izJBQzFN5N5dQZqIto5y83k=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wEIfmO3VGCEJnHENghG4o90r/kkZWjS/XiTyAl6zD9w=";
   };
 
-  pythonRelaxDeps = [ "capstone" ];
+  build-system = [
+    pyvex
+    setuptools-rust
+  ];
+
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    rustPlatform.rust.cargo
+    rustPlatform.rust.rustc
+  ];
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-WPMBFVb+D8eWkF25doTYcFM7s8XRgkoaHXL0rtLwoqk=";
+  };
 
-  build-system = [ setuptools ];
+  pythonRelaxDeps = [
+    "capstone"
+    "lmdb"
+  ];
 
   dependencies = [
-    ailment
     archinfo
     cachetools
     capstone
     cffi
     claripy
     cle
-    cppheaderparser
     cxxheaderparser
-    dpkt
     gitpython
-    itanium-demangler
+    lmdb
+    msgspec
     mulpyplexer
-    nampa
     networkx
-    progressbar2
     protobuf
     psutil
     pycparser
-    pyformlang
     pydemumble
+    pypcode
     pyvex
     rich
-    rpyc
     sortedcontainers
     sympy
-    unique-log-filter
+    typing-extensions
   ];
 
   optional-dependencies = {
@@ -106,7 +121,8 @@ buildPythonPackage rec {
   meta = {
     description = "Powerful and user-friendly binary analysis platform";
     homepage = "https://angr.io/";
+    downloadPage = "https://github.com/angr/angr";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
