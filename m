From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jupyterhub: remove superfluous pythonOlder
Date: Tue, 13 Jan 2026 13:32:21 +0000
Message-ID: <479687.patch.f623b6b08962@nixpkgs.nixlore.dev>
In-Reply-To: <479687@nixpkgs.nixlore.dev>
References: <479687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479687/commits/f623b6b089629f9eb9612f3ae76f7994eb794429
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jupyterhub/default.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/python-modules/jupyterhub/default.nix b/pkgs/development/python-modules/jupyterhub/default.nix
index cca87a91652d..1151847d6c7c 100644
--- a/pkgs/development/python-modules/jupyterhub/default.nix
+++ b/pkgs/development/python-modules/jupyterhub/default.nix
@@ -29,9 +29,6 @@
   sqlalchemy,
   tornado,
   traitlets,
-  pythonOlder,
-  async-generator,
-  importlib-metadata,
 
   # tests
   addBinToPathHook,
@@ -104,10 +101,6 @@ buildPythonPackage rec {
     sqlalchemy
     tornado
     traitlets
-  ]
-  ++ lib.optionals (pythonOlder "3.10") [
-    async-generator
-    importlib-metadata
   ];
 
   pythonImportsCheck = [ "jupyterhub" ];
