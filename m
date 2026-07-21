From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-phonenumber-field: 8.4.0 -> 8.5.0
Date: Tue, 21 Jul 2026 21:08:18 +0000
Message-ID: <544344.patch.8e2d570c48bf@nixpkgs.nixlore.dev>
In-Reply-To: <544344@nixpkgs.nixlore.dev>
References: <544344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544344/commits/8e2d570c48bff60b5aaa6cb36d6236e8085ca0b7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/django-phonenumber-field/django-phonenumber-field/releases/tag/8.5.0
---
 .../django-phonenumber-field/default.nix      | 55 ++++++++++---------
 1 file changed, 30 insertions(+), 25 deletions(-)

diff --git a/pkgs/development/python-modules/django-phonenumber-field/default.nix b/pkgs/development/python-modules/django-phonenumber-field/default.nix
index c568853b5186..a0fca5c7e68f 100644
--- a/pkgs/development/python-modules/django-phonenumber-field/default.nix
+++ b/pkgs/development/python-modules/django-phonenumber-field/default.nix
@@ -9,56 +9,61 @@
   phonenumbers,
   phonenumberslite,
   python,
+  pytestCheckHook,
+  pytest-django,
   setuptools-scm,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "django-phonenumber-field";
-  version = "8.4.0";
+  version = "8.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "stefanfoulis";
+    owner = "django-phonenumber-field";
     repo = "django-phonenumber-field";
-    tag = version;
-    hash = "sha256-k6r+yy1o7pFJx/9yxI5AbsfRPIhycAc0oXBHyV0GHec=";
+    tag = finalAttrs.version;
+    hash = "sha256-hTrW7QeZPBsln9iHh9sV7JMQxdJ9cFcAq4ETyhxFGv0=";
   };
 
+  nativeBuildInputs = [ gettext ];
+
   build-system = [ setuptools-scm ];
 
   # Upstream doesn't put phonenumbers in dependencies but the package doesn't
   # make sense without either of the two optional dependencies. Since, in
   # Nixpkgs, phonenumberslite depends on phonenumbers, add the latter
   # unconditionally.
-  dependencies = [ django ] ++ optional-dependencies.phonenumbers;
-
-  nativeCheckInputs = [
-    babel
-    djangorestframework
-  ];
-
-  nativeBuildInputs = [ gettext ];
-
-  pythonImportsCheck = [ "phonenumber_field" ];
+  dependencies = [ django ] ++ finalAttrs.passthru.optional-dependencies.phonenumbers;
 
-  checkPhase = ''
-    ${python.interpreter} -m django test --settings tests.settings
-  '';
+  optional-dependencies = {
+    babel = [ babel ];
+    phonenumbers = [ phonenumbers ];
+    phonenumberslite = [ phonenumberslite ];
+  };
 
   preBuild = ''
     ${python.interpreter} -m django compilemessages
   '';
 
-  optional-dependencies = {
-    phonenumbers = [ phonenumbers ];
-    phonenumberslite = [ phonenumberslite ];
-  };
+  nativeCheckInputs = [
+    djangorestframework
+    pytestCheckHook
+    pytest-django
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
+
+  preCheck = ''
+    export DJANGO_SETTINGS_MODULE=tests.settings
+  '';
+
+  pythonImportsCheck = [ "phonenumber_field" ];
 
   meta = {
     description = "Django model and form field for normalised phone numbers using python-phonenumbers";
-    homepage = "https://github.com/stefanfoulis/django-phonenumber-field/";
-    changelog = "https://github.com/stefanfoulis/django-phonenumber-field/releases/tag/${src.tag}";
+    homepage = "https://github.com/django-phonenumber-field/django-phonenumber-field";
+    changelog = "https://github.com/django-phonenumber-field/django-phonenumber-field/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ sephi ];
   };
-}
+})
