From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.django-ipware: run pythonImportsCheck
Date: Wed, 14 Oct 2026 20:54:48 +0000
Message-ID: <574142.patch.da5b88ae0378@nixpkgs.nixlore.dev>
In-Reply-To: <574142@nixpkgs.nixlore.dev>
References: <574142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574142/commits/da5b88ae0378a7db1acbe731ea02e720a7975d69
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-ipware/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-ipware/default.nix b/pkgs/development/python-modules/django-ipware/default.nix
index 869dddf680be..c1378139d125 100644
--- a/pkgs/development/python-modules/django-ipware/default.nix
+++ b/pkgs/development/python-modules/django-ipware/default.nix
@@ -35,8 +35,7 @@ buildPythonPackage rec {
     pytest-django
   ];
 
-  # pythonImportsCheck fails with:
-  # django.core.exceptions.ImproperlyConfigured: Requested setting IPWARE_META_PRECEDENCE_ORDER, but settings are not configured. You must either define the environment variable DJANGO_SETTINGS_MODULE or call settings.configure() before accessing settings.
+  pythonImportsCheck = [ "ipware" ];
 
   meta = {
     description = "Django application to retrieve user's IP address";
