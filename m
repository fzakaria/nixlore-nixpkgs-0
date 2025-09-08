From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.osxphotos: 0.72.1 -> 0.72.3, fix build
Date: Mon, 08 Sep 2025 19:25:06 +0000
Message-ID: <441280.patch.94dab7f99009@nixpkgs.nixlore.dev>
In-Reply-To: <441280@nixpkgs.nixlore.dev>
References: <441280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441280/commits/94dab7f99009ce2e182dc358f4cd27573eded5e9
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/osxphotos/default.nix      | 26 +++++++++++--------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/osxphotos/default.nix b/pkgs/development/python-modules/osxphotos/default.nix
index 7c728b002db2..cada6ab453e3 100644
--- a/pkgs/development/python-modules/osxphotos/default.nix
+++ b/pkgs/development/python-modules/osxphotos/default.nix
@@ -5,10 +5,12 @@
   fetchFromGitHub,
   setuptools,
 
+  beautifulsoup4,
   bitmath,
   bpylist2,
   click,
   mako,
+  markdown2,
   more-itertools,
   objexplore,
   packaging,
@@ -26,32 +28,37 @@
   textx,
   toml,
   tzdata,
+  utitools,
+  whenever,
   wrapt,
   wurlitzer,
   xdg-base-dirs,
-
+  # tests
   pytestCheckHook,
   pytest-mock,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
   pname = "osxphotos";
-  version = "0.72.1";
+  version = "0.72.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "RhetTbull";
     repo = "osxphotos";
     tag = "v${version}";
-    hash = "sha256-6BUdF2l/C0Zim7ei/t4DKs4RUIDMWikhZmhattYrXmg=";
+    hash = "sha256-SD7iJCoZRKhaEAyocCJdOZhDPiBZve2EKgFqdizNeYc=";
   };
 
   build-system = [ setuptools ];
   dependencies = [
+    beautifulsoup4
     bitmath
     bpylist2
     click
     mako
+    markdown2
     more-itertools
     objexplore
     packaging
@@ -69,6 +76,8 @@ buildPythonPackage rec {
     textx
     toml
     tzdata
+    utitools
+    whenever
     wrapt
     wurlitzer
     xdg-base-dirs
@@ -78,6 +87,7 @@ buildPythonPackage rec {
     "mako"
     "more-itertools"
     "objexplore"
+    "rich"
     "textx"
     "tenacity"
   ];
@@ -86,20 +96,14 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     pytest-mock
+    writableTmpDirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
-  disabledTestPaths = [ "tests/test_comments.py" ];
   disabledTests = [
-    "test_iphoto_info"
+    "test_datetime_naive_to_local"
     "test_from_to_date_tz"
     "test_function_url"
     "test_get_local_tz"
-    "test_datetime_naive_to_local"
-    "test_from_to_date_tz"
     "test_query_from_to_date_alt_location"
     "test_query_function_url"
   ];
