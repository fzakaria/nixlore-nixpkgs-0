From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.timetagger: modernize
Date: Fri, 15 Aug 2025 07:42:36 +0000
Message-ID: <433920.patch.29364e1c301a@nixpkgs.nixlore.dev>
In-Reply-To: <433920@nixpkgs.nixlore.dev>
References: <433920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433920/commits/29364e1c301aa5199bb12104234ddd5e8321227e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/timetagger/default.nix            | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/timetagger/default.nix b/pkgs/development/python-modules/timetagger/default.nix
index 3c59130bc3ee..af3444f39a1d 100644
--- a/pkgs/development/python-modules/timetagger/default.nix
+++ b/pkgs/development/python-modules/timetagger/default.nix
@@ -12,8 +12,8 @@
   pscript,
   pyjwt,
   pytestCheckHook,
-  pythonOlder,
   requests,
+  setuptools,
   uvicorn,
   writableTmpDirAsHomeHook,
 }:
@@ -21,9 +21,7 @@
 buildPythonPackage rec {
   pname = "timetagger";
   version = "25.06.1";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.6";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "almarklein";
@@ -32,7 +30,9 @@ buildPythonPackage rec {
     hash = "sha256-fuZj4DoqtgIcRd/u7l0GsWqmuLEgF3BW5gN5wY8FdK0=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     asgineer
     bcrypt
     iptools
@@ -51,6 +51,8 @@ buildPythonPackage rec {
     writableTmpDirAsHomeHook
   ];
 
+  pythonImportsCheck = [ "timetagger" ];
+
   meta = {
     description = "Library to interact with TimeTagger";
     homepage = "https://github.com/almarklein/timetagger";
