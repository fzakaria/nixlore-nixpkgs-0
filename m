From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] python3Packages.strawberry-graphql-django: 0.86.5 -> 0.96.3
Date: Sat, 21 Nov 2026 22:09:15 +0000
Message-ID: <591501.patch.f0848b8b2077@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/f0848b8b20778e322bc758dc20049946b97f0d96
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/strawberry-graphql/strawberry-django/blob/0.96.3/CHANGELOG.md
---
 .../python-modules/strawberry-graphql-django/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/strawberry-graphql-django/default.nix b/pkgs/development/python-modules/strawberry-graphql-django/default.nix
index b5ffc13b5fc8..4ce14159e4f3 100644
--- a/pkgs/development/python-modules/strawberry-graphql-django/default.nix
+++ b/pkgs/development/python-modules/strawberry-graphql-django/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pyprojectVersionPatchHook,
 
   # build-system
   hatchling,
@@ -34,14 +33,14 @@
 
 buildPythonPackage rec {
   pname = "strawberry-graphql-django";
-  version = "0.86.5";
+  version = "0.96.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "strawberry-graphql";
     repo = "strawberry-django";
     tag = version;
-    hash = "sha256-eksnTz6o9bj6LcmflwVEnnBkjLj3GyNG9NAX/IietmI=";
+    hash = "sha256-0nuULQTTyRZMqQzcZu8D8JJIc2vjdPWMhI+EkKcVPlE=";
   };
 
   postPatch = ''
@@ -49,10 +48,6 @@ buildPythonPackage rec {
     echo 'STATIC_URL = "static/"' >> tests/django_settings.py
   '';
 
-  nativeBuildInputs = [
-    pyprojectVersionPatchHook
-  ];
-
   build-system = [
     hatchling
   ];
