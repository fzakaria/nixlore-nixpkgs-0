From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flask: remove superfluous pythonOlder
Date: Tue, 13 Jan 2026 13:34:55 +0000
Message-ID: <479688.patch.778ae7679a83@nixpkgs.nixlore.dev>
In-Reply-To: <479688@nixpkgs.nixlore.dev>
References: <479688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479688/commits/778ae7679a83ff8ae94c0c880e8915d333b78ae5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/flask/default.nix b/pkgs/development/python-modules/flask/default.nix
index dbfba4b33d95..7561d3fcb594 100644
--- a/pkgs/development/python-modules/flask/default.nix
+++ b/pkgs/development/python-modules/flask/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  pythonOlder,
 
   # build-system
   flit-core,
@@ -10,7 +9,6 @@
   # dependencies
   blinker,
   click,
-  importlib-metadata,
   itsdangerous,
   jinja2,
   werkzeug,
@@ -47,8 +45,7 @@ buildPythonPackage rec {
     itsdangerous
     jinja2
     werkzeug
-  ]
-  ++ lib.optionals (pythonOlder "3.10") [ importlib-metadata ];
+  ];
 
   optional-dependencies = {
     async = [ asgiref ];
