From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.django-js-reverse: 0.10.1-b1 -> 0.10.2
Date: Sun, 21 Sep 2025 07:15:23 +0000
Message-ID: <444877.patch.689bdd159f30@nixpkgs.nixlore.dev>
In-Reply-To: <444877@nixpkgs.nixlore.dev>
References: <444877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444877/commits/689bdd159f3057d795cd096070ae130dc60d9b98
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/vintasoftware/django-js-reverse/releases/tag/v0.10.2
---
 .../django-js-reverse/default.nix             | 34 +++++++++++--------
 1 file changed, 20 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/django-js-reverse/default.nix b/pkgs/development/python-modules/django-js-reverse/default.nix
index 49a6e3cb6b5b..7d6af395b703 100644
--- a/pkgs/development/python-modules/django-js-reverse/default.nix
+++ b/pkgs/development/python-modules/django-js-reverse/default.nix
@@ -1,37 +1,42 @@
 {
   lib,
   buildPythonPackage,
-  pythonAtLeast,
-  fetchFromGitHub,
-  python,
   django,
-  packaging,
+  fetchFromGitHub,
   nodejs,
+  packaging,
+  python,
+  setuptools,
   six,
 }:
 
 buildPythonPackage rec {
   pname = "django-js-reverse";
-  version = "0.10.1-b1";
-  format = "setuptools";
+  version = "0.10.2";
+  pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "BITSOLVER";
+    owner = "vintasoftware";
     repo = "django-js-reverse";
-    rev = version;
-    hash = "sha256-i78UsxVwxyDAc8LrOVEXLG0tdidoQhvUx7GvPDaH0KY=";
+    tag = "v${version}";
+    hash = "sha256-0S1g8tLWaJVV2QGPeiBOevhz9f0ueINxA9HOcnXuyYg=";
   };
 
-  propagatedBuildInputs = [ django ] ++ lib.optionals (pythonAtLeast "3.7") [ packaging ];
+  build-system = [ setuptools ];
 
-  # Js2py is needed for tests but it's unmaintained and insecure
-  doCheck = false;
+  dependencies = [
+    django
+    packaging
+  ];
 
   nativeCheckInputs = [
     nodejs
     six
   ];
 
+  # Js2py is needed for tests but it's unmaintained and insecure
+  doCheck = false;
+
   checkPhase = ''
     ${python.interpreter} django_js_reverse/tests/unit_tests.py
   '';
@@ -39,8 +44,9 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "django_js_reverse" ];
 
   meta = with lib; {
-    description = "Javascript url handling for Django that doesn't hurt";
-    homepage = "https://django-js-reverse.readthedocs.io/en/latest/";
+    description = "Javascript URL handling for Django";
+    homepage = "https://django-js-reverse.readthedocs.io/";
+    changelog = "https://github.com/vintasoftware/django-js-reverse/releases/tag/${src.tag}";
     license = licenses.mit;
     maintainers = with maintainers; [ ambroisie ];
   };
