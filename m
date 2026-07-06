From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.pycurl: 7.45.6 -> 7.46.0
Date: Mon, 06 Jul 2026 19:26:55 +0000
Message-ID: <539051.patch.3bf491eab582@nixpkgs.nixlore.dev>
In-Reply-To: <539051@nixpkgs.nixlore.dev>
References: <539051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539051/commits/3bf491eab582d3cfd44a354141bb8f67a8e7e20c
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pycurl/pycurl/blob/REL_7_46_0/ChangeLog
(cherry picked from commit 527b10263179b75f9ad1f71aa2e74ad3a2641651)
---
 .../python-modules/pycurl/default.nix         | 37 ++++---------------
 1 file changed, 7 insertions(+), 30 deletions(-)

diff --git a/pkgs/development/python-modules/pycurl/default.nix b/pkgs/development/python-modules/pycurl/default.nix
index 49be840bf8f9..e37e001a3419 100644
--- a/pkgs/development/python-modules/pycurl/default.nix
+++ b/pkgs/development/python-modules/pycurl/default.nix
@@ -4,19 +4,19 @@
   buildPythonPackage,
   isPyPy,
   fetchFromGitHub,
-  fetchpatch,
   curl,
   openssl,
   bottle,
   pytestCheckHook,
   flaky,
   flask,
+  numpy,
   setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "pycurl";
-  version = "7.45.6";
+  version = "7.46.0";
   pyproject = true;
 
   disabled = isPyPy; # https://github.com/pycurl/pycurl/issues/208
@@ -25,24 +25,9 @@ buildPythonPackage rec {
     owner = "pycurl";
     repo = "pycurl";
     tag = "REL_${lib.replaceStrings [ "." ] [ "_" ] version}";
-    hash = "sha256-M4rO0CaI2SmjdJVS7hWnJZrL72WvayB4aKn707KoNiQ=";
+    hash = "sha256-F40bJ7TYFK2dVkDJGGxl7XV46fKmjwvUYYulcwGL6hk=";
   };
 
-  patches = [
-    # curl 8.16 compatibility
-    (fetchpatch {
-      url = "https://github.com/pycurl/pycurl/commit/eb7f52eeef85feb6c117678d52803050bbdd7bc8.patch";
-      hash = "sha256-hdwazS7R9duuMd/7S3SNAxVcToo3GhtyWu/1Q6qTMYc=";
-    })
-    # curl 8.17+ compatibility
-    # https://github.com/pycurl/pycurl/pull/909
-    (fetchpatch {
-      name = "pycurl-8.17.0-compat.patch";
-      url = "https://github.com/pycurl/pycurl/commit/ea92e3ca230a3ff3d464cb6816102fa157177aca.patch";
-      hash = "sha256-kmlsG0SFfS9FdRNp8pPgudcWK6hSyD9x5oAedZLgBcY=";
-    })
-  ];
-
   preConfigure = ''
     substituteInPlace setup.py \
       --replace-fail '--static-libs' '--libs'
@@ -64,6 +49,7 @@ buildPythonPackage rec {
     bottle
     flaky
     flask
+    numpy
     pytestCheckHook
   ];
 
@@ -90,24 +76,15 @@ buildPythonPackage rec {
     "test_libcurl_ssl_gnutls"
     # AssertionError: assert 'crypto' in ['curl']
     "test_ssl_in_static_libs"
-    # https://github.com/pycurl/pycurl/issues/819
-    "test_multi_socket_select"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # https://github.com/pycurl/pycurl/issues/729
-    "test_easy_pause_unpause"
-    "test_multi_socket_action"
+    # expected socketp to be None again after unassign()
+    "test_clear_via_assign_none_inside_callback_resets_socketp"
+    "test_multi_unassign_inside_socket_callback"
   ]
   ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
     # Fatal Python error: Segmentation fault
     "cadata_test"
   ];
 
-  disabledTestPaths = [
-    # https://github.com/pycurl/pycurl/issues/856
-    "tests/multi_test.py"
-  ];
-
   meta = {
     description = "Python Interface To The cURL library";
     homepage = "http://pycurl.io/";
