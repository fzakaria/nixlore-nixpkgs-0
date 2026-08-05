From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.django-anymail: migrate to finalAttrs
Date: Wed, 05 Aug 2026 05:29:49 +0000
Message-ID: <549394.patch.3925358f1f8c@nixpkgs.nixlore.dev>
In-Reply-To: <549394@nixpkgs.nixlore.dev>
References: <549394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549394/commits/3925358f1f8c733a436ba8e62c6de8480fc2cda7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-anymail/default.nix          | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/django-anymail/default.nix b/pkgs/development/python-modules/django-anymail/default.nix
index a3ca317e66ff..b009cd65ae57 100644
--- a/pkgs/development/python-modules/django-anymail/default.nix
+++ b/pkgs/development/python-modules/django-anymail/default.nix
@@ -15,7 +15,7 @@
   urllib3,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "django-anymail";
   version = "15.1";
   pyproject = true;
@@ -23,7 +23,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "anymail";
     repo = "django-anymail";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-Qlqg7nfhH3vDfbnxIyq6uLDWZfzmaKVX95XEXpSeel8=";
   };
 
@@ -51,7 +51,7 @@ buildPythonPackage rec {
     pytest-django
     pytestCheckHook
   ]
-  ++ optional-dependencies.amazon-ses;
+  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
 
   disabledTestMarks = [ "live" ];
 
@@ -75,8 +75,8 @@ buildPythonPackage rec {
   meta = {
     description = "Django email backends and webhooks for Mailgun";
     homepage = "https://github.com/anymail/django-anymail";
-    changelog = "https://github.com/anymail/django-anymail/blob/${src.tag}/CHANGELOG.rst";
+    changelog = "https://github.com/anymail/django-anymail/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ onny ];
   };
-}
+})
