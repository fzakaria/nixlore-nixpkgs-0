From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.wegtail-localize: cleanup
Date: Fri, 14 Nov 2025 09:32:12 +0000
Message-ID: <461519.patch.cf34409f3489@nixpkgs.nixlore.dev>
In-Reply-To: <461519@nixpkgs.nixlore.dev>
References: <461519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461519/commits/cf34409f34899e015b0df4369021b11b17a8446a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wagtail-localize/default.nix              | 46 +++++++++++--------
 1 file changed, 28 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/wagtail-localize/default.nix b/pkgs/development/python-modules/wagtail-localize/default.nix
index 459af94afac3..70d1be1957a9 100644
--- a/pkgs/development/python-modules/wagtail-localize/default.nix
+++ b/pkgs/development/python-modules/wagtail-localize/default.nix
@@ -1,19 +1,26 @@
 {
   lib,
   buildPythonPackage,
-  dj-database-url,
-  django,
-  django-rq,
-  fetchFromGitHub,
+
+  # build-system
   flit-core,
-  freezegun,
-  google-cloud-translate,
+
+  # dependencies
+  django,
   polib,
-  python,
-  pythonOlder,
   typing-extensions,
   wagtail,
   wagtail-modeladmin,
+
+  # optional-dependencies
+  google-cloud-translate,
+
+  # tests
+  dj-database-url,
+  django-rq,
+  fetchFromGitHub,
+  freezegun,
+  python,
 }:
 
 buildPythonPackage rec {
@@ -21,8 +28,6 @@ buildPythonPackage rec {
   version = "1.12.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     repo = "wagtail-localize";
     owner = "wagtail";
@@ -34,12 +39,16 @@ buildPythonPackage rec {
 
   dependencies = [
     django
-    wagtail
     polib
     typing-extensions
+    wagtail
     wagtail-modeladmin
   ];
 
+  optional-dependencies = {
+    google = [ google-cloud-translate ];
+  };
+
   nativeCheckInputs = [
     dj-database-url
     django-rq
@@ -47,21 +56,22 @@ buildPythonPackage rec {
     google-cloud-translate
   ];
 
-  optional-dependencies = {
-    google = [ google-cloud-translate ];
-  };
-
   checkPhase = ''
+    runHook preCheck
+
     # test_translate_html fails with later Beautifulsoup releases
     rm wagtail_localize/machine_translators/tests/test_dummy_translator.py
+
     ${python.interpreter} testmanage.py test
+
+    runHook postCheck
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Translation plugin for Wagtail CMS";
     homepage = "https://github.com/wagtail/wagtail-localize";
     changelog = "https://github.com/wagtail/wagtail-localize/blob/${src.tag}/CHANGELOG.md";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ sephi ];
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ sephi ];
   };
 }
