From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diffoscope: patch for crash when r2 is in PATH
Date: Fri, 18 Sep 2026 15:44:59 +0000
Message-ID: <564633.patch.6c6123ef1581@nixpkgs.nixlore.dev>
In-Reply-To: <564633@nixpkgs.nixlore.dev>
References: <564633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564633/commits/6c6123ef1581b43a319d4898f57f351ecf215c7f
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: https://github.com/NixOS/nixpkgs/issues/553088

The patch cannot be sent upstream as-is because we also would need to fix
tests.

(cherry picked from commit 0f2590fbc9e8387563a854a58ec37ab4fe23e017)
---
 pkgs/by-name/di/diffoscope/package.nix   |  7 ++-----
 pkgs/by-name/di/diffoscope/radare2.patch | 26 ++++++++++++++++++++++++
 2 files changed, 28 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/di/diffoscope/radare2.patch

diff --git a/pkgs/by-name/di/diffoscope/package.nix b/pkgs/by-name/di/diffoscope/package.nix
index 240847c959f5..ed57a4fb3175 100644
--- a/pkgs/by-name/di/diffoscope/package.nix
+++ b/pkgs/by-name/di/diffoscope/package.nix
@@ -125,6 +125,7 @@ python.pkgs.buildPythonApplication rec {
     ./ignore_links.patch
     # https://salsa.debian.org/reproducible-builds/diffoscope/-/merge_requests/166
     ./fix-tests-with-zipdetails-4.006.patch
+    ./radare2.patch
   ];
 
   postPatch = ''
@@ -156,11 +157,7 @@ python.pkgs.buildPythonApplication rec {
   # docx2txt <- makes tests broken:
   # > FAILED tests/comparators/test_docx.py::test_diff - IndexError: list index out of range
   # > FAILED tests/comparators/test_docx.py::test_compare_non_existing - AssertionError
-  # radare2
-  # > FAILED tests/comparators/test_elf_decompiler.py::test_ghidra_diff - IndexError: list index out of range
-  # > FAILED tests/comparators/test_elf_decompiler.py::test_radare2_diff - AssertionError
-  # > FAILED tests/comparators/test_macho_decompiler.py::test_ghidra_diff - assert 0 == 1
-  # > FAILED tests/comparators/test_macho_decompiler.py::test_radare2_diff - AssertionError
+  # radare2 (the exact output of the r2 version debian ships is expected, and our more recent version has a slightly different one)
   #
   # We filter automatically all packages for the host platform (some dependencies are not supported on Darwin, aarch64, etc.).
   # Packages which are marked broken for a platform are not automatically filtered to avoid accidentally removing them without noticing it.
diff --git a/pkgs/by-name/di/diffoscope/radare2.patch b/pkgs/by-name/di/diffoscope/radare2.patch
new file mode 100644
index 000000000000..0a51f4354a4e
--- /dev/null
+++ b/pkgs/by-name/di/diffoscope/radare2.patch
@@ -0,0 +1,26 @@
+Fix comparing ELF objects when r2 is in PATH
+
+https://github.com/radareorg/radare2/issues/21201 renamed the "offset" key of
+the json output diffoscope uses to "addr". As a result running diffoscope on an
+ELF object results in this error:
+KeyError: 'offset'
+
+This patch does not include the modifications to the test suite required to
+submit it upstream.
+
+Upstream issue: https://salsa.debian.org/reproducible-builds/diffoscope/-/work_items/432
+
+diff --git a/diffoscope/comparators/decompile.py b/diffoscope/comparators/decompile.py
+index bf85deb9..f6a5564f 100644
+--- a/diffoscope/comparators/decompile.py
++++ b/diffoscope/comparators/decompile.py
+@@ -242,6 +242,9 @@ class AsmFunction(File):
+ 
+     @property
+     def offset(self):
++        if "addr" in self.data_dict:
++            return self.data_dict["addr"]
++        # backward compat with r2 version < 5.9.0
+         return self.data_dict["offset"]
+ 
+     @property
