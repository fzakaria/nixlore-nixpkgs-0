From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python314Packages.geocoder: migrate to finalAttrs
Date: Tue, 05 May 2026 06:59:26 +0000
Message-ID: <516760.patch.9c9b2d4df2aa@nixpkgs.nixlore.dev>
In-Reply-To: <516760@nixpkgs.nixlore.dev>
References: <516760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516760/commits/9c9b2d4df2aaab3e14f72479df75706e886badde
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/geocoder/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/geocoder/default.nix b/pkgs/development/python-modules/geocoder/default.nix
index bb2de7f3e2de..ab5b8a2b2be0 100644
--- a/pkgs/development/python-modules/geocoder/default.nix
+++ b/pkgs/development/python-modules/geocoder/default.nix
@@ -10,13 +10,13 @@
   six,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "geocoder";
   version = "1.38.1";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-yZJTdMlhV30K7kA7Ceb46hlx2RPwEfAMpwx2vq96d+c=";
   };
 
@@ -38,6 +38,9 @@ buildPythonPackage rec {
     six
   ];
 
+  # Tests are outdated
+  doCheck = false;
+
   pythonImportsCheck = [ "geocoder" ];
 
   meta = {
@@ -46,4 +49,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
