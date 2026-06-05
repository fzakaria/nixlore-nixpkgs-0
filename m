From: "sephi" <sephi@nibelheim.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.django-silk: fix tests
Date: Fri, 05 Jun 2026 12:47:30 +0000
Message-ID: <528392.patch.0a95ede7cfc0@nixpkgs.nixlore.dev>
In-Reply-To: <528392@nixpkgs.nixlore.dev>
References: <528392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528392/commits/0a95ede7cfc09d37f0fbb776076e02b372ef4b6a
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-silk/default.nix       | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/django-silk/default.nix b/pkgs/development/python-modules/django-silk/default.nix
index 76573dd65565..c8da0c7cbdec 100644
--- a/pkgs/development/python-modules/django-silk/default.nix
+++ b/pkgs/development/python-modules/django-silk/default.nix
@@ -13,6 +13,9 @@
   pillow,
   pydot,
   pygments,
+  pytestCheckHook,
+  pytest-cov-stub,
+  pytest-django,
   python,
   python-dateutil,
   pytz,
@@ -67,18 +70,17 @@ buildPythonPackage rec {
     networkx
     pydot
     factory-boy
+    pytestCheckHook
+    pytest-cov-stub
+    pytest-django
   ];
 
   pythonImportsCheck = [ "silk" ];
 
-  checkPhase = ''
-    runHook preCheck
+  preCheck = ''
+    export DB_ENGINE=sqlite3 DB_NAME=':memory:'
 
-    pushd project
-    DB_ENGINE=sqlite3 DB_NAME=':memory:' ${python.interpreter} manage.py test
-    popd # project
-
-    runHook postCheck
+    cd project
   '';
 
   meta = {
