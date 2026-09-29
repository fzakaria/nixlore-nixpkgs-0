From: "Jairo Llopis" <yajo.sk8@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cutekit: init at 0.12.0
Date: Tue, 29 Sep 2026 11:36:48 +0000
Message-ID: <568230.patch.c7252f32337e@nixpkgs.nixlore.dev>
In-Reply-To: <568230@nixpkgs.nixlore.dev>
References: <568230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568230/commits/c7252f32337eec2086db08bb1307ac9a24af7ac0
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cutekit is the package manager and build system of
cute.engineering, used by its C++ module-based projects (cat, karm,
...). It is packaged from the upstream codeberg repository, matching
the PyPI sdist, with pytest coverage.

The Nix build sandbox lacks /etc/os-release, so a patch makes
cutekit's uname() fall back to a stub. The two test_init.py cases
writing into the read-only source tree are skipped. cutekit finds
its toolchain on PATH, as upstream intends.

Assisted-by: Goose + GLM 5.3 Flash
---
 .../cu/cutekit/os-release-fallback.patch      | 17 ++++++
 pkgs/by-name/cu/cutekit/package.nix           | 55 +++++++++++++++++++
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/cu/cutekit/os-release-fallback.patch
 create mode 100644 pkgs/by-name/cu/cutekit/package.nix

diff --git a/pkgs/by-name/cu/cutekit/os-release-fallback.patch b/pkgs/by-name/cu/cutekit/os-release-fallback.patch
new file mode 100644
index 000000000000..16a829462979
--- /dev/null
+++ b/pkgs/by-name/cu/cutekit/os-release-fallback.patch
@@ -0,0 +1,17 @@
+diff --git a/cutekit/shell.py b/cutekit/shell.py
+index 215fb33..a58e8bf 100644
+--- a/cutekit/shell.py
++++ b/cutekit/shell.py
+@@ -42,7 +42,11 @@ def uname() -> Uname:
+     un = platform.uname()
+ 
+     if un.system == "Linux" and hasattr(platform, "freedesktop_os_release"):
+-        distrib = platform.freedesktop_os_release()
++        # The sandbox may lack /etc/os-release; assume NixOS then.
++        try:
++            distrib = platform.freedesktop_os_release()
++        except OSError:
++            distrib = {"NAME": "NixOS"}
+     else:
+         distrib = {"NAME": "Unknown"}
+ 
diff --git a/pkgs/by-name/cu/cutekit/package.nix b/pkgs/by-name/cu/cutekit/package.nix
new file mode 100644
index 000000000000..446c76efb480
--- /dev/null
+++ b/pkgs/by-name/cu/cutekit/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  llvmPackages_22,
+  fetchFromCodeberg,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "cutekit";
+  version = "0.12.0";
+  pyproject = true;
+
+  src = fetchFromCodeberg {
+    owner = "cute-engineering";
+    repo = "cutekit";
+    rev = finalAttrs.version;
+    hash = "sha256-Qbt+xd/g1ca3Ufc8dp6ouYxf57VUuwS//h3nptXKv4M=";
+  };
+
+  patches = [ ./os-release-fallback.patch ];
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
+    dataclasses-json
+    graphviz
+    markdown
+    tomli-w
+  ];
+
+  # cutekit resolves its toolchain (clang++, llvm-ar, clang-scan-deps,
+  # ninja, pkg-config) from PATH at run time, as upstream intends.
+  nativeCheckInputs = [ llvmPackages_22.clangUseLLVM ] ++ (with python3Packages; [ pytestCheckHook ]);
+
+  pytestFlags = [
+    "-p"
+    "no:cacheprovider"
+    "tests"
+  ];
+  # These create projects under tests/ in the source tree, which is
+  # read-only in the Nix sandbox.
+  disabledTestPaths = [ "tests/test_init.py" ];
+
+  # Upstream pins graphviz~=0.20.1; nixpkgs ships 0.21, which is
+  # backwards-compatible with its API.
+  dontCheckRuntimeDeps = true;
+
+  meta = {
+    description = "A package manager and build system for low-level projects";
+    homepage = "https://codeberg.org/cute-engineering/cutekit";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ yajo ];
+  };
+})
