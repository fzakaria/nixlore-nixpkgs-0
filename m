From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/39] python3Packages.django-compressor: remove calmjs from tests
Date: Thu, 02 Jul 2026 11:06:58 +0000
Message-ID: <537770.patch.dc36382bc151@nixpkgs.nixlore.dev>
In-Reply-To: <537770@nixpkgs.nixlore.dev>
References: <537770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537770/commits/dc36382bc151e00efff13e73d71ec067bc095003
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The calmjs library is very stuck on pkg_resources, which has been removed
in setuptools 82. Older versions cannot be propagated in the python
package set.
---
 pkgs/development/python-modules/django-compressor/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-compressor/default.nix b/pkgs/development/python-modules/django-compressor/default.nix
index eedf03e28863..6e1686fe0b8b 100644
--- a/pkgs/development/python-modules/django-compressor/default.nix
+++ b/pkgs/development/python-modules/django-compressor/default.nix
@@ -15,7 +15,6 @@
   # tests
   beautifulsoup4,
   brotli,
-  calmjs,
   csscompressor,
   django-sekizai,
   jinja2,
@@ -52,7 +51,6 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     beautifulsoup4
     brotli
-    calmjs
     csscompressor
     django-sekizai
     jinja2
@@ -68,6 +66,8 @@ buildPythonPackage rec {
   disabledTests = [
     # we set mtime to 1980-01-02
     "test_css_mtimes"
+    # calmjs removed from test deps, because it requires pkg_resources at runtime
+    "test_calmjs_filter"
   ];
 
   pythonImportsCheck = [ "compressor" ];
