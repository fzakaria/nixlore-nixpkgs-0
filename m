From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python313Packages.lmfit: 1.3.3 -> 1.3.4
Date: Sun, 20 Jul 2025 10:01:14 +0000
Message-ID: <426868.patch.0e9e9014c463@nixpkgs.nixlore.dev>
In-Reply-To: <426868@nixpkgs.nixlore.dev>
References: <426868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426868/commits/0e9e9014c4638a2107e242bd84bced1d72be1e70
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/lmfit/lmfit-py/releases/tag/1.3.4
---
 pkgs/development/python-modules/lmfit/default.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/lmfit/default.nix b/pkgs/development/python-modules/lmfit/default.nix
index 7a2045a7cce3..4a8cabbaa2b7 100644
--- a/pkgs/development/python-modules/lmfit/default.nix
+++ b/pkgs/development/python-modules/lmfit/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  fetchpatch,
   asteval,
   dill,
   fetchPypi,
@@ -19,22 +18,15 @@
 
 buildPythonPackage rec {
   pname = "lmfit";
-  version = "1.3.3";
+  version = "1.3.4";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-czIea4gfL2hiNXIaffwCr2uw8DCiXv62Zjj2KxxgU6E=";
+    hash = "sha256-PCLCjEP3F/bFtKO9geiTohSXOcJqWSwEby4zwjz75Jc=";
   };
-  patches = [
-    # https://github.com/lmfit/lmfit-py/issues/999
-    (fetchpatch {
-      url = "https://github.com/lmfit/lmfit-py/commit/d4f4e3755d50cb9720c616fcff2cd7b58fbabba5.patch";
-      hash = "sha256-h1WK3ajnoX3pOZOduFBKpPz3exfoKzkbO/QNgROLT7c=";
-    })
-  ];
 
   build-system = [
     setuptools
