From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] python3Packages.aurorapy: drop future dependency
Date: Tue, 22 Jul 2025 20:20:35 +0000
Message-ID: <427555.patch.8405a97c796b@nixpkgs.nixlore.dev>
In-Reply-To: <427555@nixpkgs.nixlore.dev>
References: <427555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427555/commits/8405a97c796b8df380b44139523dbacb570e5ce9
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the build on Python 3.13.
---
 .../python-modules/aurorapy/default.nix       | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/aurorapy/default.nix b/pkgs/development/python-modules/aurorapy/default.nix
index 011c9f58e4b5..25d26affe6ce 100644
--- a/pkgs/development/python-modules/aurorapy/default.nix
+++ b/pkgs/development/python-modules/aurorapy/default.nix
@@ -2,10 +2,8 @@
   lib,
   buildPythonPackage,
   fetchFromGitLab,
-  future,
   pyserial,
   pytestCheckHook,
-  pythonOlder,
   setuptools,
   six,
 }:
@@ -13,9 +11,7 @@
 buildPythonPackage rec {
   pname = "aurorapy";
   version = "0.2.7";
-  format = "pyproject";
-
-  disabled = pythonOlder "3.7";
+  pyproject = true;
 
   src = fetchFromGitLab {
     owner = "energievalsabbia";
@@ -24,12 +20,15 @@ buildPythonPackage rec {
     hash = "sha256-rGwfGq3zdoG9NCGqVN29Q4bWApk5B6CRdsW9ctWgOec=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  postPatch = ''
+    sed -i "/from past.builtins import map/d" aurorapy/client.py
+  '';
 
-  propagatedBuildInputs = [
-    future
-    pyserial
-  ];
+  build-system = [ setuptools ];
+
+  pythonRemoveDeps = [ "future" ];
+
+  dependencies = [ pyserial ];
 
   nativeCheckInputs = [
     pytestCheckHook
