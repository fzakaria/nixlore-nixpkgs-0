From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clang-repl-kernel: init at 1.6.27
Date: Fri, 19 Sep 2025 16:20:07 +0000
Message-ID: <444390.patch.07bc8504e735@nixpkgs.nixlore.dev>
In-Reply-To: <444390@nixpkgs.nixlore.dev>
References: <444390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444390/commits/07bc8504e7352fb58d8e24515b47621c66953b9a
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../clang-repl-kernel/default.nix             | 78 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 80 insertions(+)
 create mode 100644 pkgs/development/python-modules/clang-repl-kernel/default.nix

diff --git a/pkgs/development/python-modules/clang-repl-kernel/default.nix b/pkgs/development/python-modules/clang-repl-kernel/default.nix
new file mode 100644
index 000000000000..73775787bd55
--- /dev/null
+++ b/pkgs/development/python-modules/clang-repl-kernel/default.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  ipykernel,
+  pexpect,
+  llvmPackages,
+}:
+
+buildPythonPackage {
+  pname = "clang-repl-kernel";
+  version = "unstable-2025-05-05";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pmanstet";
+    repo = "clang_repl_kernel";
+    rev = "0dc16d21abd6f0dd2f7e3a728e90a9dcc7d3e949";
+    hash = "sha256-Bv8a2rpPXceaHxXWTJ/80vIckfytez9c3Myqnu4r4l4=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    ipykernel
+    pexpect
+  ];
+
+  propagatedBuildInputs = [ llvmPackages.clang-tools ];
+
+  postPatch = ''
+    # Drop heavy, UI-only deps from project dependencies
+    substituteInPlace pyproject.toml \
+      --replace-fail '"jupyter-console",' "" \
+      --replace-fail '"notebook",' ""
+  '';
+
+  postInstall = ''
+      # Nix-wrap will add PATH/PYTHONPATH automatically to Python scripts in $out/bin.
+
+      mkdir -p "$out/bin"
+
+      cat > "$out/bin/clang-repl-kernel-start" <<'SH'
+    #!/usr/bin/env python3
+    import sys
+    import runpy
+
+    # Reconstruct sys.argv for the target module
+    sys.argv = ['clang_repl', '-f'] + sys.argv[1:]
+
+    # Programmatically execute `python -m clang_repl`
+    runpy.run_module('clang_repl', run_name='__main__')
+    SH
+
+      chmod +x $out/bin/clang-repl-kernel-start
+
+      mkdir -p $out/share/jupyter/kernels/clang-repl
+
+      cat > $out/share/jupyter/kernels/clang-repl/kernel.json <<EOF
+    {
+      "argv": ["$out/bin/clang-repl-kernel-start", "{connection_file}"],
+      "display_name": "Clang-Repl (C++20)",
+      "language": "c++"
+    }
+    EOF
+  '';
+
+  pythonImportsCheck = [ "clang_repl" ];
+
+  meta = {
+    description = "Minimal Jupyter kernel that wraps LLVM's clang-repl";
+    homepage = "https://github.com/pmanstet/clang_repl_kernel";
+    license = lib.licenses.cc0;
+    maintainers = [ lib.maintainers.romildo ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c6c1c9dc3839..d5c237b39c9e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2594,6 +2594,8 @@ self: super: with self; {
 
   ckzg = callPackage ../development/python-modules/ckzg { };
 
+  clang-repl-kernel = callPackage ../development/python-modules/clang-repl-kernel { };
+
   clarabel = callPackage ../development/python-modules/clarabel { };
 
   clarifai = callPackage ../development/python-modules/clarifai { };
