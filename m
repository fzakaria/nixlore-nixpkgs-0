From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.headerkit: init at 0.42.2
Date: Thu, 03 Sep 2026 06:45:07 +0000
Message-ID: <559403.patch.584804fcf283@nixpkgs.nixlore.dev>
In-Reply-To: <559403@nixpkgs.nixlore.dev>
References: <559403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559403/commits/584804fcf2831ca03c58e156afe75f47216a8c13
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/headerkit/default.nix      | 93 +++++++++++++++++++
 .../headerkit/use-system-libclang.patch       | 78 ++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 173 insertions(+)
 create mode 100644 pkgs/development/python-modules/headerkit/default.nix
 create mode 100644 pkgs/development/python-modules/headerkit/use-system-libclang.patch

diff --git a/pkgs/development/python-modules/headerkit/default.nix b/pkgs/development/python-modules/headerkit/default.nix
new file mode 100644
index 000000000000..92c00cbb7849
--- /dev/null
+++ b/pkgs/development/python-modules/headerkit/default.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  stdenvNoCC,
+  buildPythonPackage,
+  fetchFromGitHub,
+  replaceVars,
+
+  hatchling,
+
+  pythonOlder,
+  tomli,
+
+  pytest,
+  pytestCheckHook,
+  pytest-timeout,
+  pytest-tripwire,
+  dirty-equals,
+
+  tree-sitter,
+  tree-sitter-grammars,
+
+  llvmPackages,
+  writableTmpDirAsHomeHook,
+  nim,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "headerkit";
+  version = "0.42.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "axiomantic";
+    repo = "headerkit";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-JlwL3RvvqnugeB8oJezxaH1it7CSSfjB99mh/G4KNik=";
+  };
+
+  patches = [
+    (replaceVars ./use-system-libclang.patch {
+      libclangPath = "${lib.getLib llvmPackages.libclang}/lib/libclang${stdenvNoCC.hostPlatform.extensions.sharedLibrary}";
+    })
+  ];
+
+  build-system = [ hatchling ];
+  dependencies = lib.optional (pythonOlder "3.11") tomli ++ [
+    pytest
+  ];
+
+  optional-dependencies = {
+    treesitter = [
+      tree-sitter
+      tree-sitter-grammars.tree-sitter-c
+      tree-sitter-grammars.tree-sitter-cpp
+    ];
+  };
+
+  pythonImportsCheck = [ "headerkit" ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-timeout
+    pytest-tripwire
+    dirty-equals
+    llvmPackages.clang
+    writableTmpDirAsHomeHook
+    nim
+  ]
+  ++ lib.flatten (lib.attrValues finalAttrs.passthru.optional-dependencies);
+
+  disabledTestPaths = [
+    "tests/test_backends/test_libclang.py::TestLinuxVersionedSearchPaths"
+    "tests/test_backends/test_libclang.py::TestLibclangSearchPathsWindows"
+    "tests/test_backends/test_libclang.py::TestPipClangNativeSearchPath"
+  ];
+  disabledTests = [
+    "test_generated_tests_pass_against_the_real_library"
+    "test_generated_tripwire_fails_when_the_native_library_is_absent"
+    "test_generated_python_suite_executes_against_a_real_library"
+  ];
+
+  meta = {
+    description = "C/C++ header parsing toolkit with pluggable backends and writers";
+    homepage = "https://github.com/axiomantic/headerkit";
+    changelog = "https://github.com/axiomantic/headerkit/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license =
+      with lib.licenses;
+      AND [
+        mit
+        (WITH asl20 llvm-exception)
+      ];
+    maintainers = [ lib.maintainers.ryand56 ];
+  };
+})
diff --git a/pkgs/development/python-modules/headerkit/use-system-libclang.patch b/pkgs/development/python-modules/headerkit/use-system-libclang.patch
new file mode 100644
index 000000000000..85bfe4fab018
--- /dev/null
+++ b/pkgs/development/python-modules/headerkit/use-system-libclang.patch
@@ -0,0 +1,78 @@
+diff --git a/headerkit/backends/libclang.py b/headerkit/backends/libclang.py
+index 12357def53..96e7e063fe 100644
+--- a/headerkit/backends/libclang.py
++++ b/headerkit/backends/libclang.py
+@@ -149,72 +149,7 @@
+     """
+     paths: list[str] = []
+ 
+-    if sys.platform == "darwin":
+-        # Homebrew on Apple Silicon (most common modern setup)
+-        paths.append("/opt/homebrew/opt/llvm/lib/libclang.dylib")
+-        # Homebrew versioned installs on Apple Silicon (sorted newest first)
+-        paths.extend(sorted(glob.glob("/opt/homebrew/Cellar/llvm/*/lib/libclang.dylib"), reverse=True))
+-        # Homebrew on Intel Macs
+-        paths.append("/usr/local/opt/llvm/lib/libclang.dylib")
+-        paths.extend(sorted(glob.glob("/usr/local/Cellar/llvm/*/lib/libclang.dylib"), reverse=True))
+-        # Xcode Command Line Tools
+-        paths.append("/Library/Developer/CommandLineTools/usr/lib/libclang.dylib")
+-        # Xcode.app (canonical path)
+-        paths.append(
+-            "/Applications/Xcode.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/lib/libclang.dylib"
+-        )
+-        # Xcode versioned app bundles (e.g. Xcode_16.2.app on GitHub Actions runners)
+-        paths.extend(
+-            sorted(
+-                glob.glob(
+-                    "/Applications/Xcode*.app/Contents/Developer/Toolchains"
+-                    "/XcodeDefault.xctoolchain/usr/lib/libclang.dylib"
+-                ),
+-                reverse=True,
+-            )
+-        )
+-        # xcrun-based discovery (works for any Xcode installation)
+-        paths.extend(_get_xcrun_libclang_paths())
+-
+-    elif sys.platform == "linux":
+-        # Debian/Ubuntu versioned LLVM packages (sorted newest first)
+-        paths.extend(sorted(glob.glob("/usr/lib/llvm-*/lib/libclang.so*"), reverse=True))
+-        # RHEL/Fedora/CentOS (64-bit) -- versioned names from clang-libs
+-        _add_versioned_so_paths(paths, "/usr/lib64")
+-        # Generic Linux -- also check versioned
+-        _add_versioned_so_paths(paths, "/usr/lib")
+-        paths.append("/usr/local/lib/libclang.so")
+-
+-    elif sys.platform == "win32":
+-        # Official LLVM installer (use env vars, not hardcoded paths)
+-        program_files = os.environ.get("PROGRAMFILES", r"C:\Program Files")
+-        program_files_x86 = os.environ.get("PROGRAMFILES(X86)", r"C:\Program Files (x86)")
+-        paths.append(os.path.join(program_files, "LLVM", "bin", "libclang.dll"))
+-        paths.append(os.path.join(program_files_x86, "LLVM", "bin", "libclang.dll"))
+-
+-        # Scoop package manager (per-user install)
+-        userprofile = os.environ.get("USERPROFILE", "")
+-        if userprofile:
+-            paths.append(os.path.join(userprofile, "scoop", "apps", "llvm", "current", "bin", "libclang.dll"))
+-
+-        # MSYS2 environments (default install location; MSYS2 does not expose
+-        # a reliable environment variable for its install dir outside MSYS2 shells)
+-        for msys2_env in ("mingw64", "ucrt64", "clang64"):
+-            paths.append(os.path.join("C:\\msys64", msys2_env, "bin", "libclang.dll"))
+-
+-    # pip install libclang: the PyPI package installs to site-packages/clang/native/
+-    try:
+-        import importlib.util
+-
+-        spec = importlib.util.find_spec("clang")
+-        if spec and spec.submodule_search_locations:
+-            native_dir = os.path.join(spec.submodule_search_locations[0], "native")
+-            if os.path.isdir(native_dir):
+-                lib_patterns = {"win32": "libclang*.dll", "darwin": "libclang*.dylib"}
+-                pattern = lib_patterns.get(sys.platform, "libclang*.so*")
+-                paths.extend(glob.glob(os.path.join(native_dir, pattern)))
+-    except (ImportError, ValueError):
+-        pass
++    paths.append("@libclangPath@")
+ 
+     return paths
+ 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 177ca5bf0cd1..f0999bf6cc46 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7549,6 +7549,8 @@ self: super: with self; {
 
   hdmedians = callPackage ../development/python-modules/hdmedians { };
 
+  headerkit = callPackage ../development/python-modules/headerkit { };
+
   headerparser = callPackage ../development/python-modules/headerparser { };
 
   heapdict = callPackage ../development/python-modules/heapdict { };
