From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.deid: 0.4.6 -> 0.4.13; unbreak test
Date: Tue, 10 Nov 2026 15:21:22 +0000
Message-ID: <586183.patch.d1b9fafacad7@nixpkgs.nixlore.dev>
In-Reply-To: <586183@nixpkgs.nixlore.dev>
References: <586183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586183/commits/d1b9fafacad7fbf8b3c4a3d9ee047ef70446764b
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/deid/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/deid/default.nix b/pkgs/development/python-modules/deid/default.nix
index 10cd9938b130..d64015888ae0 100644
--- a/pkgs/development/python-modules/deid/default.nix
+++ b/pkgs/development/python-modules/deid/default.nix
@@ -37,7 +37,7 @@ let
 in
 buildPythonPackage rec {
   pname = "deid";
-  version = "0.4.6";
+  version = "0.4.13";
   pyproject = true;
 
   # Pypi version has no tests
@@ -45,8 +45,8 @@ buildPythonPackage rec {
     owner = "pydicom";
     repo = "deid";
     # the github repo does not contain Pypi version tags:
-    rev = "f2e125e5a13ae1c3ccfeb55d9431d3a627a4d0db";
-    hash = "sha256-Vk6MD3MNf1JejqACxjjHkFniK7YDgmdH7k1iQi+enEY=";
+    rev = "c95ea77f40be8ccfacda3d757f383a4539c49996";
+    hash = "sha256-MIxOEqIuxP5A+fwvlgv2ubI3Z06np0J2s1/7feeBnr8=";
   };
 
   build-system = [ setuptools ];
@@ -65,6 +65,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "deid" ];
 
+  disabledTests = [
+    "TestRemoveAction" # tries to modify store file belonging to deid-data package
+  ];
+
   meta = {
     description = "Best-effort anonymization for medical images";
     mainProgram = "deid";
