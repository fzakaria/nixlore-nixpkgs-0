From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rapidgzip: fix newer setuptools compiler API
Date: Sat, 10 Oct 2026 04:35:43 +0000
Message-ID: <572344.patch.170b51900fc7@nixpkgs.nixlore.dev>
In-Reply-To: <572344@nixpkgs.nixlore.dev>
References: <572344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572344/commits/170b51900fc767b77d5ad92ee04c1d2e98634461
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rapidgzip/default.nix            |  3 +++
 .../rapidgzip/setuptools-compiler-api.patch         | 13 +++++++++++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/development/python-modules/rapidgzip/setuptools-compiler-api.patch

diff --git a/pkgs/development/python-modules/rapidgzip/default.nix b/pkgs/development/python-modules/rapidgzip/default.nix
index 26bf7b15bb14..b3d0f94e5c07 100644
--- a/pkgs/development/python-modules/rapidgzip/default.nix
+++ b/pkgs/development/python-modules/rapidgzip/default.nix
@@ -17,6 +17,9 @@ buildPythonPackage rec {
     hash = "sha256-ixJPKbwS3kJJq4HoPlrTXmd0KhqP9Ky2G3TA2f2hwU4=";
   };
 
+  # Newer setuptools removed the dry_run compiler constructor argument.
+  patches = [ ./setuptools-compiler-api.patch ];
+
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail "setuptools >= 61.2, < 72" setuptools
diff --git a/pkgs/development/python-modules/rapidgzip/setuptools-compiler-api.patch b/pkgs/development/python-modules/rapidgzip/setuptools-compiler-api.patch
new file mode 100644
index 000000000000..04eaade85b8f
--- /dev/null
+++ b/pkgs/development/python-modules/rapidgzip/setuptools-compiler-api.patch
@@ -0,0 +1,13 @@
+diff --git a/nasm_extension/nasmcompiler.py b/nasm_extension/nasmcompiler.py
+--- a/nasm_extension/nasmcompiler.py
++++ b/nasm_extension/nasmcompiler.py
+@@ -30,7 +30,8 @@ class NasmCompiler(UnixCCompiler):
+ 
+     def __init__(self, verbose=0, dry_run=0, force=0):
+ 
+-        UnixCCompiler.__init__(self, verbose, dry_run, force)
++        UnixCCompiler.__init__(self, verbose=verbose, force=force)
++        self.dry_run = dry_run
+         self.set_executable("compiler", "nasm")
+ 
+     def _is_gcc(self, compiler_name):
