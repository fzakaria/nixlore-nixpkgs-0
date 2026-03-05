From: "miruku" <miruku@miruku.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] python3Packages.angr: 9.2.193 -> 9.2.204
Date: Thu, 05 Mar 2026 12:05:53 +0000
Message-ID: <496866.patch.1de5d5fd3053@nixpkgs.nixlore.dev>
In-Reply-To: <496866@nixpkgs.nixlore.dev>
References: <496866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496866/commits/1de5d5fd3053cf448af33c53990477a702819f2f
X-GitHub-Login: misaka18931
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/angr/default.nix           | 153 ++++++++++++++----
 1 file changed, 118 insertions(+), 35 deletions(-)

diff --git a/pkgs/development/python-modules/angr/default.nix b/pkgs/development/python-modules/angr/default.nix
index 97981c960938..f108462604be 100644
--- a/pkgs/development/python-modules/angr/default.nix
+++ b/pkgs/development/python-modules/angr/default.nix
@@ -1,99 +1,164 @@
 {
   lib,
   stdenv,
-  ailment,
-  archinfo,
+  angr,
   buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  setuptools-rust,
+  pyvex,
+  rustPlatform,
+  cargo,
+  rustc,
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
-  pyvex,
+  pypcode,
   rich,
-  rpyc,
-  setuptools,
   sortedcontainers,
-  sqlalchemy,
   sympy,
-  unicorn-angr,
-  unique-log-filter,
+  typing-extensions,
+  sqlalchemy,
+  keystone-engine,
+  opentelemetry-api,
+  pydantic,
+  unicorn,
+  pytestCheckHook,
+  pytest-xdist,
+  autoPatchelfHook,
+  sphinxHook,
+  furo,
+  myst-parser,
+  sphinx-autodoc-typehints,
 }:
 
+let
+  # The binaries are following the argr projects release cycle
+  version = "9.2.204";
+
+  # Binary files from https://github.com/angr/binaries (only used for testing and only here)
+  binaries = fetchFromGitHub {
+    owner = "angr";
+    repo = "binaries";
+    tag = "v${version}";
+    hash = "sha256-c6weHSSGhGmjjhkotELxCXhV+ACe5ub7T28hoVWM3aE=";
+  };
+in
 buildPythonPackage rec {
   pname = "angr";
-  version = "9.2.193";
+  inherit version;
   pyproject = true;
 
+  outputs = [
+    "out"
+    "doc"
+    "man"
+  ];
+
   src = fetchFromGitHub {
     owner = "angr";
     repo = "angr";
     tag = "v${version}";
-    hash = "sha256-7wBfxHWD5FRin8pfKup4izJBQzFN5N5dQZqIto5y83k=";
+    hash = "sha256-eEFxubSQnVg+26Ie+F3iys9VlUPnUMyOPVFq3gS6MHo=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit src pname version;
+    hash = "sha256-eO/Ap1cBncA5OhkWIeAol7TCyJ8LhQBkHXnr9RpcFCo=";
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
     angrdb = [ sqlalchemy ];
-    unicorn = [ unicorn-angr ];
+    keystone = [ keystone-engine ];
+    telemetry = [ opentelemetry-api ];
+    unicorn = [ unicorn ];
+    all = [
+      sqlalchemy
+      keystone-engine
+      opentelemetry-api
+      unicorn
+    ];
   };
 
-  setupPyBuildFlags = lib.optionals stdenv.hostPlatform.isLinux [
-    "--plat-name"
-    "linux"
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    cargo
+    rustc
+    # building docs
+    sphinxHook
+    furo
+    myst-parser
+    sphinx-autodoc-typehints
   ];
 
-  # Tests have additional requirements, e.g., pypcode and angr binaries
-  # cle is executing the tests with the angr binaries
-  doCheck = false;
+  sphinxBuilders = [
+    "html"
+    "man"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-xdist
+    autoPatchelfHook
+  ]
+  ++ optional-dependencies.all;
+
+  dontAutoPatchelf = true;
+
+  # llm integration requires pydantic-ai, which is not packaged in nixpkgs
+  disabledTestPaths = [
+    "tests/llm"
+  ];
+
+  disabledTests = [
+    "test_manyfloatsum_symbolic_i386"
+    "test_manyfloatsum_symbolic_x86_64"
+  ];
 
   pythonImportsCheck = [
     "angr"
@@ -103,10 +168,28 @@ buildPythonPackage rec {
     "archinfo"
   ];
 
+  preCheck = ''
+    rm -rf angr
+    cp -r ${binaries} $TMPDIR/binaries
+  ''
+  + lib.optionalString (with stdenv.hostPlatform; isLinux && isx86_64) ''
+    chmod +w $TMPDIR/binaries/tests/x86_64/ctype*
+    autoPatchelf $TMPDIR/binaries/tests/x86_64/ctype*
+  '';
+
+  doCheck = false;
+
+  passthru.tests.pytest = angr.overridePythonAttrs (prev: {
+    doCheck = true;
+  });
+
   meta = {
     description = "Powerful and user-friendly binary analysis platform";
     homepage = "https://angr.io/";
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ fab ];
+    maintainers = with lib.maintainers; [
+      fab
+      misaka18931
+    ];
   };
 }
