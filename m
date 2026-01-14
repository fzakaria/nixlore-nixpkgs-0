From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/21] python3Packages.objgraph: remove superfluous pythonOlder
Date: Wed, 14 Jan 2026 09:28:48 +0000
Message-ID: <479981.patch.68db532b44ee@nixpkgs.nixlore.dev>
In-Reply-To: <479981@nixpkgs.nixlore.dev>
References: <479981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479981/commits/68db532b44eecbc9fa3be32f7852a603e6e2e4ca
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/objgraph/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/objgraph/default.nix b/pkgs/development/python-modules/objgraph/default.nix
index b249f096b331..7188d5daac6d 100644
--- a/pkgs/development/python-modules/objgraph/default.nix
+++ b/pkgs/development/python-modules/objgraph/default.nix
@@ -6,7 +6,6 @@
   graphvizPkgs,
   isPyPy,
   python,
-  pythonOlder,
   replaceVars,
   setuptools,
 }:
@@ -16,7 +15,7 @@ buildPythonPackage rec {
   version = "3.6.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.7" || isPyPy;
+  disabled = isPyPy;
 
   src = fetchPypi {
     inherit pname version;
