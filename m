From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flask-dance: reduce dependencies
Date: Mon, 29 Dec 2025 14:29:32 +0000
Message-ID: <475059.patch.0d96cf4c7048@nixpkgs.nixlore.dev>
In-Reply-To: <475059@nixpkgs.nixlore.dev>
References: <475059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475059/commits/0d96cf4c7048ea8e085cdb02bccfd8cdfc8174b0
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flask-dance/default.nix    | 48 +++++--------------
 1 file changed, 13 insertions(+), 35 deletions(-)

diff --git a/pkgs/development/python-modules/flask-dance/default.nix b/pkgs/development/python-modules/flask-dance/default.nix
index 0171e1e2181b..e2ff59f6a75f 100644
--- a/pkgs/development/python-modules/flask-dance/default.nix
+++ b/pkgs/development/python-modules/flask-dance/default.nix
@@ -3,26 +3,19 @@
   betamax,
   blinker,
   buildPythonPackage,
-  coverage,
   fetchFromGitHub,
   flask,
   flask-caching,
   flask-login,
   flask-sqlalchemy,
-  flit,
+  flit-core,
   freezegun,
   oauthlib,
-  pallets-sphinx-themes,
-  pillow,
-  pytest,
   pytest-mock,
   pytestCheckHook,
   requests,
   requests-oauthlib,
   responses,
-  sphinx,
-  sphinxcontrib-seqdiag,
-  sphinxcontrib-spelling,
   sqlalchemy,
   urlobject,
   werkzeug,
@@ -40,7 +33,7 @@ buildPythonPackage rec {
     hash = "sha256-rKHC0G5S7l52QSrbbweMii68AZuBAgf6tYsJdPKIeUk=";
   };
 
-  build-system = [ flit ];
+  build-system = [ flit-core ];
 
   dependencies = [
     flask
@@ -52,36 +45,21 @@ buildPythonPackage rec {
   ];
 
   optional-dependencies = {
-    docs = [
-      betamax
-      pallets-sphinx-themes
-      pillow
-      sphinx
-      sphinxcontrib-seqdiag
-      sphinxcontrib-spelling
-      sqlalchemy
-    ];
-
     signals = [ blinker ];
-
     sqla = [ sqlalchemy ];
-
-    test = [
-      betamax
-      coverage
-      flask-caching
-      flask-login
-      flask-sqlalchemy
-      freezegun
-      oauthlib
-      pytest
-      pytest-mock
-      responses
-      sqlalchemy
-    ];
   };
 
-  nativeCheckInputs = [ pytestCheckHook ] ++ lib.concatAttrValues optional-dependencies;
+  nativeCheckInputs = [
+    betamax
+    flask-caching
+    flask-login
+    flask-sqlalchemy
+    freezegun
+    pytest-mock
+    pytestCheckHook
+    responses
+  ]
+  ++ lib.concatAttrValues optional-dependencies;
 
   pythonImportsCheck = [ "flask_dance" ];
 
