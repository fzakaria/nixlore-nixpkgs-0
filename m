From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.cython_3_3: drop
Date: Sun, 11 Oct 2026 19:39:52 +0000
Message-ID: <572930.patch.f3ece2964135@nixpkgs.nixlore.dev>
In-Reply-To: <572930@nixpkgs.nixlore.dev>
References: <572930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572930/commits/f3ece296413510a5fb97abc1f6445489e39a09c9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/cython/3_3.nix | 124 ------------------
 pkgs/top-level/python-packages.nix            |   2 -
 2 files changed, 126 deletions(-)
 delete mode 100644 pkgs/development/python-modules/cython/3_3.nix

diff --git a/pkgs/development/python-modules/cython/3_3.nix b/pkgs/development/python-modules/cython/3_3.nix
deleted file mode 100644
index 59ccec9ff070..000000000000
--- a/pkgs/development/python-modules/cython/3_3.nix
+++ /dev/null
@@ -1,124 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  gdb,
-  ncurses,
-  numpy,
-  pkg-config,
-  pygame-ce,
-  python,
-  sage, # Reverse dependency
-  setuptools,
-  stdenv,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "cython";
-  version = "3.3.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "cython";
-    repo = "cython";
-    tag = finalAttrs.version;
-    hash = "sha256-gIEqq8DAJF197gH1cMuq5JxI4rV/VHS70vg8hywXDqw=";
-  };
-
-  build-system = [
-    setuptools
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  nativeCheckInputs = [
-    gdb
-    numpy
-    ncurses
-  ];
-
-  # https://github.com/cython/cython/issues/2785
-  # Temporary solution
-  doCheck = false;
-
-  checkPhase =
-    let
-      excludedTests = [
-        "reimport_from_subinterpreter"
-      ]
-      # cython's testsuite is not working very well with libc++
-      # We are however optimistic about things outside of testsuite still working
-      ++ lib.optionals (stdenv.cc.isClang or false) [
-        "cpdef_extern_func"
-        "libcpp_algo"
-      ]
-      # Some tests in the test suite aren't working on aarch64.
-      # Disable them for now until upstream finds a workaround.
-      # Upstream issue: https://github.com/cython/cython/issues/2308
-      ++ lib.optionals stdenv.hostPlatform.isAarch64 [ "numpy_memoryview" ]
-      ++ lib.optionals stdenv.hostPlatform.isi686 [
-        "future_division"
-        "overflow_check_longlong"
-      ];
-      commandline = builtins.concatStringsSep " " (
-        [
-          "-j$NIX_BUILD_CORES"
-          "--no-code-style"
-        ]
-        ++ lib.optionals (builtins.length excludedTests != 0) [
-          ''--exclude="(${builtins.concatStringsSep "|" excludedTests})"''
-        ]
-      );
-    in
-    ''
-      runHook preCheck
-      export HOME="$NIX_BUILD_TOP"
-      ${python.interpreter} runtests.py ${commandline}
-      runHook postCheck
-    '';
-
-  passthru.tests = {
-    inherit pygame-ce sage;
-  };
-
-  # Force code regeneration in source distributions
-  # https://github.com/cython/cython/issues/5089
-  setupHook = ./setup-hook.sh;
-
-  meta = {
-    homepage = "https://cython.org";
-    description = "Optimising static compiler for both the Python and the extended Cython programming languages";
-    longDescription = ''
-      Cython is an optimising static compiler for both the Python programming
-      language and the extended Cython programming language (based on Pyrex). It
-      makes writing C extensions for Python as easy as Python itself.
-
-      Cython gives you the combined power of Python and C to let you:
-
-      - write Python code that calls back and forth from and to C or C++ code
-        natively at any point.
-      - easily tune readable Python code into plain C performance by adding
-        static type declarations, also in Python syntax.
-      - use combined source code level debugging to find bugs in your Python,
-        Cython and C code.
-      - interact efficiently with large data sets, e.g. using multi-dimensional
-        NumPy arrays.
-      - quickly build your applications within the large, mature and widely used
-        CPython ecosystem.
-      - integrate natively with existing code and data from legacy, low-level or
-        high-performance libraries and applications.
-
-      The Cython language is a superset of the Python language that additionally
-      supports calling C functions and declaring C types on variables and class
-      attributes. This allows the compiler to generate very efficient C code
-      from Cython code.
-    '';
-    changelog = "https://github.com/cython/cython/blob/${finalAttrs.src.tag}/CHANGES.rst";
-    license = lib.licenses.asl20;
-    mainProgram = "cython";
-    maintainers = [ ];
-  };
-})
-# TODO: investigate recursive loop when doCheck is true
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f6a3b3faca78..b30917ddd1ac 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4005,8 +4005,6 @@ self: super: with self; {
 
   cython_3_2 = callPackage ../development/python-modules/cython/3_2.nix { };
 
-  cython_3_3 = callPackage ../development/python-modules/cython/3_3.nix { };
-
   cytoolz = callPackage ../development/python-modules/cytoolz { };
 
   cyvcf2 = callPackage ../development/python-modules/cyvcf2 { };
