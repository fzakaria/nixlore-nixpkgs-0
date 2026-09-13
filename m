From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diffoscope: patch for crash when r2 is in PATH
Date: Sun, 13 Sep 2026 14:23:02 +0000
Message-ID: <562900.patch.0f2590fbc9e8@nixpkgs.nixlore.dev>
In-Reply-To: <562900@nixpkgs.nixlore.dev>
References: <562900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562900/commits/0f2590fbc9e8387563a854a58ec37ab4fe23e017
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: https://github.com/NixOS/nixpkgs/issues/553088

The patch cannot be sent upstream as-is because we also would need to fix
tests.
---
 pkgs/by-name/di/diffoscope/package.nix   |  5 ++---
 pkgs/by-name/di/diffoscope/radare2.patch | 26 ++++++++++++++++++++++++
 2 files changed, 28 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/di/diffoscope/radare2.patch

diff --git a/pkgs/by-name/di/diffoscope/package.nix b/pkgs/by-name/di/diffoscope/package.nix
index c4f28a3e6363..2263f209d1c4 100644
--- a/pkgs/by-name/di/diffoscope/package.nix
+++ b/pkgs/by-name/di/diffoscope/package.nix
@@ -128,6 +128,7 @@ python.pkgs.buildPythonApplication rec {
   patches = [
     ./androguard-4.1.4.patch
     ./ignore_links.patch
+    ./radare2.patch
   ];
 
   postPatch = ''
@@ -154,9 +155,7 @@ python.pkgs.buildPythonApplication rec {
   # otool
   # Other tools:
   # docx2txt (needs Debian's package called this, not the python package)
-  # radare2
-  # > FAILED tests/comparators/test_elf_decompiler.py::test_radare2_diff - KeyError: 'offset'
-  # > FAILED tests/comparators/test_macho_decompiler.py::test_radare2_diff - KeyError: 'offset'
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
