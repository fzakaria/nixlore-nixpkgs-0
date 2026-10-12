From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python3Packages.angr: 9.2.193 -> 10.0.3, unbreak
Date: Mon, 12 Oct 2026 09:56:33 +0000
Message-ID: <573135.patch.0e648073c8ba@nixpkgs.nixlore.dev>
In-Reply-To: <573135@nixpkgs.nixlore.dev>
References: <573135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573135/commits/0e648073c8ba0e299aefd64f731201730aaf0b3d
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/angr/default.nix           | 86 +++++++++++++++----
 1 file changed, 68 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/angr/default.nix b/pkgs/development/python-modules/angr/default.nix
index 97981c960938..78562ff309d0 100644
--- a/pkgs/development/python-modules/angr/default.nix
+++ b/pkgs/development/python-modules/angr/default.nix
@@ -1,103 +1,150 @@
 {
   lib,
-  stdenv,
-  ailment,
   archinfo,
+  angr-data,
   buildPythonPackage,
   cachetools,
   capstone,
+  cargo,
   cffi,
-  claripy,
   cle,
   cppheaderparser,
   cxxheaderparser,
   dpkt,
   fetchFromGitHub,
+  fastmcp,
   gitpython,
+  grpcio-tools,
   itanium-demangler,
+  keystone-engine,
+  lmdb,
+  msgspec,
   mulpyplexer,
+  mcp,
   nampa,
   networkx,
+  opentelemetry-api,
+  platformdirs,
   progressbar2,
   protobuf,
   psutil,
   pycparser,
+  pydantic-ai-slim,
   pyformlang,
   pydemumble,
+  pypcode,
   pyvex,
   rich,
   rpyc,
+  rustc,
+  rustPlatform,
+  setuptools-rust,
   setuptools,
   sortedcontainers,
   sqlalchemy,
   sympy,
   unicorn-angr,
   unique-log-filter,
+  z3-solver,
 }:
-
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "angr";
-  version = "9.2.193";
+  version = "10.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "angr";
     repo = "angr";
-    tag = "v${version}";
-    hash = "sha256-7wBfxHWD5FRin8pfKup4izJBQzFN5N5dQZqIto5y83k=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GBEKPDeqfEx/G+g3CxQNeVWbH8CkyPJEQnpSWaKQNTI=";
   };
 
-  pythonRelaxDeps = [ "capstone" ];
+  pythonRelaxDeps = true;
 
-  build-system = [ setuptools ];
+  build-system = [
+    setuptools
+    setuptools-rust
+    z3-solver
+  ];
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      ;
+    hash = "sha256-kVDd3sXTyGZPPXg5rFZZqfC3UNqq6AxxHoZdhzMBKyo=";
+  };
 
   dependencies = [
-    ailment
+    angr-data
     archinfo
     cachetools
     capstone
     cffi
-    claripy
     cle
     cppheaderparser
     cxxheaderparser
     dpkt
     gitpython
+    grpcio-tools
     itanium-demangler
+    lmdb
+    msgspec
     mulpyplexer
     nampa
     networkx
+    platformdirs
     progressbar2
     protobuf
     psutil
     pycparser
     pyformlang
     pydemumble
+    pypcode
     pyvex
     rich
     rpyc
     sortedcontainers
     sympy
     unique-log-filter
+    z3-solver
   ];
 
   optional-dependencies = {
     angrdb = [ sqlalchemy ];
+    keystone = [ keystone-engine ];
+    telemetry = [ opentelemetry-api ];
+    llm = [
+      pydantic-ai-slim
+      mcp
+      fastmcp
+    ];
     unicorn = [ unicorn-angr ];
   };
 
-  setupPyBuildFlags = lib.optionals stdenv.hostPlatform.isLinux [
-    "--plat-name"
-    "linux"
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    setuptools-rust
+    cargo
+    rustc
+    z3-solver
   ];
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"grpcio-tools~=1.80.0"' '"grpcio-tools"' \
+      --replace-fail '"protobuf>=6.31.1,<7"' '"protobuf"' \
+      --replace-fail '"pyvex==10.0.3"' '"pyvex"' \
+      --replace-fail '"z3-solver==5.1.0.0",' ' '
+  '';
+
   # Tests have additional requirements, e.g., pypcode and angr binaries
   # cle is executing the tests with the angr binaries
   doCheck = false;
 
   pythonImportsCheck = [
     "angr"
-    "claripy"
     "cle"
     "pyvex"
     "archinfo"
@@ -107,6 +154,9 @@ buildPythonPackage rec {
     description = "Powerful and user-friendly binary analysis platform";
     homepage = "https://angr.io/";
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ fab ];
+    maintainers = with lib.maintainers; [
+      fab
+      letgamer
+    ];
   };
-}
+})
