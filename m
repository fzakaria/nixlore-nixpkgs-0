From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.django-anymail: align dependencies with upstream, add optional dependencies that have extra dependencies
Date: Wed, 25 Feb 2026 13:37:18 +0000
Message-ID: <494032.patch.bd5d96866b93@nixpkgs.nixlore.dev>
In-Reply-To: <494032@nixpkgs.nixlore.dev>
References: <494032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494032/commits/bd5d96866b931e6126e189f8fbe5f53f9d8044b0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://github.com/anymail/django-anymail/blob/v14.0/pyproject.toml#L69 and
https://github.com/anymail/django-anymail/blob/v14.0/pyproject.toml#L79-L108
---
 .../development/python-modules/django-anymail/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/django-anymail/default.nix b/pkgs/development/python-modules/django-anymail/default.nix
index d471fe90a1f1..157506501cb2 100644
--- a/pkgs/development/python-modules/django-anymail/default.nix
+++ b/pkgs/development/python-modules/django-anymail/default.nix
@@ -2,9 +2,11 @@
   lib,
   boto3,
   buildPythonPackage,
+  cryptography,
   django,
   fetchFromGitHub,
   hatchling,
+  idna,
   mock,
   pytest-django,
   pytestCheckHook,
@@ -29,12 +31,18 @@ buildPythonPackage rec {
 
   dependencies = [
     django
+    idna
     requests
     urllib3
   ];
 
   optional-dependencies = {
     amazon-ses = [ boto3 ];
+    postal = [ cryptography ];
+    sendgrid = [ cryptography ];
+    # not packaged
+    # resend = [ svix ];
+    # uts46 = [ uts46 ];
   };
 
   nativeCheckInputs = [
