From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-mptt: 0.17 -> 0.18
Date: Sat, 30 Aug 2025 23:14:16 +0000
Message-ID: <438749.patch.070e54bf8d45@nixpkgs.nixlore.dev>
In-Reply-To: <438749@nixpkgs.nixlore.dev>
References: <438749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438749/commits/070e54bf8d4559acf29de588463a0a666a47dcd7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/django-mptt/django-mptt/compare/0.17...0.18
---
 .../python-modules/django-mptt/default.nix    | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/django-mptt/default.nix b/pkgs/development/python-modules/django-mptt/default.nix
index 43d4739fa016..5cd5b63a76dc 100644
--- a/pkgs/development/python-modules/django-mptt/default.nix
+++ b/pkgs/development/python-modules/django-mptt/default.nix
@@ -5,18 +5,21 @@
   hatchling,
   django,
   django-js-asset,
+  model-bakery,
+  pytestCheckHook,
+  pytest-django,
 }:
 
 buildPythonPackage rec {
   pname = "django-mptt";
-  version = "0.17";
+  version = "0.18";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "django-mptt";
     repo = "django-mptt";
     rev = version;
-    hash = "sha256-fsVGwqlSZcBGXisbxTNGSwiuDOJ3DFV6MnB4h6OxkMA=";
+    hash = "sha256-UJQwjOde0DkG/Pa/pd2htnp4KEn5KwYAo8GP5A7/h+I=";
   };
 
   build-system = [ hatchling ];
@@ -28,8 +31,16 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "mptt" ];
 
-  # No pytest checks, since they depend on model_mommy, which is deprecated
-  doCheck = false;
+  nativeCheckInputs = [
+    model-bakery
+    pytestCheckHook
+    pytest-django
+  ];
+
+  preCheck = ''
+    export DJANGO_SETTINGS_MODULE=tests.settings
+    export PYTHONPATH=$(pwd)/tests:$PYTHONPATH
+  '';
 
   meta = with lib; {
     description = "Utilities for implementing a modified pre-order traversal tree in Django";
