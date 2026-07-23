From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.django-guardian: 3.2.0 -> 3.3.3
Date: Thu, 23 Jul 2026 18:43:50 +0000
Message-ID: <544959.patch.58ff65aac9b7@nixpkgs.nixlore.dev>
In-Reply-To: <544959@nixpkgs.nixlore.dev>
References: <544959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544959/commits/58ff65aac9b77a087f72abadfe0bbb37e42cfaa4
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/django-guardian/django-guardian/releases/tag/3.3.3
Diff: https://github.com/django-guardian/django-guardian/compare/3.2.0...3.3.3
---
 .../python-modules/django-guardian/default.nix        | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/django-guardian/default.nix b/pkgs/development/python-modules/django-guardian/default.nix
index 0778bc601dee..3103f6f116a1 100644
--- a/pkgs/development/python-modules/django-guardian/default.nix
+++ b/pkgs/development/python-modules/django-guardian/default.nix
@@ -10,16 +10,16 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "django-guardian";
-  version = "3.2.0";
+  version = "3.3.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "django-guardian";
     repo = "django-guardian";
-    tag = version;
-    hash = "sha256-imisHa5DOIQrQCEPWC/0EqPjDq12tR3xr0Dl1VifJoI=";
+    tag = finalAttrs.version;
+    hash = "sha256-0zUdcDeJ40AuYSzhjy3/htU43cy6T54rZOj2zFo6J+8=";
   };
 
   build-system = [ setuptools ];
@@ -36,9 +36,10 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "guardian" ];
 
   meta = {
+    changelog = "https://github.com/django-guardian/django-guardian/releases/tag/${finalAttrs.src.tag}";
     description = "Per object permissions for Django";
     homepage = "https://github.com/django-guardian/django-guardian";
     license = lib.licenses.bsd2;
     maintainers = [ ];
   };
-}
+})
