From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.aioitertools: remove disabled
Date: Sat, 22 Nov 2025 15:16:53 +0000
Message-ID: <464020.patch.27c39e081aad@nixpkgs.nixlore.dev>
In-Reply-To: <464020@nixpkgs.nixlore.dev>
References: <464020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464020/commits/27c39e081aad79ebb5f642f462e493468d9fd7de
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioitertools/default.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/development/python-modules/aioitertools/default.nix b/pkgs/development/python-modules/aioitertools/default.nix
index 23bb50492d82..5d0da62eb151 100644
--- a/pkgs/development/python-modules/aioitertools/default.nix
+++ b/pkgs/development/python-modules/aioitertools/default.nix
@@ -2,14 +2,10 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  pythonOlder,
 
   # native
   flit-core,
 
-  # propagates
-  typing-extensions,
-
   # tests
   unittestCheckHook,
 }:
@@ -19,8 +15,6 @@ buildPythonPackage rec {
   version = "0.13.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-YgvSQazAu7nsgZ8ashWGaHG0u9H3ODalX3mSAO6GlQw=";
@@ -28,8 +22,6 @@ buildPythonPackage rec {
 
   build-system = [ flit-core ];
 
-  dependencies = lib.optionals (pythonOlder "3.10") [ typing-extensions ];
-
   nativeCheckInputs = [ unittestCheckHook ];
 
   pythonImportsCheck = [ "aioitertools" ];
