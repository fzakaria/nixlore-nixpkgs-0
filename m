From: "Connor Nelson" <Connor@ConnorNelson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/18] python3Packages.angr: 9.2.193 -> 10.0.4
Date: Thu, 20 Aug 2026 23:03:11 +0000
Message-ID: <554851.patch.ed3c38135972@nixpkgs.nixlore.dev>
In-Reply-To: <554851@nixpkgs.nixlore.dev>
References: <554851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554851/commits/ed3c38135972f860c7b823e59e8c18645f290499
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build the bundled Rust Claripy implementation with Nixpkgs' Z3 and
upstream Unicorn. Support the existing cxxheaderparser and LMDB versions.
Add a core analysis smoke test, expose the llm and telemetry optional
dependencies, and retain the upstream MCP launcher.

https://github.com/angr/angr/releases/tag/v10.0.4

Assisted-by: OpenAI Codex (GPT-6)
---
 .../python-modules/angr/default.nix           | 146 +++++++++++++-----
 .../python-modules/angr/tests/fixture.c       |  13 ++
 .../python-modules/angr/tests/smoke.py        | 102 ++++++++++++
 3 files changed, 221 insertions(+), 40 deletions(-)
 create mode 100644 pkgs/development/python-modules/angr/tests/fixture.c
 create mode 100644 pkgs/development/python-modules/angr/tests/smoke.py

diff --git a/pkgs/development/python-modules/angr/default.nix b/pkgs/development/python-modules/angr/default.nix
index 97981c960938..c542073942ae 100644
--- a/pkgs/development/python-modules/angr/default.nix
+++ b/pkgs/development/python-modules/angr/default.nix
@@ -1,112 +1,178 @@
 {
   lib,
-  stdenv,
-  ailment,
+  angr-data,
   archinfo,
   buildPythonPackage,
   cachetools,
   capstone,
+  cargo,
   cffi,
-  claripy,
   cle,
-  cppheaderparser,
   cxxheaderparser,
-  dpkt,
+  fastmcp,
   fetchFromGitHub,
   gitpython,
-  itanium-demangler,
+  grpcio-tools,
+  keystone-engine,
+  lmdb,
+  mcp,
+  msgspec,
   mulpyplexer,
-  nampa,
   networkx,
-  progressbar2,
+  opentelemetry-api,
+  platformdirs,
   protobuf,
   psutil,
   pycparser,
-  pyformlang,
+  pydantic-ai-slim,
   pydemumble,
+  pypcode,
   pyvex,
+  python,
+  pythonOlder,
   rich,
-  rpyc,
+  runCommandCC,
+  rustc,
+  rustPlatform,
   setuptools,
+  setuptools-rust,
   sortedcontainers,
   sqlalchemy,
   sympy,
-  unicorn-angr,
-  unique-log-filter,
+  typing-extensions,
+  unicorn,
+  z3-solver,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "angr";
-  version = "9.2.193";
+  # Keep angr-management, angr, archinfo, cle, and pyvex in sync.
+  # nixpkgs-update: no auto update
+  version = "10.0.4";
   pyproject = true;
 
+  disabled = pythonOlder "3.12";
+
   src = fetchFromGitHub {
     owner = "angr";
     repo = "angr";
-    tag = "v${version}";
-    hash = "sha256-7wBfxHWD5FRin8pfKup4izJBQzFN5N5dQZqIto5y83k=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7XPOH5kGpSychDk17jBz7jK7nv9zRsy+dPWaCYCNx50=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) src pname version;
+    hash = "sha256-kVDd3sXTyGZPPXg5rFZZqfC3UNqq6AxxHoZdhzMBKyo=";
   };
 
-  pythonRelaxDeps = [ "capstone" ];
+  pythonRelaxDeps = [
+    "cxxheaderparser"
+    "lmdb"
+  ];
+
+  # z3 does not provide a dist-info, so python-runtime-deps-check will fail
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"z3-solver==5.1.0.0",' ""
 
-  build-system = [ setuptools ];
+    # cxxheaderparser 1.x represents member-function pointers using Pointer.
+    substituteInPlace angr/sim_type.py \
+      --replace-fail 'cxxheaderparser.types.MemberPointer' \
+        'getattr(cxxheaderparser.types, "MemberPointer", cxxheaderparser.types.Pointer)'
+  '';
+
+  build-system = [
+    grpcio-tools
+    protobuf
+    pyvex
+    setuptools
+    setuptools-rust
+    z3-solver
+  ];
+
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    cargo
+    rustc
+  ];
+
+  env.Z3_SYS_Z3_VERSION = z3-solver.version;
 
   dependencies = [
-    ailment
+    angr-data
     archinfo
     cachetools
     capstone
     cffi
-    claripy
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
+    platformdirs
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
+    z3-solver
   ];
 
   optional-dependencies = {
     angrdb = [ sqlalchemy ];
-    unicorn = [ unicorn-angr ];
+    keystone = [ keystone-engine ];
+    llm = [
+      fastmcp
+      mcp
+      pydantic-ai-slim
+    ];
+    telemetry = [ opentelemetry-api ];
+    unicorn = [ unicorn ];
   };
 
-  setupPyBuildFlags = lib.optionals stdenv.hostPlatform.isLinux [
-    "--plat-name"
-    "linux"
-  ];
-
-  # Tests have additional requirements, e.g., pypcode and angr binaries
-  # cle is executing the tests with the angr binaries
+  # The full upstream suite requires large external fixtures and optional dependencies.
   doCheck = false;
 
   pythonImportsCheck = [
     "angr"
-    "claripy"
+    "archinfo"
     "cle"
+    "pypcode"
     "pyvex"
-    "archinfo"
   ];
 
