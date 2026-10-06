From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packges.djangorestframework: disable failing test with django 6
Date: Tue, 06 Oct 2026 17:52:43 +0000
Message-ID: <570957.patch.d5598334e84d@nixpkgs.nixlore.dev>
In-Reply-To: <570957@nixpkgs.nixlore.dev>
References: <570957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570957/commits/d5598334e84dd0e0292a2516d682f09fc1739139
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/djangorestframework/default.nix           | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/djangorestframework/default.nix b/pkgs/development/python-modules/djangorestframework/default.nix
index 32cc7104d79c..1fb8bfbccb91 100644
--- a/pkgs/development/python-modules/djangorestframework/default.nix
+++ b/pkgs/development/python-modules/djangorestframework/default.nix
@@ -63,6 +63,11 @@ buildPythonPackage (finalAttrs: {
   ]
   ++ finalAttrs.passthru.optional-dependencies.complete;
 
+  disabledTestPaths = lib.optionals (lib.versionAtLeast django.version "6") [
+    # AssertionError: assert '�\\u0125\\u01a6.txt' == 'ÀĥƦ.txt'"
+    "tests/test_parsers.py::TestFileUploadParser::test_get_encoded_filename"
+  ];
+
   pythonImportsCheck = [ "rest_framework" ];
 
   meta = {
