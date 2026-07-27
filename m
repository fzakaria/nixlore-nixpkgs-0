From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/48] python3Packages.pytest_{7,8_3,9_0}: enable structuredAttrs, use finalAttrs
Date: Mon, 27 Jul 2026 10:43:04 +0000
Message-ID: <546248.patch.93f1fda24392@nixpkgs.nixlore.dev>
In-Reply-To: <546248@nixpkgs.nixlore.dev>
References: <546248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546248/commits/93f1fda24392c0a724bd1b5a3892ae32ca0b6ce3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest/7.nix   | 10 ++++++----
 pkgs/development/python-modules/pytest/8_3.nix | 10 ++++++----
 pkgs/development/python-modules/pytest/9_0.nix | 10 ++++++----
 3 files changed, 18 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/pytest/7.nix b/pkgs/development/python-modules/pytest/7.nix
index ea3b98783ba1..523d6babcc6a 100644
--- a/pkgs/development/python-modules/pytest/7.nix
+++ b/pkgs/development/python-modules/pytest/7.nix
@@ -25,13 +25,13 @@
 }:
 
 let
-  self = buildPythonPackage rec {
+  self = buildPythonPackage (finalAttrs: {
     pname = "pytest";
     version = "7.4.4";
     pyproject = true;
 
     src = fetchPypi {
-      inherit pname version;
+      inherit (finalAttrs) pname version;
       hash = "sha256-LPAAWSLGrOSj4uyLQIDrDZdT/ckxB0FTMvUM6eeZQoA=";
     };
 
@@ -95,15 +95,17 @@ let
 
     pythonImportsCheck = [ "pytest" ];
 
+    __structuredAttrs = true;
+
     meta = {
       description = "Framework for writing tests";
       homepage = "https://docs.pytest.org";
-      changelog = "https://github.com/pytest-dev/pytest/releases/tag/${version}";
+      changelog = "https://github.com/pytest-dev/pytest/releases/tag/${finalAttrs.version}";
       maintainers = with lib.maintainers; [
         madjar
       ];
       license = lib.licenses.mit;
     };
-  };
+  });
 in
 self
diff --git a/pkgs/development/python-modules/pytest/8_3.nix b/pkgs/development/python-modules/pytest/8_3.nix
index aff92f835c6d..40f04c277b05 100644
--- a/pkgs/development/python-modules/pytest/8_3.nix
+++ b/pkgs/development/python-modules/pytest/8_3.nix
@@ -24,13 +24,13 @@
   xmlschema,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pytest";
   version = "8.3.5";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-9O/nDMFOURVlrEdrV8J54SqFWxH0jyEq8QgO8iY9OEU=";
   };
 
@@ -94,11 +94,13 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pytest" ];
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Framework for writing tests";
     homepage = "https://docs.pytest.org";
-    changelog = "https://github.com/pytest-dev/pytest/releases/tag/${version}";
+    changelog = "https://github.com/pytest-dev/pytest/releases/tag/${finalAttrs.version}";
     teams = [ lib.teams.python ];
     license = lib.licenses.mit;
   };
-}
+})
diff --git a/pkgs/development/python-modules/pytest/9_0.nix b/pkgs/development/python-modules/pytest/9_0.nix
index c86b2b419237..b641a8e3f673 100644
--- a/pkgs/development/python-modules/pytest/9_0.nix
+++ b/pkgs/development/python-modules/pytest/9_0.nix
@@ -24,13 +24,13 @@
   xmlschema,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pytest";
   version = "9.0.3";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-uGraUIr4HRnt6yE8aBsdSCRsGpHTBMbIGkJ2dMF+uRw=";
   };
 
@@ -94,11 +94,13 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pytest" ];
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Framework for writing tests";
     homepage = "https://docs.pytest.org";
-    changelog = "https://github.com/pytest-dev/pytest/releases/tag/${version}";
+    changelog = "https://github.com/pytest-dev/pytest/releases/tag/${finalAttrs.version}";
     teams = [ lib.teams.python ];
     license = lib.licenses.mit;
   };
-}
+})
