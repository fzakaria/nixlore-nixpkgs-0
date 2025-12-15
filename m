From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] python3Packages.polling: update src to fetchPypi, fix tests, remove homepage
Date: Mon, 15 Dec 2025 23:14:12 +0000
Message-ID: <471179.patch.aa65a8070ca2@nixpkgs.nixlore.dev>
In-Reply-To: <471179@nixpkgs.nixlore.dev>
References: <471179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471179/commits/aa65a8070ca2f0242494a8fb2b0aac2fa484ffb6
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/polling/default.nix        | 22 +++++++++----------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/polling/default.nix b/pkgs/development/python-modules/polling/default.nix
index c9bc91bdd0b6..1fcfe55a3196 100644
--- a/pkgs/development/python-modules/polling/default.nix
+++ b/pkgs/development/python-modules/polling/default.nix
@@ -1,11 +1,11 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
+  pytest,
+  fetchPypi,
   setuptools,
   wheel,
   mock,
-  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -13,11 +13,10 @@ buildPythonPackage rec {
   version = "0.3.0";
   pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "justiniso";
-    repo = "polling";
-    rev = "v${version}";
-    hash = "sha256-Qy2QxCWzAjZMJ6yxZiDT/80I2+rLimoG8/SYxq960Tk=";
+  src = fetchPypi {
+    inherit version;
+    pname = "polling";
+    hash = "sha256-wPH4BIQ/544J9vxt5vuLEfc74KzOnN4mKxjkp61ABaY=";
   };
 
   nativeBuildInputs = [
@@ -25,16 +24,15 @@ buildPythonPackage rec {
     wheel
   ];
 
-  pythonImportsCheck = [ "polling" ];
-
-  nativeCheckInputs = [
+  propagatedBuildInputs = [
     mock
-    pytestCheckHook
+    pytest
   ];
 
+  pythonImportsCheck = [ "polling" ];
+
   meta = {
     description = "Powerful polling utility in Python";
-    homepage = "https://github.com/justiniso/polling";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
