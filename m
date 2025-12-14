From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.geodatasets: remove disabled
Date: Sun, 14 Dec 2025 00:51:25 +0000
Message-ID: <470571.patch.a62eb5dcfafa@nixpkgs.nixlore.dev>
In-Reply-To: <470571@nixpkgs.nixlore.dev>
References: <470571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470571/commits/a62eb5dcfafa129579707c24869cb49a2a5d88eb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- use dependecies
---
 pkgs/development/python-modules/geodatasets/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/geodatasets/default.nix b/pkgs/development/python-modules/geodatasets/default.nix
index ce2ac4e968c0..fc52fa497c09 100644
--- a/pkgs/development/python-modules/geodatasets/default.nix
+++ b/pkgs/development/python-modules/geodatasets/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   pytestCheckHook,
-  pythonOlder,
 
   geopandas,
   pooch,
@@ -15,7 +14,6 @@ buildPythonPackage rec {
   pname = "geodatasets";
   version = "2025.12.0";
   pyproject = true;
-  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "geopandas";
@@ -26,7 +24,7 @@ buildPythonPackage rec {
 
   build-system = [ setuptools-scm ];
 
-  propagatedBuildInputs = [ pooch ];
+  dependencies = [ pooch ];
 
   nativeCheckInputs = [
     geopandas
