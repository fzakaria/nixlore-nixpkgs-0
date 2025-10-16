From: =?utf-8?q?Th=C3=A9o_Bori?= <theo1.bori@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rendercv: Fix render issue with pycache
Date: Thu, 16 Oct 2025 15:51:01 +0000
Message-ID: <452636.patch.b11352781800@nixpkgs.nixlore.dev>
In-Reply-To: <452636@nixpkgs.nixlore.dev>
References: <452636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452636/commits/b113527818001f80ea5d24d163265c3384488190
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rendercv/package.nix               |  4 ++++
 pkgs/by-name/re/rendercv/remove_pycache_copy.patch | 13 +++++++++++++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/by-name/re/rendercv/remove_pycache_copy.patch

diff --git a/pkgs/by-name/re/rendercv/package.nix b/pkgs/by-name/re/rendercv/package.nix
index 01c7872ff46c..107c12e4c3f0 100644
--- a/pkgs/by-name/re/rendercv/package.nix
+++ b/pkgs/by-name/re/rendercv/package.nix
@@ -64,6 +64,10 @@ python3Packages.buildPythonApplication rec {
 
   doCheck = true;
 
+  patches = [
+    ./remove_pycache_copy.patch
+  ];
+
   meta = {
     description = "Typst-based CV/resume generator";
     homepage = "https://rendercv.com";
diff --git a/pkgs/by-name/re/rendercv/remove_pycache_copy.patch b/pkgs/by-name/re/rendercv/remove_pycache_copy.patch
new file mode 100644
index 000000000000..b6ad6bf4e7f7
--- /dev/null
+++ b/pkgs/by-name/re/rendercv/remove_pycache_copy.patch
@@ -0,0 +1,13 @@
+diff --git a/./rendercv/renderer/renderer.py.orig b/./rendercv/renderer/renderer.py
+index 94c2ac0..97c18ea 100644
+--- a/./rendercv/renderer/renderer.py.orig
++++ b/./rendercv/renderer/renderer.py
+@@ -87,7 +87,7 @@ def copy_theme_files_to_output_directory(
+         except TypeError:
+             suffix = ""
+ 
+-        if suffix not in dont_copy_files_with_these_extensions:
++        if suffix not in dont_copy_files_with_these_extensions and theme_file.name != "__pycache__":
+             if theme_file.is_dir():
+                 shutil.copytree(
+                     str(theme_file),
