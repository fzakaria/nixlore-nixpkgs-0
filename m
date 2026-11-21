From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] python3Packages.flask-caching: 2.5.0 -> 2.5.1
Date: Sat, 21 Nov 2026 22:07:54 +0000
Message-ID: <591501.patch.a90a814be62b@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/a90a814be62b7ce3a15421d4405a7ddd744ec65d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pallets-eco/flask-caching/blob/v2.5.1/CHANGES.rst

Pinned to pytest 9.1 due to

> pytest.PytestDeprecationWarning: The configuration option "asyncio_default_fixture_loop_scope" is unset.
---
 pkgs/development/python-modules/flask-caching/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/flask-caching/default.nix b/pkgs/development/python-modules/flask-caching/default.nix
index c0d1d723be4a..abae64aae8f9 100644
--- a/pkgs/development/python-modules/flask-caching/default.nix
+++ b/pkgs/development/python-modules/flask-caching/default.nix
@@ -9,18 +9,18 @@
   flit-core,
   pytest-asyncio,
   pytest-xprocess,
-  pytestCheckHook,
+  pytest9_1CheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "flask-caching";
-  version = "2.5.0";
+  version = "2.5.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "flask_caching";
     inherit version;
-    hash = "sha256-Wod5tUaV+W4bSnoUndjG2GNDPqZjJ83kMRzn/XtXOR8=";
+    hash = "sha256-91tFH94/qsDieNpyJjgYE03sqMS6a7B7mzsjiZE2ja4=";
   };
 
   build-system = [ flit-core ];
@@ -34,7 +34,7 @@ buildPythonPackage rec {
     asgiref
     pytest-asyncio
     pytest-xprocess
-    pytestCheckHook
+    pytest9_1CheckHook
   ];
 
   disabledTests = [