+  passthru.tests.smoke =
+    runCommandCC "angr-smoke-test"
+      {
+        __structuredAttrs = true;
+        nativeBuildInputs = [
+          (python.withPackages (_: [
+            finalAttrs.finalPackage
+            sqlalchemy
+            unicorn
+          ]))
+        ];
+      }
+      ''
+        cc -O1 ${./tests/fixture.c} -o fixture
+        python ${./tests/smoke.py} "$PWD/fixture" ${finalAttrs.version}
+        touch "$out"
+      '';
+
   meta = {
     description = "Powerful and user-friendly binary analysis platform";
     homepage = "https://angr.io/";
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ fab ];
+    maintainers = with lib.maintainers; [
+      connornelson
+      fab
+    ];
   };
-}
+})
diff --git a/pkgs/development/python-modules/angr/tests/fixture.c b/pkgs/development/python-modules/angr/tests/fixture.c
new file mode 100644
index 000000000000..fb6b5dd070f5
--- /dev/null
+++ b/pkgs/development/python-modules/angr/tests/fixture.c
@@ -0,0 +1,13 @@
+#include <stdint.h>
+
+__attribute__((noinline)) int choose(uint32_t value) {
+    if (value == 0x1337U) {
+        return 42;
+    }
+    return 7;
+}
+
+int main(int argc, char **argv) {
+    (void)argv;
+    return choose((uint32_t)argc);
+}
diff --git a/pkgs/development/python-modules/angr/tests/smoke.py b/pkgs/development/python-modules/angr/tests/smoke.py
new file mode 100644
index 000000000000..9ca8afa3f434
--- /dev/null
+++ b/pkgs/development/python-modules/angr/tests/smoke.py
@@ -0,0 +1,102 @@
+import os
+import sys
+from importlib.metadata import version
+
+import angr
+import archinfo
+import cle
+import pypcode
+import pyvex
+import sqlalchemy
+import unicorn
+from angr import claripy
+from angr.angrdb import AngrDB
+from angr.protos import primitives_pb2
+
+binary = os.path.realpath(sys.argv[1])
+expected_version = sys.argv[2]
+
+for distribution in ("angr", "archinfo", "cle", "pyvex"):
+    assert version(distribution) == expected_version
+assert angr.__version__ == expected_version
+assert archinfo.ArchAMD64().bits == 64
+assert unicorn.__version__
+
+# Native Claripy and Z3.
+x = claripy.BVS("x", 32)
+solver = claripy.Solver()
+solver.add((x * 3) + 1 == 22)
+assert solver.eval(x, 1) == [7]
+
+# Native Rust extension and generated protobuf modules.
+assert angr.rustylib.__file__.endswith(".so")
+edge = primitives_pb2.Edge()
+edge_bytes = edge.SerializeToString()
+assert primitives_pb2.Edge.FromString(edge_bytes) == edge
+
+# ELF loading, symbol lookup, VEX lifting, disassembly, and CFG recovery.
+project = angr.Project(binary, auto_load_libs=False)
+assert isinstance(project.loader.main_object, cle.ELF)
+choose_symbol = project.loader.find_symbol("choose")
+assert choose_symbol is not None
+choose_addr = choose_symbol.rebased_addr
+block = project.factory.block(choose_addr)
+assert isinstance(block.vex, pyvex.IRSB)
+assert block.vex.statements
+assert block.capstone.insns
+
+cfg = project.analyses.CFGFast(normalize=True)
+choose_function = cfg.kb.functions.function(addr=choose_addr)
+assert choose_function is not None
+assert choose_function.name == "choose"
+
+decompiled = project.analyses.Decompiler(choose_function, cfg=cfg.model)
+assert decompiled.codegen is not None
+assert "choose" in decompiled.codegen.text
+
+# Execute the recovered function with a symbolic argument and solve for the
+# branch returning 42.
+symbolic_arg = claripy.BVS("symbolic_arg", 32)
+state = project.factory.call_state(choose_addr, symbolic_arg)
+simgr = project.factory.simulation_manager(state)
+simgr.run()
+return_value = project.factory.cc().RETURN_VAL
+winning = [
+    deadended
+    for deadended in simgr.deadended
+    if deadended.solver.satisfiable(
+        extra_constraints=[return_value.get_value(deadended) == 42]
+    )
+]
+assert winning
+assert (
+    winning[0].solver.eval(
+        symbolic_arg, extra_constraints=[return_value.get_value(winning[0]) == 42]
+    )
+    == 0x1337
+)
+
+# Exercise Unicorn acceleration for a real binary block.
+unicorn_state = project.factory.entry_state(add_options=angr.options.unicorn)
+unicorn_state.unicorn.cooldown_nonunicorn_blocks = 0
+unicorn_simgr = project.factory.simulation_manager(unicorn_state)
+unicorn_simgr.run(n=1)
+assert unicorn_simgr.active
+assert any(
+    "Unicorn" in description
+    for description in unicorn_simgr.active[0].history.descriptions
+)
+
+# Exercise pypcode independently of the VEX engine.
+pcode = pypcode.Context("x86:LE:64:default")
+translation = pcode.translate(b"\x90\xc3", 0x1000)
+assert translation.ops
+
+# Exercise the optional angrDB dependency used by angr-management.
+assert sqlalchemy.__version__
+assert AngrDB is not None
+
+print(
+    "angr loader, VEX, CFG, decompiler, symbolic execution, Unicorn, p-code, "
+    "Rust, protobuf, and angrDB: OK"
+)
