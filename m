From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diffoscope: 329 -> 331
Date: Sat, 26 Sep 2026 14:11:37 +0000
Message-ID: <567175.patch.8bfcec0f1e7f@nixpkgs.nixlore.dev>
In-Reply-To: <567175@nixpkgs.nixlore.dev>
References: <567175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567175/commits/8bfcec0f1e7fe9ce17891026d4700bbebe6f6e3f
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
- https://diffoscope.org/news/diffoscope-330-released/
- https://diffoscope.org/news/diffoscope-331-released/
---
 pkgs/by-name/di/diffoscope/package.nix   |  5 ++---
 pkgs/by-name/di/diffoscope/radare2.patch | 26 ------------------------
 2 files changed, 2 insertions(+), 29 deletions(-)
 delete mode 100644 pkgs/by-name/di/diffoscope/radare2.patch

diff --git a/pkgs/by-name/di/diffoscope/package.nix b/pkgs/by-name/di/diffoscope/package.nix
index 2263f209d1c4..69289fed16b0 100644
--- a/pkgs/by-name/di/diffoscope/package.nix
+++ b/pkgs/by-name/di/diffoscope/package.nix
@@ -112,12 +112,12 @@ in
 # Note: when upgrading this package, please run the list-missing-tools.sh script as described below!
 python.pkgs.buildPythonApplication rec {
   pname = "diffoscope";
-  version = "329";
+  version = "331";
   pyproject = true;
 
   src = fetchurl {
     url = "https://diffoscope.org/archive/diffoscope-${version}.tar.bz2";
-    hash = "sha256-UPe+Mko9r4qoSTPbDurF64aZgmPLizV8iK2UlCfyfxk=";
+    hash = "sha256-x1Sc1S3PER3m1+maUZjDofoGqiOoYIm2Oso7Q5NKNtw=";
   };
 
   outputs = [
@@ -128,7 +128,6 @@ python.pkgs.buildPythonApplication rec {
   patches = [
     ./androguard-4.1.4.patch
     ./ignore_links.patch
-    ./radare2.patch
   ];
 
   postPatch = ''
diff --git a/pkgs/by-name/di/diffoscope/radare2.patch b/pkgs/by-name/di/diffoscope/radare2.patch
deleted file mode 100644
index 0a51f4354a4e..000000000000
--- a/pkgs/by-name/di/diffoscope/radare2.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-Fix comparing ELF objects when r2 is in PATH
-
-https://github.com/radareorg/radare2/issues/21201 renamed the "offset" key of
-the json output diffoscope uses to "addr". As a result running diffoscope on an
-ELF object results in this error:
-KeyError: 'offset'
-
-This patch does not include the modifications to the test suite required to
-submit it upstream.
-
-Upstream issue: https://salsa.debian.org/reproducible-builds/diffoscope/-/work_items/432
-
-diff --git a/diffoscope/comparators/decompile.py b/diffoscope/comparators/decompile.py
-index bf85deb9..f6a5564f 100644
---- a/diffoscope/comparators/decompile.py
-+++ b/diffoscope/comparators/decompile.py
-@@ -242,6 +242,9 @@ class AsmFunction(File):
- 
-     @property
-     def offset(self):
-+        if "addr" in self.data_dict:
-+            return self.data_dict["addr"]
-+        # backward compat with r2 version < 5.9.0
-         return self.data_dict["offset"]
- 
-     @property
