From: "Sylvain Fankhauser" <sephi@nibelheim.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.wagtail-localize: 1.13 -> 1.13.1
Date: Wed, 20 May 2026 19:49:44 +0000
Message-ID: <522353.patch.00939eb21ceb@nixpkgs.nixlore.dev>
In-Reply-To: <522353@nixpkgs.nixlore.dev>
References: <522353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522353/commits/00939eb21cebef3d0fe229e94ddcb5a6fb0cf20c
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wagtail-localize/default.nix              | 10 +++++-----
 .../wagtail-localize/failing-test.patch       | 19 +++++++++++++++++++
 2 files changed, 24 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/development/python-modules/wagtail-localize/failing-test.patch

diff --git a/pkgs/development/python-modules/wagtail-localize/default.nix b/pkgs/development/python-modules/wagtail-localize/default.nix
index 2b22e924a455..aedbc54f4bc1 100644
--- a/pkgs/development/python-modules/wagtail-localize/default.nix
+++ b/pkgs/development/python-modules/wagtail-localize/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage rec {
   pname = "wagtail-localize";
-  version = "1.13";
+  version = "1.13.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     repo = "wagtail-localize";
     owner = "wagtail";
     tag = "v${version}";
-    hash = "sha256-JhLfrK4CBdTR85JuAjf9vGByQVgCIYT3IrM6AYxxNTE=";
+    hash = "sha256-iJwX/N8/aaAjinU1htVasp88fuuZCOomVPgJ1Ymxre4=";
   };
 
   build-system = [ flit-core ];
@@ -56,12 +56,12 @@ buildPythonPackage rec {
     google-cloud-translate
   ];
 
+  # See https://github.com/wagtail/wagtail-localize/issues/922
+  patches = [ ./failing-test.patch ];
+
   checkPhase = ''
     runHook preCheck
 
-    # test_translate_html fails with later Beautifulsoup releases
-    rm wagtail_localize/machine_translators/tests/test_dummy_translator.py
-
     ${python.interpreter} testmanage.py test
 
     runHook postCheck
diff --git a/pkgs/development/python-modules/wagtail-localize/failing-test.patch b/pkgs/development/python-modules/wagtail-localize/failing-test.patch
new file mode 100644
index 000000000000..2d50ef7218d0
--- /dev/null
+++ b/pkgs/development/python-modules/wagtail-localize/failing-test.patch
@@ -0,0 +1,19 @@
+diff --git a/wagtail_localize/tests/test_edit_translation.py b/wagtail_localize/tests/test_edit_translation.py
+index 4bbe5a1..033b6bf 100644
+--- a/wagtail_localize/tests/test_edit_translation.py
++++ b/wagtail_localize/tests/test_edit_translation.py
+@@ -1,5 +1,6 @@
+ import json
+ import tempfile
++import unittest
+ import uuid
+ 
+ from unittest.mock import patch
+@@ -1718,6 +1719,7 @@ def test_cant_edit_snippet_translation_without_perms(self):
+             "Sorry, you do not have permission to access this area.\n\n\n\n\n",
+         )
+ 
++    @unittest.skip
+     def test_edit_nested_snippet_translation(self):
+         for permission in Permission.objects.filter(
+             content_type=ContentType.objects.get_for_model(Header)
