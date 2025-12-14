From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/29] python3Packages.polling: update src to fetchPypi, fix tests
Date: Sun, 14 Dec 2025 16:01:07 +0000
Message-ID: <470777.patch.40890c32b213@nixpkgs.nixlore.dev>
In-Reply-To: <470777@nixpkgs.nixlore.dev>
References: <470777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470777/commits/40890c32b213b2a6ed20e10de0429e6ebb80c89d
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/polling/default.nix        | 21 +++++++++----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/polling/default.nix b/pkgs/development/python-modules/polling/default.nix
index c9bc91bdd0b6..c5c9cf35e7ab 100644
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
@@ -25,13 +24,13 @@ buildPythonPackage rec {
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
     homepage = "https://github.com/justiniso/polling";
