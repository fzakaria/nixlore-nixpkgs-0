From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.py-air-control: modernize
Date: Thu, 28 Aug 2025 04:42:43 +0000
Message-ID: <437782.patch.8094ec1543a0@nixpkgs.nixlore.dev>
In-Reply-To: <437782@nixpkgs.nixlore.dev>
References: <437782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437782/commits/8094ec1543a07a3b172ed1d6cd773a958aee438e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/py-air-control/default.nix  | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/py-air-control/default.nix b/pkgs/development/python-modules/py-air-control/default.nix
index 09723e958f4c..ce88995cd598 100644
--- a/pkgs/development/python-modules/py-air-control/default.nix
+++ b/pkgs/development/python-modules/py-air-control/default.nix
@@ -1,37 +1,39 @@
 {
+  lib,
   buildPythonPackage,
   coapthon3,
   fetchFromGitHub,
-  isPy27,
-  lib,
   pycryptodomex,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "py-air-control";
   version = "2.3.0";
-  format = "setuptools";
-  disabled = isPy27;
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rgerganov";
     repo = "py-air-control";
-    rev = "v${version}";
-    sha256 = "sha256-3Qk1cmF31vJhUEckjfbYM9IDgD+gVkZtQlXel8iP/b8=";
+    tag = "v${version}";
+    hash = "sha256-3Qk1cmF31vJhUEckjfbYM9IDgD+gVkZtQlXel8iP/b8=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     pycryptodomex
     coapthon3
   ];
 
   # tests sometimes hang forever on tear-down
   doCheck = false;
+
   pythonImportsCheck = [ "pyairctrl" ];
 
   meta = with lib; {
-    inherit (src.meta) homepage;
     description = "Command Line App for Controlling Philips Air Purifiers";
+    homepage = "https://github.com/rgerganov/py-air-control";
     license = licenses.mit;
     maintainers = with maintainers; [ urbas ];
   };
