From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tests.auto-patchelf-hook-relativize-rpath: init
Date: Tue, 11 Aug 2026 13:04:04 +0000
Message-ID: <551485.patch.191fb7ce4035@nixpkgs.nixlore.dev>
In-Reply-To: <551485@nixpkgs.nixlore.dev>
References: <551485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551485/commits/191fb7ce4035608c2d56a1750d0acd9aa3582b1c
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a test for the introduced --relativize-rpath cmdline arg.
---
 .../default.nix                               | 88 +++++++++++++++++++
 .../lib-baz.c                                 | 10 +++
 .../main.py                                   | 10 +++
 pkgs/test/default.nix                         |  2 +
 4 files changed, 110 insertions(+)
 create mode 100644 pkgs/test/auto-patchelf-hook-relativize-rpath/default.nix
 create mode 100644 pkgs/test/auto-patchelf-hook-relativize-rpath/lib-baz.c
 create mode 100644 pkgs/test/auto-patchelf-hook-relativize-rpath/main.py

diff --git a/pkgs/test/auto-patchelf-hook-relativize-rpath/default.nix b/pkgs/test/auto-patchelf-hook-relativize-rpath/default.nix
new file mode 100644
index 000000000000..1d1d93025ba9
--- /dev/null
+++ b/pkgs/test/auto-patchelf-hook-relativize-rpath/default.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  stdenv,
+  tests,
+  autoPatchelfHook,
+  patchelf,
+  python3,
+}:
+
+let
+  foo = tests.stdenv-inputs.foo;
+
+  # Produce a tree containing lib/{baz.so,libs/foo.so},
+  # with src/lib/libbaz.so calling code from src/lib/libs/libfoo.so.
+  # These have absolute paths.
+  baz-bundle = stdenv.mkDerivation {
+    name = "baz-bundle";
+
+    buildCommand = ''
+      mkdir -p $out/lib/libs
+      cp ${(lib.getDev foo)}/lib/libfoo.so $out/lib/libs/
+
+      mkdir -p $out/lib/
+      $CC -shared -lfoo -L$out/lib/libs -o $out/lib/libbaz.so ${./lib-baz.c}
+    '';
+
+    # No references to the foo store path.
+    disallowedReferences = [
+      (lib.getDev foo)
+    ];
+  };
+
+  # Make baz-bundle relocatable, by running autopatchelf with the `--relativize-rpath` flag.
+  # This will replace the `RPATH` of `$out/lib/libbaz.so` from `$out/lib/libs` to `$ORIGIN/libs`.
+  baz-bundle-relocatable = stdenv.mkDerivation {
+    name = "baz-bundle-relocatable";
+
+    nativeBuildInputs = [
+      autoPatchelfHook
+    ];
+
+    autoPatchelfFlags = [ "--relativize-rpath" ];
+
+    dontUnpack = true;
+
+    # we don't set buildCommand because we want to ensure fixupPhase
+    # (containing autoPatchelfHook) is run.
+    installPhase = ''
+      mkdir -p $out
+      cp -R ${baz-bundle}/lib $out/lib
+    '';
+
+    # Now these two .so files refer neither to `baz-bundle`, nor contain self-references.
+    disallowedReferences = [
+      baz-bundle
+      "out"
+    ];
+  };
+
+in
+# Pretend a user consumed `baz-bundle-relocatable` as an artifact,
+# copied to ./libs/baz-bundle, and calls `baz` from `libbaz.so` from their code.
+# Ensure this works, which requires `baz()` to still be able to find `foo()`.
+stdenv.mkDerivation {
+  name = "auto-patchelf-hook-relativize-rpath";
+  nativeBuildInputs = [
+    patchelf
+    python3
+  ];
+
+  buildCommand = ''
+    mkdir -p libs/baz-bundle
+    cp -R ${baz-bundle-relocatable}/lib/* libs/baz-bundle/
+
+    echo "RPATHs:"
+    echo -n "libs/baz-bundle/libbaz.so:     "
+    patchelf --print-rpath libs/baz-bundle/libbaz.so
+    echo -n "libs/baz-bundle/lib/libfoo.so: "
+    patchelf --print-rpath libs/baz-bundle/libs/libfoo.so
+
+    cp ${./main.py} main.py
+    python main.py |& tee /dev/stderr | grep -q "foo returned 42"
+
+    touch $out
+  '';
+
+  meta.platforms = lib.platforms.linux;
+}
diff --git a/pkgs/test/auto-patchelf-hook-relativize-rpath/lib-baz.c b/pkgs/test/auto-patchelf-hook-relativize-rpath/lib-baz.c
new file mode 100644
index 000000000000..e1f62fc5979c
--- /dev/null
+++ b/pkgs/test/auto-patchelf-hook-relativize-rpath/lib-baz.c
@@ -0,0 +1,10 @@
+#include <stdio.h>
+
+extern unsigned int foo(void);
+
+extern unsigned int baz(void)
+{
+    fprintf(stderr, "about to call foo()\n");
+    fprintf(stderr, "foo returned %d\n", foo());
+    return 0;
+}
diff --git a/pkgs/test/auto-patchelf-hook-relativize-rpath/main.py b/pkgs/test/auto-patchelf-hook-relativize-rpath/main.py
new file mode 100644
index 000000000000..cae15e3da5f0
--- /dev/null
+++ b/pkgs/test/auto-patchelf-hook-relativize-rpath/main.py
@@ -0,0 +1,10 @@
+from pathlib import Path
+import ctypes
+
+lib_path = Path(__file__).parent / "libs/baz-bundle/libbaz.so"
+lib = ctypes.CDLL(str(lib_path))
+
+lib.baz.restype = ctypes.c_uint
+lib.baz.argtypes = []
+
+lib.baz()
diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index 35f3f2c8aa82..6acbd0ea637f 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -247,6 +247,8 @@ in
 
   auto-patchelf-hook-preserve-origin = callPackage ./auto-patchelf-hook-preserve-origin { };
 
+  auto-patchelf-hook-relativize-rpath = callPackage ./auto-patchelf-hook-relativize-rpath { };
+
   # Accumulate all passthru.tests from arrayUtilities into a single attribute set.
   arrayUtilities = recurseIntoAttrs (
     concatMapAttrs (
