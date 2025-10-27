From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] python3Packages.webob: don't make legacy-cgi optional
Date: Mon, 27 Oct 2025 16:28:46 +0000
Message-ID: <456237.patch.8e503184565e@nixpkgs.nixlore.dev>
In-Reply-To: <456237@nixpkgs.nixlore.dev>
References: <456237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456237/commits/8e503184565e2e0ddb9fdcfda8a8eeaf913dcf72
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's null anyway on Python 3.12 and below.
---
 pkgs/development/python-modules/webob/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/webob/default.nix b/pkgs/development/python-modules/webob/default.nix
index 34425a936f34..d45c06105875 100644
--- a/pkgs/development/python-modules/webob/default.nix
+++ b/pkgs/development/python-modules/webob/default.nix
@@ -5,7 +5,6 @@
   setuptools,
   legacy-cgi,
   pytestCheckHook,
-  pythonAtLeast,
   pythonOlder,
 
   # for passthru.tests
@@ -31,7 +30,7 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   # https://github.com/Pylons/webob/issues/437
-  dependencies = lib.optionals (pythonAtLeast "3.13") [ legacy-cgi ];
+  dependencies = [ legacy-cgi ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
