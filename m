From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.matplotlib: remove superfluous pythonOlder
Date: Tue, 13 Jan 2026 16:12:47 +0000
Message-ID: <479733.patch.b099b57c739e@nixpkgs.nixlore.dev>
In-Reply-To: <479733@nixpkgs.nixlore.dev>
References: <479733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479733/commits/b099b57c739e05f0f0efe1537a8e1ac0775a1336
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/matplotlib/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
index c91c66f45b0e..7d8f2d812e43 100644
--- a/pkgs/development/python-modules/matplotlib/default.nix
+++ b/pkgs/development/python-modules/matplotlib/default.nix
@@ -4,7 +4,6 @@
   fetchPypi,
   buildPythonPackage,
   isPyPy,
-  pythonOlder,
 
   # build-system
   certifi,
@@ -39,9 +38,6 @@
   pyparsing,
   python-dateutil,
 
-  # optional
-  importlib-resources,
-
   # GTK3
   enableGtk3 ? false,
   cairo,
@@ -145,7 +141,6 @@ buildPythonPackage rec {
     pyparsing
     python-dateutil
   ]
-  ++ lib.optionals (pythonOlder "3.10") [ importlib-resources ]
   ++ lib.optionals enableGtk3 [
     pycairo
     pygobject3
