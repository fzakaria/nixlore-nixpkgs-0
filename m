From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.awesome-slugify: drop
Date: Wed, 03 Jun 2026 15:39:40 +0000
Message-ID: <527630.patch.a40b1f6d99d7@nixpkgs.nixlore.dev>
In-Reply-To: <527630@nixpkgs.nixlore.dev>
References: <527630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527630/commits/a40b1f6d99d7b8e05a20097d6916b925f3244c98
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../awesome-slugify/default.nix               | 43 -------------------
 .../slugify_filename_test.patch               | 13 ------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 4 files changed, 1 insertion(+), 58 deletions(-)
 delete mode 100644 pkgs/development/python-modules/awesome-slugify/default.nix
 delete mode 100644 pkgs/development/python-modules/awesome-slugify/slugify_filename_test.patch

diff --git a/pkgs/development/python-modules/awesome-slugify/default.nix b/pkgs/development/python-modules/awesome-slugify/default.nix
deleted file mode 100644
index 30d1ebca1044..000000000000
--- a/pkgs/development/python-modules/awesome-slugify/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  unidecode,
-  regex,
-  unittestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "awesome-slugify";
-  version = "1.6.5";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0wgxrhr8s5vk2xmcz9s1z1aml4ppawmhkbggl9rp94c747xc7pmv";
-  };
-
-  prePatch = ''
-    substituteInPlace setup.py \
-        --replace 'Unidecode>=0.04.14,<0.05' 'Unidecode>=0.04.14'
-  '';
-
-  patches = [
-    ./slugify_filename_test.patch # fixes broken test by new unidecode
-  ];
-
-  propagatedBuildInputs = [
-    unidecode
-    regex
-  ];
-
-  nativeCheckInputs = [ unittestCheckHook ];
-
-  meta = {
-    homepage = "https://github.com/dimka665/awesome-slugify";
-    description = "Python flexible slugify function";
-    license = lib.licenses.gpl3;
-    platforms = lib.platforms.all;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/development/python-modules/awesome-slugify/slugify_filename_test.patch b/pkgs/development/python-modules/awesome-slugify/slugify_filename_test.patch
deleted file mode 100644
index 3283d76eae05..000000000000
--- a/pkgs/development/python-modules/awesome-slugify/slugify_filename_test.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git i/slugify/tests.py w/slugify/tests.py
-index 4c9fa1c..3e14328 100644
---- i/slugify/tests.py
-+++ w/slugify/tests.py
-@@ -57,7 +57,7 @@ class PredefinedSlugifyTestCase(unittest.TestCase):
-         self.assertEqual(slugify_url('The Über article'), 'uber-article')
- 
-     def test_slugify_filename(self):
--        self.assertEqual(slugify_filename(u'Дrаft №2.txt'), u'Draft_2.txt')
-+        self.assertEqual(slugify_filename(u'Дrаft №2.txt'), u'Draft_No._2.txt')
- 
- 
- class ToLowerTestCase(unittest.TestCase):
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index f038db61d384..d113ecb465d9 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -100,6 +100,7 @@ mapAliases {
   audio-metadata = throw "'audio-metadata' has been removed as it's unmaintained since 2020"; # Added 2026-03-12
   autotrash = throw "'autotrash' has been renamed to/replaced by 'super.pkgs.autotrash'"; # Converted to throw 2025-10-29
   av_13 = throw "'av_13' has been renamed to/replaced by 'av'"; # Added 2026-02-01
+  awesome-slugify = throw "'awesome-slugify' has been removed as it was unmaintained upstream"; # Added 2026-06-14
   Babel = throw "'Babel' has been renamed to/replaced by 'babel'"; # Converted to throw 2025-10-29
   backports-functools-lru-cache = throw "'backports-functools-lru-cache' has been removed from nixpkgs as it was not longer used in python2"; # Added 2026-01-14
   backports_shutil_get_terminal_size = throw "'backports_shutil_get_terminal_size' has been renamed to/replaced by 'backports-shutil-get-terminal-size'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 42f7e233afab..48699eac83a0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1343,8 +1343,6 @@ self: super: with self; {
 
   awacs = callPackage ../development/python-modules/awacs { };
 
-  awesome-slugify = callPackage ../development/python-modules/awesome-slugify { };
-
   awesomeversion = callPackage ../development/python-modules/awesomeversion { };
 
   awkward = callPackage ../development/python-modules/awkward { };
