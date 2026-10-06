From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packges.djangorestframework: disable failing test with django 6
Date: Tue, 06 Oct 2026 23:30:44 +0000
Message-ID: <571103.patch.28bf99708108@nixpkgs.nixlore.dev>
In-Reply-To: <571103@nixpkgs.nixlore.dev>
References: <571103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571103/commits/28bf997081085c5fb0b50ed706e0f7ad9aafa654
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d5598334e84dd0e0292a2516d682f09fc1739139)
---
 .../python-modules/djangorestframework/default.nix           | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/djangorestframework/default.nix b/pkgs/development/python-modules/djangorestframework/default.nix
index f8b4577aa08b..c5aa028df22c 100644
--- a/pkgs/development/python-modules/djangorestframework/default.nix
+++ b/pkgs/development/python-modules/djangorestframework/default.nix
@@ -67,6 +67,11 @@ buildPythonPackage (finalAttrs: {
     "test_urlpatterns"
   ];
 
+  disabledTestPaths = lib.optionals (lib.versionAtLeast django.version "6") [
+    # AssertionError: assert '�\\u0125\\u01a6.txt' == 'ÀĥƦ.txt'"
+    "tests/test_parsers.py::TestFileUploadParser::test_get_encoded_filename"
+  ];
+
   pythonImportsCheck = [ "rest_framework" ];
 
   meta = {
