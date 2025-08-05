From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] python3Packages.youseedee: 0.6.0 -> 0.7.0
Date: Tue, 05 Aug 2025 02:52:29 +0000
Message-ID: <431074.patch.f7e5cf02720e@nixpkgs.nixlore.dev>
In-Reply-To: <431074@nixpkgs.nixlore.dev>
References: <431074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431074/commits/f7e5cf02720ed94bbeca84d291687619bc857812
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit was automatically generated using update-python-libraries.
---
 .../0001-use-packaged-unicode-data.patch      | 35 ++++++++-----------
 .../python-modules/youseedee/default.nix      |  6 ++--
 2 files changed, 18 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/python-modules/youseedee/0001-use-packaged-unicode-data.patch b/pkgs/development/python-modules/youseedee/0001-use-packaged-unicode-data.patch
index a1bc6fd92cc6..88a2e10b7096 100644
--- a/pkgs/development/python-modules/youseedee/0001-use-packaged-unicode-data.patch
+++ b/pkgs/development/python-modules/youseedee/0001-use-packaged-unicode-data.patch
@@ -1,33 +1,26 @@
 diff --git a/lib/youseedee/__init__.py b/lib/youseedee/__init__.py
-index 8db9c5f..9ad6618 100644
+index 5e73ef8..2cdbdd0 100644
 --- a/lib/youseedee/__init__.py
 +++ b/lib/youseedee/__init__.py
-@@ -38,12 +38,7 @@ UCD_URL = "https://unicode.org/Public/UCD/latest/ucd/UCD.zip"
+@@ -38,19 +38,12 @@ UCD_URL = "https://unicode.org/Public/UCD/latest/ucd/UCD.zip"
  
  def ucd_dir():
      """Return the directory where Unicode data is stored"""
--    ucddir = expanduser("~/.youseedee")
--    try:
--        os.mkdir(ucddir)
--    except FileExistsError:
--        pass
--    return ucddir
-+    return "@ucd_dir@"
+-    return Path(platformdirs.user_cache_dir("youseedee", ensure_exists=True))
++    return Path("@ucd_dir@")
  
  
- def up_to_date():
-@@ -65,14 +60,6 @@ def up_to_date():
- 
  def ensure_files():
      """Ensure the Unicode data files are downloaded and up to date, and download them if not"""
--    if not os.path.isfile(os.path.join(ucd_dir(), "UnicodeData.txt")):
--        download_files()
--    if not up_to_date():
--        # Remove the zip if it exists
--        zip_path = os.path.join(ucd_dir(), "UCD.zip")
--        if os.path.isfile(zip_path):
--            os.unlink(zip_path)
--        download_files()
-     return
+-    file_lock = FileLock(ucd_dir() / ".youseedee_ensure_files.lock")
+-    with file_lock:
+-        if not (ucd_dir() / "UnicodeData.txt").is_file():
+-            _download_files()
+-        if not _up_to_date():
+-            # Remove the zip if it exists
+-            (ucd_dir() / "UCD.zip").unlink(missing_ok=True)
+-            _download_files()
++    return
  
  
+ def _up_to_date():
diff --git a/pkgs/development/python-modules/youseedee/default.nix b/pkgs/development/python-modules/youseedee/default.nix
index 6117e329d62a..26b2bfe877be 100644
--- a/pkgs/development/python-modules/youseedee/default.nix
+++ b/pkgs/development/python-modules/youseedee/default.nix
@@ -7,17 +7,18 @@
   setuptools-scm,
   filelock,
   requests,
+  platformdirs,
   unicode-character-database,
 }:
 
 buildPythonPackage rec {
   pname = "youseedee";
-  version = "0.6.0";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-9w6yr28zq0LgOvMp5fCFaHGOwK4wbbDo/g1jH4Uky0E=";
+    hash = "sha256-b5gxBIr/mowzlG4/N0C22S1XTq0NAGTq1/+iMUfxD18=";
   };
 
   patches = [
@@ -36,6 +37,7 @@ buildPythonPackage rec {
   dependencies = [
     filelock
     requests
+    platformdirs
   ];
 
   # Package has no unit tests, but we can check an example as per README.rst:
