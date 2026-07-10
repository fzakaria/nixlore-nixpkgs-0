From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] python3Packages.django-otp-webauthn: 0.8.0 -> 0.10.3
Date: Fri, 10 Jul 2026 13:54:41 +0000
Message-ID: <540351.patch.d977d4ce8d28@nixpkgs.nixlore.dev>
In-Reply-To: <540351@nixpkgs.nixlore.dev>
References: <540351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540351/commits/d977d4ce8d284ee987810220b8d96d35a806ed1d
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Stormbase/django-otp-webauthn/blob/v0.10.3/CHANGELOG.md
---
 .../django-otp-webauthn/default.nix           | 51 ++++++++++++++-----
 1 file changed, 37 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/django-otp-webauthn/default.nix b/pkgs/development/python-modules/django-otp-webauthn/default.nix
index 821fd95575b0..780945f11ac1 100644
--- a/pkgs/development/python-modules/django-otp-webauthn/default.nix
+++ b/pkgs/development/python-modules/django-otp-webauthn/default.nix
@@ -1,44 +1,67 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
+  hatch-vcs,
   hatchling,
   django,
   django-otp,
-  djangorestframework,
   webauthn,
+  pytestCheckHook,
+  beautifulsoup4,
+  dj-database-url,
+  django-csp,
+  django-debug-toolbar,
+  jsonschema,
+  pytest-django,
+  pytest-factoryboy,
+  pytest-mock,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "django-otp-webauthn";
-  version = "0.8.0";
+  version = "0.10.3";
   pyproject = true;
+  __structuredAttrs = true;
 
-  src = fetchPypi {
-    inherit version;
-    pname = "django_otp_webauthn";
-    hash = "sha256-GMkKL+U7CPfw3WaSlsnoi0VmEPF/wbb86phfl01NM6I=";
+  src = fetchFromGitHub {
+    owner = "Stormbase";
+    repo = "django-otp-webauthn";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-BmbCC0Tf4Ghp/bjRc2q5efRx3MWR8tARiT4iMq51jP0=";
   };
 
-  build-system = [ hatchling ];
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
 
   dependencies = [
     django
     django-otp
-    djangorestframework
     webauthn
   ];
 
-  # Tests are on the roadmap, but not yet implemented
-
   pythonImportsCheck = [ "django_otp_webauthn" ];
 
+  nativeCheckInputs = [
+    pytestCheckHook
+    beautifulsoup4
+    dj-database-url
+    django-csp
+    django-debug-toolbar
+    jsonschema
+    pytest-django
+    pytest-factoryboy
+    pytest-mock
+  ];
+
   meta = {
     description = "Passkey support for Django";
     homepage = "https://github.com/Stormbase/django-otp-webauthn";
-    changelog = "https://github.com/Stormbase/django-otp-webauthn/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/Stormbase/django-otp-webauthn/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ erictapen ];
   };
 
-}
+})
