From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] python3Packages.pyblackbird: 0.6 -> 0.10
Date: Wed, 07 Oct 2026 16:29:43 +0000
Message-ID: <571402.patch.896e9f8b6d46@nixpkgs.nixlore.dev>
In-Reply-To: <571402@nixpkgs.nixlore.dev>
References: <571402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571402/commits/896e9f8b6d46ce11c31cf8bc9d90a916f18e51ba
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/koolsb/pyblackbird/releases/tag/0.10
---
 .../python-modules/pyblackbird/default.nix    | 21 +++++++++----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/pyblackbird/default.nix b/pkgs/development/python-modules/pyblackbird/default.nix
index b8689e83a0d7..6409bc53c1b0 100644
--- a/pkgs/development/python-modules/pyblackbird/default.nix
+++ b/pkgs/development/python-modules/pyblackbird/default.nix
@@ -2,29 +2,28 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pyserial,
-  pyserial-asyncio,
+  serialx,
+  setuptools,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "pyblackbird";
-  version = "0.6";
-  format = "setuptools";
+  version = "0.10";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "koolsb";
     repo = "pyblackbird";
     tag = version;
-    hash = "sha256-+ehzrr+RrwFKOOuxBq3+mwnuMPxZFV4QTZG1IRgsbLc=";
+    hash = "sha256-0XkHSRLHKAaem9qMr4Qac1YA2txci/SDgA0kfXMeiM0=";
   };
 
-  propagatedBuildInputs = [
-    pyserial
-    pyserial-asyncio
-  ];
+  build-system = [ setuptools ];
 
-  # Test setup try to create a serial port
-  doCheck = false;
+  dependencies = [ serialx ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "pyblackbird" ];
 
