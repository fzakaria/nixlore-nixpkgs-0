From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-postgres-extra: reduce test dependencies
Date: Sun, 16 Nov 2025 05:27:05 +0000
Message-ID: <462138.patch.16196e3232a0@nixpkgs.nixlore.dev>
In-Reply-To: <462138@nixpkgs.nixlore.dev>
References: <462138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462138/commits/16196e3232a00eaeb6d77b162bc93c45f252f0ac
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-postgres-extra/default.nix              | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/pkgs/development/python-modules/django-postgres-extra/default.nix b/pkgs/development/python-modules/django-postgres-extra/default.nix
index 2dd99612fe02..f3f3fd16ad56 100644
--- a/pkgs/development/python-modules/django-postgres-extra/default.nix
+++ b/pkgs/development/python-modules/django-postgres-extra/default.nix
@@ -6,21 +6,14 @@
   django,
   python-dateutil,
   # test dependencies
-  coverage,
   dj-database-url,
   freezegun,
   postgresql,
   psycopg2,
-  pytest,
-  pytest-benchmark,
-  pytest-cov,
   pytest-django,
   pytest-freezegun,
   pytest-lazy-fixture,
   pytestCheckHook,
-  syrupy,
-  tox,
-  types-psycopg2,
 }:
 buildPythonPackage rec {
   pname = "django-postgres-extra";
@@ -42,21 +35,14 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    coverage
     dj-database-url
     freezegun
     postgresql
     psycopg2
-    pytest
-    pytest-benchmark
-    pytest-cov
     pytest-django
     pytest-freezegun
     pytest-lazy-fixture
     pytestCheckHook
-    syrupy
-    tox
-    types-psycopg2
   ];
 
   preCheck = ''
