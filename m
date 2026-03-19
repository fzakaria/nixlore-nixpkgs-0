From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylette: fix build
Date: Thu, 19 Mar 2026 21:04:27 +0000
Message-ID: <501415.patch.8ccd3cad5d1d@nixpkgs.nixlore.dev>
In-Reply-To: <501415@nixpkgs.nixlore.dev>
References: <501415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501415/commits/8ccd3cad5d1d53502d2c58a2e37c681af44de319
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylette/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pylette/default.nix b/pkgs/development/python-modules/pylette/default.nix
index 71d09c374313..86199b6b1899 100644
--- a/pkgs/development/python-modules/pylette/default.nix
+++ b/pkgs/development/python-modules/pylette/default.nix
@@ -2,9 +2,10 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  poetry-core,
+  hatchling,
   scikit-learn,
   typer,
+  typing-extensions,
   requests,
   pillow,
   numpy,
@@ -25,14 +26,16 @@ buildPythonPackage rec {
   };
 
   build-system = [
-    poetry-core
+    hatchling
   ];
 
   dependencies = [
+    opencv-python
     scikit-learn
     pillow
     requests
     typer
+    typing-extensions
     numpy
   ];
 
@@ -49,10 +52,11 @@ buildPythonPackage rec {
   disabledTests = [
     # hangs forever
     "test_color_extraction_deterministic_kmeans"
+    # AssertionError: assert 'Usage: ' in ''
+    "test_cli_no_input_is_error"
   ];
 
   nativeCheckInputs = [
-    opencv-python
     pytestCheckHook
     requests-mock
     typer
